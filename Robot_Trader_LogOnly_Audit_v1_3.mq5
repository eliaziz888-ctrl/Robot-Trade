#property description  "Robot Trader EA"
#property description "Copyright 2020";
#property description "Automatic Trading";
#property link "";
#property version "2020";
#property strict

#define OP_BUY 0           //Buy 
#define OP_SELL 1          //Sell 
#define OP_BUYLIMIT 2      //Pending order of BUY LIMIT type 
#define OP_SELLLIMIT 3     //Pending order of SELL LIMIT type 
#define OP_BUYSTOP 4       //Pending order of BUY STOP type 
#define OP_SELLSTOP 5      //Pending order of SELL STOP type 
//---
#define MODE_OPEN 0
#define MODE_CLOSE 3
#define MODE_VOLUME 4 
#define MODE_REAL_VOLUME 5
#define MODE_TRADES 0
#define MODE_HISTORY 1
#define SELECT_BY_POS 0
#define SELECT_BY_TICKET 1
//---
#define DOUBLE_VALUE 0
#define FLOAT_VALUE 1
#define LONG_VALUE INT_VALUE
//---
#define CHART_BAR 0
#define CHART_CANDLE 1
//---
#define MODE_ASCEND 0
#define MODE_DESCEND 1
//---
#define MODE_LOW 1
#define MODE_HIGH 2
#define MODE_TIME 5
#define MODE_BID 9
#define MODE_ASK 10
#define MODE_POINT 11
#define MODE_DIGITS 12
#define MODE_SPREAD 13
#define MODE_STOPLEVEL 14
#define MODE_LOTSIZE 15
#define MODE_TICKVALUE 16
#define MODE_TICKSIZE 17
#define MODE_SWAPLONG 18
#define MODE_SWAPSHORT 19
#define MODE_STARTING 20
#define MODE_EXPIRATION 21
#define MODE_TRADEALLOWED 22
#define MODE_MINLOT 23
#define MODE_LOTSTEP 24
#define MODE_MAXLOT 25
#define MODE_SWAPTYPE 26
#define MODE_PROFITCALCMODE 27
#define MODE_MARGINCALCMODE 28
#define MODE_MARGININIT 29
#define MODE_MARGINMAINTENANCE 30
#define MODE_MARGINHEDGED 31
#define MODE_MARGINREQUIRED 32
#define MODE_FREEZELEVEL 33
//---
#define EMPTY -1

#define OBJPROP_TIME1 300
#define OBJPROP_PRICE1 301
#define OBJPROP_TIME2 302
#define OBJPROP_PRICE2 303
#define OBJPROP_TIME3 304
#define OBJPROP_PRICE3 305

#include <Trade\Trade.mqh>

CTrade trade;

double Ask;
double Bid;

datetime Time[1];

enum enyn
{
    Off = 0, // Off
    On = 1 // On
};

enum enyear
{
    A = 0, // 5 years
    C = 1 // 15 years
};

enum enpair
{
    USD = 0, // USD
    JPY = 1, // JPY
    CHF = 2, // CHF
    EUR = 3, // EUR
    GBP = 4, // GBP
    CAD = 5, // CAD
    AUD = 6 // AUD
};

input string ______General_Settings________ = "------------General Settings------------";

 enyn Artificial_Intelligence = Off;
input enyear Previous_Data = A;
input enpair Major_Currency = USD;
 enyn Major_Events = On;
 enyn AI_Turbo = On;
 enyn Martingle_AI = On;
input enyn Predictive_Analysis = On;
input enyn Advance_Analysis = On;
input enyn intraday_Analysis = Off;
input bool UseManualLots;
input double Lots = 0.01;
input double MaxLotSize = 1.0;
input double TakeProfit = 20;
input string ________Booster_Settinngs________ = "--------------Booster Settings--------------";

input double Booster1 = 1.5;
input double PipStarter1 = 20;
input double MaxTrades1 = 10;

input double Booster2 = 1.25;
input double PipStarter2 = 20;
input double MaxTrades2 = 20;

input double Booster3 = 1.1;
input double PipStarter3 = 20;
input double MaxTrades3 = 30;

input double Booster4 = 1.0;
input double PipStarter4 = 20;
input double MaxTrades4 = 50;

input double Booster5 = 1.0;
input double PipStarter5 = 20;
input double MaxTrades5 = 100;

input string ________Misc_Settinngs________ = "--------------Misc Settings--------------";
input bool TurboMode1 = false;
input double TurboDivider1 = 3;
bool TurboMode = true;
double TurboDivider = 3;
bool ContinueTrading = true;
bool MM;
double Divider = 100;
bool chartDisplay = false;
input string ____Addtional_Safe_Guards_____ = "----------Addtional Settings----------";
input bool UseStoplossPct;
input double StoplossPct = 30;
bool UseTakeProfitPct;
double TakeProfitPct = 100;
input bool UseTrailingStop;
input double StartTrailing = 15;
input double StopTrailing = 5;
input double Slippage = 2;
input double MaxSpread = 20;
 bool AllowBUY = true;
 bool AllowSELL = true;
input string ___________System_1____________ = "------------------System 1 Settings-------------------";
input bool UseStrategy_1 = false;
input int MagicNumber_1 = 1;
input int MaxTrades_1 = 15;
 bool UseDollarTakeProfit_s1;
 double DollarTakeProfit_s1 = 15;
 string system1_comment = "";
input string __________System_2_____________ = "-------------------System 2 Settings-------------------";
input bool UseStrategy_2 = true;
input int MagicNumber_2 = 2;
input int MaxTrades_2 = 15;
 bool UseDollarTakeProfit_s2;
 double DollarTakeProfit_s2 = 15;
 string system2_comment = "";
input string __________System_3___________ = "-------------------System 3 Settings--------------------";
input bool UseStrategy_3;
input int MagicNumber_3 = 3;
input int MaxTrades_3 = 15;
 bool UseDollarTakeProfit_s3;
 double DollarTakeProfit_s3 = 15;
 string system3_comment = "";
input string ________Hours_Settinngs________ = "--------------Trading Hours Settings--------------";
input string Start_Trading = "01:00"; // Open new positions time
input string Stop_Trading = "23:00"; // Stop open new positions time

int Ii_0 = 2;
double Id_8 = 1;
double Id_18 = 50;
int Ii_24 = 60;
double Id_28 = 500;
double Id_38 = 72;
int Ii_E8 = 1;
double Id_100 = 500;
double Id_110 = 72;
int Ii_1C0 = 1;
double Id_1D8 = 72;
double Id_1E0 = 500;
int Ii_2AC = 1;
int Ii_2B0 = 250;

string Is_2B8;
double Id_240;
double Id_98;
double Id_170;
int Gi_0;
int Gi_1;
int Gi_2;
int Gi_3;
int Gi_4;
int Gi_5;
int Gi_6;
int Gi_7;
int Gi_8;
int Gi_9;
int Gi_A;
int Gi_B;
int Gi_C;
int Gi_D;
int Gi_E;
int Gi_F;
int Gi_10;
int Gi_11;
int Gi_12;
int Gi_13;
int Gi_14;
int Gi_15;
int Gi_16;
int Gi_17;
int Gi_18;
int Gi_19;
int Gi_1A;
int Gi_1B;
int Gi_1C;
int Gi_1D;
int Gi_1E;
int Gi_1F;
int Gi_20;
int Gi_21;
int Gi_22;
int Gi_23;
int Gi_24;
int Gi_25;
int Gi_26;
int Gi_27;
int Gi_28;
int Gi_29;
int Gi_2A;
int Gi_2B;
int Gi_2C;
int Gi_2D;
int Gi_2E;
int Gi_2F;
int Gi_30;
int Gi_31;
int Gi_32;
int Gi_33;
int Gi_34;
int Gi_35;
int Gi_36;
int Gi_37;
int Gi_38;
int Gi_39;
int Gi_3A;
int Gi_3B;
int Gi_3C;
int Gi_3D;
int Gi_3E;
int Gi_3F;
int Gi_40;
int Gi_41;
int Gi_42;
int Gi_43;
int Gi_44;
int Gi_45;
int Gi_46;
int Gi_47;
int Gi_48;
int Gi_49;
int Gi_4A;
int Gi_4B;
int Gi_4C;
int Gi_4D;
int Gi_4E;
int Gi_4F;
int Gi_50;
int Gi_51;
int Gi_52;
int Gi_53;
int Gi_54;
int Gi_55;
int Gi_56;
int Gi_57;
int Gi_58;
int Gi_59;
int Gi_5A;
int Gi_5B;
int Gi_5C;
int Gi_5D;
int Gi_5E;
int Gi_5F;
int Gi_60;
int Gi_61;
int Gi_62;
int Gi_63;
int Gi_64;
int Gi_65;
int Gi_66;
int Gi_67;
int Gi_68;
int Gi_69;
int Gi_6A;
int Gi_6B;
int Gi_6C;
int Gi_6D;
int Gi_6E;
int Gi_6F;
int Gi_70;
int Gi_71;
int Gi_72;
int Gi_73;
int Gi_74;
int Gi_75;
int Gi_76;
int Gi_77;
int Gi_78;
int Gi_79;
int Gi_7A;
int Gi_7B;
int Gi_7C;
int Gi_7D;
int Gi_7E;
int Gi_7F;
int Gi_80;
int Gi_81;
int Gi_82;
int Gi_83;
int Gi_84;
int Gi_85;
double Gd_86;
int Gi_87;
int Gi_88;
double Gd_89;
int Gi_8A;
double Gd_8B;
int Gi_8C;
int Gi_8D;
int Gi_8E;
double Gd_8F;
int Gi_90;
int Gi_91;
int Gi_92;
int Gi_93;
double Gd_94;
int Gi_95;
double Gd_96;
int Gi_97;
int Gi_98;
int Gi_99;
double Gd_9A;
int Gi_9B;
int Gi_9C;
int Gi_9D;
double Gd_9E;
int Gi_9F;
int Gi_A0;
int Gi_A1;
double Gd_A2;
int Gi_A3;
int Gi_A4;
int Gi_A5;
double Gd_A6;
int Gi_A7;
int Gi_A8;
int Gi_A9;
double Gd_AA;
int Gi_AB;
int Gi_AC;
int Gi_AD;
double Gd_AE;
int Gi_AF;
int Gi_B0;
int Gi_B1;
double Gd_B2;
int Gi_B3;
int Gi_B4;
int Gi_B5;
int Gi_B6;
double Gd_B7;
int Gi_B8;
int Gi_B9;
int Gi_BA;
int Gi_BB;
double Gd_BC;
int Gi_BD;
int Gi_BE;
double Gd_BF;
int Gi_C0;
double Gd_C1;
int Gi_C2;
int Gi_C3;
int Gi_C4;
double Gd_C5;
int Gi_C6;
int Gi_C7;
int Gi_C8;
int Gi_C9;
double Gd_CA;
int Gi_CB;
double Gd_CC;
int Gi_CD;
int Gi_CE;
int Gi_CF;
double Gd_D0;
int Gi_D1;
int Gi_D2;
int Gi_D3;
double Gd_D4;
int Gi_D5;
int Gi_D6;
int Gi_D7;
double Gd_D8;
int Gi_D9;
int Gi_DA;
int Gi_DB;
double Gd_DC;
int Gi_DD;
int Gi_DE;
int Gi_DF;
double Gd_E0;
int Gi_E1;
int Gi_E2;
int Gi_E3;
double Gd_E4;
int Gi_E5;
int Gi_E6;
int Gi_E7;
double Gd_E8;
int Gi_E9;
int Gi_EA;
int Gi_EB;
int Gi_EC;
double Gd_ED;
int Gi_EE;
int Gi_EF;
int Gi_F0;
int Gi_F1;
double Gd_F2;
int Gi_F3;
int Gi_F4;
double Gd_F5;
int Gi_F6;
double Gd_F7;
int Gi_F8;
int Gi_F9;
int Gi_FA;
double Gd_FB;
int Gi_FC;
int Gi_FD;
int Gi_FE;
int Gi_FF;
double Gd_100;
int Gi_101;
double Gd_102;
int Gi_103;
int Gi_104;
int Gi_105;
double Gd_106;
int Gi_107;
int Gi_108;
int Gi_109;
double Gd_10A;
int Gi_10B;
int Gi_10C;
int Gi_10D;
double Gd_10E;
int Gi_10F;
int Gi_110;
int Gi_111;
double Gd_112;
int Gi_113;
int Gi_114;
int Gi_115;
double Gd_116;
int Gi_117;
int Gi_118;
int Gi_119;
double Gd_11A;
int Gi_11B;
int Gi_11C;
int Gi_11D;
double Gd_11E;
int Gi_11F;
int Gi_120;
int Gi_121;
int Gi_122;
double Gd_123;
int Gi_124;
int Gi_125;
int Gi_126;
long Gl_127;
double Id_298;
double Id_2A0;
int Gi_127;
bool Gb_127;
double Id_F0;
double Id_1C8;
double Id_290;
int Ii_2D0;
int Ii_2D4;
int Ii_2D8;
int Ii_2DC;
int Ii_2E0;
int Ii_2E4;
int Ii_2E8;
int Ii_2EC;
int Ii_2F0;
double Id_300;
double Id_308;
int Ii_2F4;
double Gd_127;
double Id_310;
double Id_318;
int Ii_1D0;
double Id_1E8;
double Id_218;
bool Ib_1D4;
long Gl_128;
int Ii_250;
int Gi_128;
double Id_1F0;
double Gd_129;
double Gd_12A;
int Gi_12B;
double Gd_12C;
double Gd_12D;
int Gi_12E;
int Ii_260;
bool Gb_12E;
double Gd_12E;
double Gd_12F;
int Gi_130;
bool Gb_130;
double Gd_130;
double Id_280;
double Id_288;
double Gd_131;
double Gd_132;
int Gi_133;
double Gd_134;
double Gd_135;
int Gi_136;
bool Ib_278;
bool Gb_136;
double Gd_136;
double Gd_137;
int Gi_138;
bool Gb_138;
double Gd_138;
double Gd_139;
double Gd_13A;
int Gi_13B;
double Gd_13C;
double Gd_13D;
int Gi_13E;
bool Gb_13E;
double Gd_13F;
double Gd_140;
int Gi_141;
double Gd_142;
double Gd_143;
int Gi_144;
long Gl_145;
int Ii_24C;
long Gl_144;
int Gi_145;
int Gi_146;
bool Gb_146;
double Gd_146;
int Strategy3_OpenOrdersCount;
bool Ib_248;
bool Ib_271;
bool Ib_272;
double Id_230;
double Id_238;
bool Ib_270;
double Id_200;
int Ii_254;
double Id_258;
double Gd_147;
int Ii_274;
int Gi_147;
bool Gb_147;
int Gi_148;
double Id_220;
double Id_228;
double Gd_148;
bool Gb_148;
long Gl_148;
double Gd_149;
int Gi_149;
bool Gb_149;
double Id_1F8;
double Id_208;
double Id_268;
double Id_210;
int Gi_14A;
double Gd_14A;
int Gi_14B;
double Gd_14B;
int Ii_20;
double Id_40;
bool Gb_14B;
double Id_70;
bool Ib_30;
long Gl_14B;
long Gl_14C;
int Ii_A8;
int Gi_14C;
double Id_48;
double Gd_14D;
double Gd_14E;
int Gi_14F;
double Gd_150;
double Gd_151;
int Gi_152;
int Ii_B8;
bool Gb_152;
double Gd_152;
double Gd_153;
int Gi_154;
double Gd_154;
double Id_D8;
bool Gb_154;
double Id_E0;
double Gd_155;
double Gd_156;
int Gi_157;
double Gd_158;
double Gd_159;
int Gi_15A;
bool Ib_D0;
bool Gb_15A;
double Gd_15A;
double Gd_15B;
int Gi_15C;
double Gd_15C;
bool Gb_15C;
double Gd_15D;
double Gd_15E;
int Gi_15F;
double Gd_160;
double Gd_161;
int Gi_162;
bool Gb_162;
double Gd_163;
double Gd_164;
int Gi_165;
double Gd_166;
double Gd_167;
int Gi_168;
long Gl_169;
int Ii_A4;
long Gl_168;
int Gi_169;
int Gi_16A;
double Gd_16A;
int Strategy1_OpenOrdersCount;
bool Ib_A0;
bool Ib_C9;
bool Ib_CA;
bool Gb_16A;
double Id_88;
double Id_90;
bool Ib_C8;
double Id_58;
int Ii_AC;
double Id_B0;
double Gd_16B;
int Ii_CC;
int Gi_16B;
long Gl_16C;
long Gl_16D;
int Gi_16D;
double Id_78;
double Id_80;
double Gd_16D;
bool Gb_16D;
double Gd_16E;
int Gi_16E;
bool Gb_16E;
double Id_50;
double Id_60;
double Id_C0;
double Id_68;
int Gi_16F;
double Gd_16F;
int Gi_170;
double Gd_170;
int Ii_F8;
double Id_118;
bool Gb_170;
double Id_148;
bool Ib_108;
long Gl_170;
long Gl_171;
int Ii_180;
int Gi_171;
double Id_120;
double Gd_172;
double Gd_173;
int Gi_174;
double Gd_175;
double Gd_176;
int Gi_177;
int Ii_190;
bool Gb_177;
double Gd_177;
double Gd_178;
int Gi_179;
double Gd_179;
double Id_1B0;
bool Gb_179;
double Id_1B8;
double Gd_17A;
double Gd_17B;
int Gi_17C;
double Gd_17D;
double Gd_17E;
int Gi_17F;
bool Ib_1A8;
bool Gb_17F;
double Gd_17F;
double Gd_180;
int Gi_181;
double Gd_181;
bool Gb_181;
double Gd_182;
double Gd_183;
int Gi_184;
double Gd_185;
double Gd_186;
int Gi_187;
bool Gb_187;
double Gd_188;
double Gd_189;
int Gi_18A;
double Gd_18B;
double Gd_18C;
int Gi_18D;
long Gl_18E;
int Ii_17C;
long Gl_18D;
int Gi_18E;
int Gi_18F;
double Gd_18F;
int Strategy2_OpenOrdersCount;
bool Ib_178;
bool Ib_1A1;
bool Ib_1A2;
double Id_160;
double Id_168;
bool Gb_18F;
bool Ib_1A0;
double Id_130;
int Ii_184;
double Id_188;
double Gd_190;
int Ii_1A4;
int Gi_190;
long Gl_191;
long Gl_192;
int Gi_192;
double Id_150;
double Id_158;
double Gd_192;
bool Gb_192;
double Gd_193;
int Gi_193;
bool Gb_193;
double Id_128;
double Id_138;
double Id_198;
double Id_140;
int Gi_194;
double Gd_194;
int Gi_195;
double Gd_191;
int Gi_191;
double Gd_16C;
int Gi_16C;
bool Gb_16C;
long Gl_2;
int Ii_2A8;
double Gd_0;
double Gd_1;
double Gd_3;
double Gd_4;
double Gd_6;
double Gd_7;
double Gd_9;
double Gd_A;
long Gl_D;
double Gd_F;
double Gd_11;
long Gl_13;
double Gd_16;
double Gd_17;
bool Gb_0;
bool Gb_1;
long Gl_0;

int rsiHandle;
double inputLots;


//+==================================================================+
//| V1.3 LogOnly Audit - Minimal Intent + Post-Trade Measurement    |
//| ★ אסור לקרוא ל-PositionSelect לפני trade.Buy! ★                  |
//+==================================================================+

input string ____V1_SmartRisk_Settings____ = "----------V1.3 LogOnly Audit----------"; // V1
input bool   V1_LogOnlyMode  = true;     // ★ חובה true - הקוד לא חוסם בכלל
input int    V1_LogLevel     = 1;        // 0=שקט, 1=סיכום, 2=מפורט
input bool   V1_WriteCSV     = true;     // כתיבת CSV

// === enum סיווג עסקה ===
enum SR_TRADE_REASON
{
    SR_REASON_NORMAL    = 0,
    SR_REASON_BOOSTER   = 1,
    SR_REASON_RECOVERY  = 2,
    SR_REASON_UNKNOWN   = 99
};

// === struct לשמירת Intent מינימלי ===
struct V1_IntentRecord
{
    datetime intent_time;
    string   symbol;
    int      order_type;
    double   volume;
    long     magic;
    string   comment;
    bool     matched;
};

#define V1_MAX_RECENT_INTENTS 100
V1_IntentRecord g_V1_RecentIntents[V1_MAX_RECENT_INTENTS];
int             g_V1_IntentBufferIndex = 0;

// === Counters ===
int    g_V1_TotalIntents          = 0;
int    g_V1_TotalRealOpened       = 0;
int    g_V1_OpenedWithoutIntent   = 0;
int    g_V1_Intents_Normal        = 0;
int    g_V1_Intents_Booster       = 0;
int    g_V1_Intents_Recovery      = 0;

// === CSV ===
int    g_V1_CSV_Handle    = INVALID_HANDLE;
string g_V1_CSV_Filename  = "";
int    g_V1_CSV_LineCount = 0;

//+------------------------------------------------------------------+
//| V1: שמירת Intent מינימלי - ללא שום state queries!                |
//| זו פונקציה מינימלית בלבד - לא נוגעת בPositions, לא בChart        |
//+------------------------------------------------------------------+
void V1_StoreIntentOnly(string symbol, int orderType, double volume, long magic, string comment)
{
    if(!V1_LogOnlyMode) return;
    
    // רק שמירה ב-buffer - שום קריאה ל-MT5 API שמשנה state!
    int idx = g_V1_IntentBufferIndex % V1_MAX_RECENT_INTENTS;
    g_V1_RecentIntents[idx].intent_time = TimeCurrent();
    g_V1_RecentIntents[idx].symbol      = symbol;
    g_V1_RecentIntents[idx].order_type  = orderType;
    g_V1_RecentIntents[idx].volume      = volume;
    g_V1_RecentIntents[idx].magic       = magic;
    g_V1_RecentIntents[idx].comment     = comment;
    g_V1_RecentIntents[idx].matched     = false;
    g_V1_IntentBufferIndex++;
    
    g_V1_TotalIntents++;
}

//+------------------------------------------------------------------+
//| V1: חיפוש Intent תואם (אחרי שהעסקה נפתחה בפועל)                  |
//+------------------------------------------------------------------+
bool V1_FindMatchingIntent(string symbol, int orderType, double volume, long magic, int &outIndex)
{
    for(int i = 0; i < V1_MAX_RECENT_INTENTS; i++)
    {
        if(g_V1_RecentIntents[i].matched) continue;
        if(g_V1_RecentIntents[i].intent_time == 0) continue;
        
        if(TimeCurrent() - g_V1_RecentIntents[i].intent_time > 60) continue;
        if(g_V1_RecentIntents[i].symbol != symbol) continue;
        if(g_V1_RecentIntents[i].order_type != orderType) continue;
        if(g_V1_RecentIntents[i].magic != magic) continue;
        if(MathAbs(g_V1_RecentIntents[i].volume - volume) > 0.001) continue;
        
        outIndex = i;
        return true;
    }
    return false;
}

//+------------------------------------------------------------------+
//| V1: סיווג עסקה לפי Comment (קריאה ב-OnTradeTransaction בלבד)    |
//+------------------------------------------------------------------+
SR_TRADE_REASON V1_ClassifyByComment(string comment)
{
    if(comment == "0" || comment == "")  return SR_REASON_NORMAL;
    
    // Booster: 1, 2, 3, 4, 5...
    if(StringLen(comment) <= 2)
    {
        ushort firstChar = StringGetCharacter(comment, 0);
        if(firstChar >= 49 && firstChar <= 57)  // ASCII '1' to '9'
            return SR_REASON_BOOSTER;
    }
    
    // Recovery: ":  X" (ZR comment)
    if(StringFind(comment, ":") == 0) return SR_REASON_RECOVERY;
    
    return SR_REASON_UNKNOWN;
}

//+------------------------------------------------------------------+
//| V1: המרה ל-string                                                 |
//+------------------------------------------------------------------+
string V1_ReasonToString(SR_TRADE_REASON r)
{
    if(r == SR_REASON_NORMAL)    return "NORMAL";
    if(r == SR_REASON_BOOSTER)   return "BOOSTER";
    if(r == SR_REASON_RECOVERY)  return "RECOVERY";
    return "UNKNOWN";
}

//+------------------------------------------------------------------+
//| V1: כתיבת אירוע ל-CSV                                            |
//+------------------------------------------------------------------+
void V1_WriteCSVRecord(string eventType, datetime t, string symbol, int orderType, 
                        double volume, long magic, string comment, 
                        SR_TRADE_REASON reason, double price, double profit,
                        bool intentMatched)
{
    if(g_V1_CSV_Handle == INVALID_HANDLE) return;
    
    string serverTime = TimeToString(t, TIME_DATE | TIME_SECONDS);
    string typeStr = (orderType == 0 ? "BUY" : "SELL");
    string reasonStr = V1_ReasonToString(reason);
    string matchStr = (intentMatched ? "MATCHED" : "NO_INTENT");
    
    FileWrite(g_V1_CSV_Handle,
        serverTime,
        symbol,
        eventType,
        typeStr,
        DoubleToString(volume, 2),
        IntegerToString((int)magic),
        comment,
        reasonStr,
        DoubleToString(price, _Digits),
        DoubleToString(profit, 2),
        matchStr
    );
    
    g_V1_CSV_LineCount++;
    if(g_V1_CSV_LineCount >= 100)
    {
        FileFlush(g_V1_CSV_Handle);
        g_V1_CSV_LineCount = 0;
    }
}

//+==================================================================+
//|                  END OF V1.3 LogOnly Functions                   |
//+==================================================================+

int OnInit()
{    
    // === V1.3: אתחול CSV ===
    if(V1_LogOnlyMode && V1_WriteCSV)
    {
        g_V1_CSV_Filename = StringFormat("V1_3_LogOnly_%s_%s.csv", _Symbol,
                                          IntegerToString((int)TimeCurrent()));
        g_V1_CSV_Handle = FileOpen(g_V1_CSV_Filename, FILE_WRITE | FILE_CSV | FILE_ANSI, ',');
        if(g_V1_CSV_Handle != INVALID_HANDLE)
        {
            FileWrite(g_V1_CSV_Handle,
                "timestamp", "symbol", "event_type", "order_type",
                "volume", "magic", "comment", "classified_reason",
                "price", "profit", "intent_matched"
            );
            Print("V1.3 LogOnly: CSV opened: ", g_V1_CSV_Filename);
        }
        else
        {
            Print("V1.3 LogOnly: WARNING - failed to open CSV (error ", GetLastError(), ")");
        }
    }
    
    Print("V1.3 LogOnly Audit: ACTIVE - LogOnlyMode=", V1_LogOnlyMode);
    Print("V1.3 LogOnly Audit: This version does NOT modify trade behavior!");
    

    inputLots = Lots;
    Comment("");
    Id_8 = 1;
    if (_Digits == 3 || _Digits == 5)
    {
     
        Id_8 = 10;
    }
    Is_2B8 = "approved";
    Id_240 = (MarketInfo(_Symbol, MODE_SPREAD) * _Point);
    Id_98 = (MarketInfo(_Symbol, MODE_SPREAD) * _Point);
    Id_170 = (MarketInfo(_Symbol, MODE_SPREAD) * _Point);

    rsiHandle = iRSI(_Symbol, PERIOD_H1, 14, PRICE_CLOSE);

    return 0;
}

void OnTick()
{

      // V1.3: Account/Date validation removed for backtesting
   // (Original code had: if(AccountNumber() != X) ExpertRemove();)

    CopyTime(_Symbol, 0, 0, 1, Time);
    
    Ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
    Bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);

    double rsiBuffer[];
    ArraySetAsSeries(rsiBuffer, true);
    CopyBuffer(rsiHandle, 0, 0, 2, rsiBuffer);

    string str_0;
    string str_1;
    string str_2;
    string str_3;
    string str_4;
    string str_5;
    string str_6;
    string str_7;
    string str_8;
    string str_9;
    string str_A;
    string str_B;
    string str_C;
    string str_D;
    string str_E;
    string str_F;
    string str_10;
    string str_11;
    string str_12;
    string str_13;
    string str_14;
    string str_15;
    string str_16;
    string str_17;
    string str_18;
    string str_19;
    string str_1A;
    string str_1B;
    string str_1C;
    string str_1D;
    string str_1E;
    string str_1F;
    string str_20;
    string str_21;
    string str_22;
    string str_23;
    string str_24;
    string str_25;
    string str_26;
    string str_27;
    string str_28;
    string str_29;
    string str_2A;
    string str_2B;
    string str_2C;
    string str_2D;
    string str_2E;
    string str_2F;
    string str_30;
    string str_31;
    string str_32;
    string str_33;
    string str_34;
    string str_35;
    string str_36;
    string str_37;
    string str_38;
    string str_39;
    string str_3A;
    string str_3B;
    string str_3C;
    string str_3D;
    string str_3E;
    string str_3F;
    string str_40;
    string str_41;
    string str_42;
    string str_43;
    string str_44;
    string str_45;
    string str_46;
    string str_47;
    string str_48;
    string str_49;
    string str_4A;
    string str_4B;
    string str_4C;
    string str_4D;
    string str_4E;
    string str_4F;
    string str_50;
    string str_51;
    string str_52;
    string str_53;
    string str_54;
    string str_55;
    string str_56;
    string str_57;
    string str_58;
    string str_59;
    string str_5A;
    string str_5B;
    string str_5C;
    string str_5D;
    string str_5E;
    string str_5F;
    string str_60;
    string str_61;
    string str_62;
    string str_63;
    string str_64;
    string Ls_0;
    string Ls_E0;
    string Ls_D0;
    string Ls_C0;
    string Ls_B0;
    double Ld_A8;
    double Ld_A0;
    double Ld_98;
    double Ld_90;
    double Ld_88;
    double Ld_80;
    double Ld_78;
    int Li_74;
    int Li_70;
    double Ld_68;
    int Li_64;
    int Li_60;
    double Ld_58;
    double Ld_50;
    int Li_4C;
    double Ld_40;
    bool Lb_3F;
    double Ld_30;
    bool Lb_2F;
    double Ld_20;
    bool Lb_1F;
    double Ld_10;
    double Ld_08;
    double Ld_00;
    double Ld_EF8;
    double Ld_EF0;
    double Ld_EE8;
    int Li_EE4;
    double Ld_ED8;
    bool Lb_ED7;
    double Ld_EC8;
    bool Lb_EC7;
    double Ld_EB8;
    bool Lb_EB7;
    double Ld_EA8;
    double Ld_EA0;
    double Ld_E98;
    double Ld_E90;
    double Ld_E88;
    string Ls_E78;
    int Li_E74;
    int Li_E70;
    int Li_E6C;
    int Li_E68;
    int Li_E64;
    int Li_E60;
    string Ls_E50;
    string Ls_E40;
    string Ls_E30;
    double Ld_E28;
    int Li_E24;
    double Ld_E18;
    bool Lb_E17;
    double Ld_E08;
    bool Lb_E07;
    double Ld_DF8;
    bool Lb_DF7;
    double Ld_DE8;
    double Ld_DE0;
    double Ld_DD8;
    double Ld_DD0;
    bool Lb_DCF;
    int Li_DC8;
    int Li_DC4;
    int Li_DC0;
    int Li_DBC;
    int Li_DB8;

    Ld_A8 = 0;
    Ld_A0 = 0;
    Ld_98 = 0;
    Ld_90 = 0;
    Ld_88 = 0;
    Ld_80 = 0;
    Ld_78 = 0;
    Li_74 = 0;
    Li_70 = 0;
    Ld_68 = 0;
    Li_64 = 0;
    Li_60 = 0;
    Ld_58 = 0;
    Ld_50 = 0;
    Li_4C = 0;
    Ld_40 = 0;
    Lb_3F = false;
    Ld_30 = 0;
    Lb_2F = false;
    Ld_20 = 0;
    Lb_1F = false;
    Ld_10 = 0;
    Ld_08 = 0;
    Ld_00 = 0;
    Ld_EF8 = 0;
    Ld_EF0 = 0;
    Ld_EE8 = 0;
    Li_EE4 = 0;
    Ld_ED8 = 0;
    Lb_ED7 = false;
    Ld_EC8 = 0;
    Lb_EC7 = false;
    Ld_EB8 = 0;
    Lb_EB7 = false;
    Ld_EA8 = 0;
    Ld_EA0 = 0;
    Ld_E98 = 0;
    Ld_E90 = 0;
    Ld_E88 = 0;
    Li_E74 = 0;
    Li_E70 = 0;
    Li_E6C = 0;
    Li_E68 = 0;
    Li_E64 = 0;
    Li_E60 = 0;
    Ld_E28 = 0;
    Li_E24 = 0;
    Ld_E18 = 0;
    Lb_E17 = false;
    Ld_E08 = 0;
    Lb_E07 = false;
    Ld_DF8 = 0;
    Lb_DF7 = false;
    Ld_DE8 = 0;
    Ld_DE0 = 0;
    Ld_DD8 = 0;
    Ld_DD0 = 0;
    Lb_DCF = false;
    Li_DC8 = 0;
    Li_DC4 = 0;
    Li_DC0 = 0;
    Li_DBC = 0;
    Li_DB8 = 0;
    Gi_0 = 0;
    Gi_1 = 0;
    Gi_2 = 0;
    Gi_3 = 0;
    Gi_4 = 0;
    Gi_5 = 0;
    Gi_6 = 0;
    Gi_7 = 0;
    Gi_8 = 0;
    Gi_9 = 0;
    Gi_A = 0;
    Gi_B = 0;
    Gi_C = 0;
    Gi_D = 0;
    Gi_E = 0;
    Gi_F = 0;
    Gi_10 = 0;
    Gi_11 = 0;
    Gi_12 = 0;
    Gi_13 = 0;
    Gi_14 = 0;
    Gi_15 = 0;
    Gi_16 = 0;
    Gi_17 = 0;
    Gi_18 = 0;
    Gi_19 = 0;
    Gi_1A = 0;
    Gi_1B = 0;
    Gi_1C = 0;
    Gi_1D = 0;
    Gi_1E = 0;
    Gi_1F = 0;
    Gi_20 = 0;
    Gi_21 = 0;
    Gi_22 = 0;
    Gi_23 = 0;
    Gi_24 = 0;
    Gi_25 = 0;
    Gi_26 = 0;
    Gi_27 = 0;
    Gi_28 = 0;
    Gi_29 = 0;
    Gi_2A = 0;
    Gi_2B = 0;
    Gi_2C = 0;
    Gi_2D = 0;
    Gi_2E = 0;
    Gi_2F = 0;
    Gi_30 = 0;
    Gi_31 = 0;
    Gi_32 = 0;
    Gi_33 = 0;
    Gi_34 = 0;
    Gi_35 = 0;
    Gi_36 = 0;
    Gi_37 = 0;
    Gi_38 = 0;
    Gi_39 = 0;
    Gi_3A = 0;
    Gi_3B = 0;
    Gi_3C = 0;
    Gi_3D = 0;
    Gi_3E = 0;
    Gi_3F = 0;
    Gi_40 = 0;
    Gi_41 = 0;
    Gi_42 = 0;
    Gi_43 = 0;
    Gi_44 = 0;
    Gi_45 = 0;
    Gi_46 = 0;
    Gi_47 = 0;
    Gi_48 = 0;
    Gi_49 = 0;
    Gi_4A = 0;
    Gi_4B = 0;
    Gi_4C = 0;
    Gi_4D = 0;
    Gi_4E = 0;
    Gi_4F = 0;
    Gi_50 = 0;
    Gi_51 = 0;
    Gi_52 = 0;
    Gi_53 = 0;
    Gi_54 = 0;
    Gi_55 = 0;
    Gi_56 = 0;
    Gi_57 = 0;
    Gi_58 = 0;
    Gi_59 = 0;
    Gi_5A = 0;
    Gi_5B = 0;
    Gi_5C = 0;
    Gi_5D = 0;
    Gi_5E = 0;
    Gi_5F = 0;
    Gi_60 = 0;
    Gi_61 = 0;
    Gi_62 = 0;
    Gi_63 = 0;
    Gi_64 = 0;
    Gi_65 = 0;
    Gi_66 = 0;
    Gi_67 = 0;
    Gi_68 = 0;
    Gi_69 = 0;
    Gi_6A = 0;
    Gi_6B = 0;
    Gi_6C = 0;
    Gi_6D = 0;
    Gi_6E = 0;
    Gi_6F = 0;
    Gi_70 = 0;
    Gi_71 = 0;
    Gi_72 = 0;
    Gi_73 = 0;
    Gi_74 = 0;
    Gi_75 = 0;
    Gi_76 = 0;
    Gi_77 = 0;
    Gi_78 = 0;
    Gi_79 = 0;
    Gi_7A = 0;
    Gi_7B = 0;
    Gi_7C = 0;
    Gi_7D = 0;
    Gi_7E = 0;
    Gi_7F = 0;
    Gi_80 = 0;
    Gi_81 = 0;
    Gi_82 = 0;
    Gi_83 = 0;
    Gi_84 = 0;
    Gi_85 = 0;
    Gd_86 = 0;
    Gi_87 = 0;
    Gi_88 = 0;
    Gd_89 = 0;
    Gi_8A = 0;
    Gd_8B = 0;
    Gi_8C = 0;
    Gi_8D = 0;
    Gi_8E = 0;
    Gd_8F = 0;
    Gi_90 = 0;
    Gi_91 = 0;
    Gi_92 = 0;
    Gi_93 = 0;
    Gd_94 = 0;
    Gi_95 = 0;
    Gd_96 = 0;
    Gi_97 = 0;
    Gi_98 = 0;
    Gi_99 = 0;
    Gd_9A = 0;
    Gi_9B = 0;
    Gi_9C = 0;
    Gi_9D = 0;
    Gd_9E = 0;
    Gi_9F = 0;
    Gi_A0 = 0;
    Gi_A1 = 0;
    Gd_A2 = 0;
    Gi_A3 = 0;
    Gi_A4 = 0;
    Gi_A5 = 0;
    Gd_A6 = 0;
    Gi_A7 = 0;
    Gi_A8 = 0;
    Gi_A9 = 0;
    Gd_AA = 0;
    Gi_AB = 0;
    Gi_AC = 0;
    Gi_AD = 0;
    Gd_AE = 0;
    Gi_AF = 0;
    Gi_B0 = 0;
    Gi_B1 = 0;
    Gd_B2 = 0;
    Gi_B3 = 0;
    Gi_B4 = 0;
    Gi_B5 = 0;
    Gi_B6 = 0;
    Gd_B7 = 0;
    Gi_B8 = 0;
    Gi_B9 = 0;
    Gi_BA = 0;
    Gi_BB = 0;
    Gd_BC = 0;
    Gi_BD = 0;
    Gi_BE = 0;
    Gd_BF = 0;
    Gi_C0 = 0;
    Gd_C1 = 0;
    Gi_C2 = 0;
    Gi_C3 = 0;
    Gi_C4 = 0;
    Gd_C5 = 0;
    Gi_C6 = 0;
    Gi_C7 = 0;
    Gi_C8 = 0;
    Gi_C9 = 0;
    Gd_CA = 0;
    Gi_CB = 0;
    Gd_CC = 0;
    Gi_CD = 0;
    Gi_CE = 0;
    Gi_CF = 0;
    Gd_D0 = 0;
    Gi_D1 = 0;
    Gi_D2 = 0;
    Gi_D3 = 0;
    Gd_D4 = 0;
    Gi_D5 = 0;
    Gi_D6 = 0;
    Gi_D7 = 0;
    Gd_D8 = 0;
    Gi_D9 = 0;
    Gi_DA = 0;
    Gi_DB = 0;
    Gd_DC = 0;
    Gi_DD = 0;
    Gi_DE = 0;
    Gi_DF = 0;
    Gd_E0 = 0;
    Gi_E1 = 0;
    Gi_E2 = 0;
    Gi_E3 = 0;
    Gd_E4 = 0;
    Gi_E5 = 0;
    Gi_E6 = 0;
    Gi_E7 = 0;
    Gd_E8 = 0;
    Gi_E9 = 0;
    Gi_EA = 0;
    Gi_EB = 0;
    Gi_EC = 0;
    Gd_ED = 0;
    Gi_EE = 0;
    Gi_EF = 0;
    Gi_F0 = 0;
    Gi_F1 = 0;
    Gd_F2 = 0;
    Gi_F3 = 0;
    Gi_F4 = 0;
    Gd_F5 = 0;
    Gi_F6 = 0;
    Gd_F7 = 0;
    Gi_F8 = 0;
    Gi_F9 = 0;
    Gi_FA = 0;
    Gd_FB = 0;
    Gi_FC = 0;
    Gi_FD = 0;
    Gi_FE = 0;
    Gi_FF = 0;
    Gd_100 = 0;
    Gi_101 = 0;
    Gd_102 = 0;
    Gi_103 = 0;
    Gi_104 = 0;
    Gi_105 = 0;
    Gd_106 = 0;
    Gi_107 = 0;
    Gi_108 = 0;
    Gi_109 = 0;
    Gd_10A = 0;
    Gi_10B = 0;
    Gi_10C = 0;
    Gi_10D = 0;
    Gd_10E = 0;
    Gi_10F = 0;
    Gi_110 = 0;
    Gi_111 = 0;
    Gd_112 = 0;
    Gi_113 = 0;
    Gi_114 = 0;
    Gi_115 = 0;
    Gd_116 = 0;
    Gi_117 = 0;
    Gi_118 = 0;
    Gi_119 = 0;
    Gd_11A = 0;
    Gi_11B = 0;
    Gi_11C = 0;
    Gi_11D = 0;
    Gd_11E = 0;
    Gi_11F = 0;
    Gi_120 = 0;
    Gi_121 = 0;
    Gi_122 = 0;
    Gd_123 = 0;
    Gi_124 = 0;
    Gi_125 = 0;
    Gi_126 = 0;
   
   
    Ld_A8 = 0;
    Ld_A0 = 0;
    Ld_98 = 0;
    Ld_90 = 0;
    Ld_88 = 0;
    Ld_80 = 0;
    Ld_78 = 0;
    Li_74 = 0;
    Li_70 = 0;
    Ld_68 = 0;
    Li_64 = 0;
    Li_60 = 0;
    Ld_58 = 0;
    Ld_50 = 0;
    Li_4C = 0;
    Ld_40 = 0;
    Lb_3F = false;
    Ld_30 = 0;
    Lb_2F = false;
    Ld_20 = 0;
    Lb_1F = false;
    Ld_10 = 0;
    Ld_08 = 0;
    Ld_00 = 0;
    Ld_EF8 = 0;
    Ld_EF0 = 0;
    Ld_EE8 = 0;
    Li_EE4 = 0;
    Ld_ED8 = 0;
    Lb_ED7 = false;
    Ld_EC8 = 0;
    Lb_EC7 = false;
    Ld_EB8 = 0;
    Lb_EB7 = false;
    Ld_EA8 = 0;
    Ld_EA0 = 0;
    Ld_E98 = 0;
    Ld_E90 = 0;
    Ld_E88 = 0;
    Id_298 = MarketInfo(_Symbol, MODE_LOTSTEP);
    Id_2A0 = MarketInfo(_Symbol, MODE_MINLOT);
    if (UseManualLots == 0)
    {
        if ((Id_298 == 0.1) && (Id_2A0 == 0.1))
        {
            inputLots = 0.1;
            Ii_0 = 1;
        }
        else
        {
            if ((Id_298 == 0.01) && (Id_2A0 == 0.1))
            {
                inputLots = 0.1;
                Ii_0 = 2;
            }
            else
            {
                if ((Id_298 == 0.001) && (Id_2A0 == 0.01))
                {
                    inputLots = 0.01;
                    Ii_0 = 3;
                }
            }
        }
    }
    if ((inputLots > Id_18))
    {
        inputLots = Id_18;
    }
    if (chartDisplay)
    {
        Ls_D0 = Id_F0;
        Ls_D0 = Id_F0;
        Ls_C0 = Id_1C8;
        Ls_C0 = Id_1C8;
        Ls_B0 = Id_290;
        Ls_B0 = Id_290;
        Ld_A8 = ((Id_F0 + Id_1C8) + Id_290);
        Ii_2D0 = 0;
        Ii_2D4 = 0;
        Ii_2D8 = 0;
        Ii_2DC = 0;
        Ii_2E0 = 0;
        Ii_2E4 = 0;
        Ii_2E8 = 0;
        Ii_2EC = 0;
        Ii_2F0 = 0;
        Id_300 = 0;
        Id_308 = 0;
        Gi_0 = 0;
        if (PositionsTotal() > 0)
        {
            do
            {
                if (OrderSelect(Gi_0, 0, 0) && OrderSymbol() == _Symbol)
                {
                    if (OrderMagicNumber() == MagicNumber_1 ||
                        OrderMagicNumber() == MagicNumber_2 ||
                        OrderMagicNumber() == MagicNumber_3)
                    {
                        if (OrderType() == OP_BUY)
                        {
                            Ii_2D8 = Ii_2D8 + 1;
                            Id_300 = OrderTakeProfit();
                        }
                        if (OrderType() == OP_SELL)
                        {
                            Ii_2DC = Ii_2DC + 1;
                            Id_308 = OrderTakeProfit();
                        }
                        if (OrderType() == OP_BUYLIMIT)
                        {
                            Ii_2E4 = Ii_2E4 + 1;
                        }
                        if (OrderType() == OP_BUYSTOP)
                        {
                            Ii_2EC = Ii_2EC + 1;
                        }
                        if (OrderType() == OP_SELLLIMIT)
                        {
                            Ii_2E8 = Ii_2E8 + 1;
                        }
                        if (OrderType() == OP_SELLSTOP)
                        {
                            Ii_2F0 = Ii_2F0 + 1;
                        }
                    }
                }
                Gi_0 = Gi_0 + 1;
            } while (Gi_0 < PositionsTotal());
        }
        Gi_127 = Ii_2E4 + Ii_2EC;
        Gi_127 = Gi_127 + Ii_2E8;
        Ii_2E0 = Gi_127 + Ii_2F0;
        Ii_2D0 = Ii_2D8 + Ii_2DC;
        Ii_2D4 = Ii_2D0 + Ii_2E0;
        str_1 = WindowExpertName();
        Gi_1 = 1;
        do
        {
            Gi_1 = 0;
            Gi_2 = 0;
            if (ObjectsTotal(-1) > 0)
            {
                do
                {
                    str_0 = ObjectName(ChartID(), Gi_2, 0, -1);
                    if (StringFind(str_0, str_1, 0) > -1)
                    {
                        ObjectDelete(ChartID(), str_0);
                        Gi_1 = Gi_1 + 1;
                    }
                    Gi_2 = Gi_2 + 1;
                } while (Gi_2 < ObjectsTotal(-1));
            }
        } while (Gi_1 > 0);
        str_2 = WindowExpertName();
        str_2 = str_2 + "RectLabel";
        str_2 = str_2 + IntegerToString(ChartID(), 0, 32);
        Ls_E78 = str_2;
        RectLabelCreate(ChartID(), Ls_E78, 0, 5, 15, 350, 100, 32768, 1, 0, 7346457, 0, 10, false, false, true, 0);
        Li_E74 = 10;
        Li_E70 = 120;
        Li_E6C = 130;
        Li_E68 = 20;
        Li_E64 = 0;
        Li_E60 = 15;
        if (Ii_2F4 == 0)
        {
            Ii_2F4 = 16776960;
        }
        else
        {
            if (Ii_2F4 == 16776960)
            {
                Ii_2F4 = 0;
            }
        }
        Gi_5 = Ii_2F4;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_4 = Gi_127;
        Gi_3 = Li_E74;
        str_2 = WindowExpertName();
        str_3 = WindowExpertName();
        str_3 = str_3 + "LineX1";
        str_3 = str_3 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_3) > -1)
        {
            ObjectDelete(0, str_3);
        }
        ObjectCreate(ChartID(), str_3, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_3, str_2, 10, "Arial", Gi_5);
        ObjectSet(str_3, OBJPROP_CORNER, 0);
        ObjectSet(str_3, OBJPROP_XDISTANCE, Gi_3);
        ObjectSet(str_3, OBJPROP_YDISTANCE, Gi_4);
        ObjectSet(str_3, OBJPROP_BACK, 0);
        Li_E64 = Li_E64 + 1;
        Gi_8 = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_7 = Gi_127;
        Gi_6 = Li_E74;
        str_4 = "Server Connected";
        str_5 = WindowExpertName();
        str_5 = str_5 + "LineX1";
        str_5 = str_5 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_5) > -1)
        {
            ObjectDelete(0, str_5);
        }
        ObjectCreate(ChartID(), str_5, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_5, str_4, 10, "Arial", Gi_8);
        ObjectSet(str_5, OBJPROP_CORNER, 0);
        ObjectSet(str_5, OBJPROP_XDISTANCE, Gi_6);
        ObjectSet(str_5, OBJPROP_YDISTANCE, Gi_7);
        ObjectSet(str_5, OBJPROP_BACK, 0);
        Gi_B = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_A = Gi_127;
        Gi_9 = Li_E70;
        str_6 = ":";
        str_7 = WindowExpertName();
        str_7 = str_7 + "LineX2";
        str_7 = str_7 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_7) > -1)
        {
            ObjectDelete(0, str_7);
        }
        ObjectCreate(ChartID(), str_7, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_7, str_6, 10, "Arial", Gi_B);
        ObjectSet(str_7, OBJPROP_CORNER, 0);
        ObjectSet(str_7, OBJPROP_XDISTANCE, Gi_9);
        ObjectSet(str_7, OBJPROP_YDISTANCE, Gi_A);
        ObjectSet(str_7, OBJPROP_BACK, 0);
        
        Gi_E = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_D = Gi_127;
        Gi_C = Li_E6C;
        str_8 = "True";
        str_9 = WindowExpertName();
        str_9 = str_9 + "LineX3";
        str_9 = str_9 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_9) > -1)
        {
            ObjectDelete(0, str_9);
        }
        ObjectCreate(ChartID(), str_9, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_9, str_8, 10, "Arial", Gi_E);
        ObjectSet(str_9, OBJPROP_CORNER, 0);
        ObjectSet(str_9, OBJPROP_XDISTANCE, Gi_C);
        ObjectSet(str_9, OBJPROP_YDISTANCE, Gi_D);
        ObjectSet(str_9, OBJPROP_BACK, 0);
        
        
        Li_E64 = Li_E64 + 1;
        Gi_14 = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_13 = Gi_127;
        Gi_12 = Li_E74;
        str_C = "Account Status";
        str_D = WindowExpertName();
        str_D = str_D + "LineX1";
        str_D = str_D + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_D) > -1)
        {
            ObjectDelete(0, str_D);
        }
        ObjectCreate(ChartID(), str_D, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_D, str_C, 10, "Arial", Gi_14);
        ObjectSet(str_D, OBJPROP_CORNER, 0);
        ObjectSet(str_D, OBJPROP_XDISTANCE, Gi_12);
        ObjectSet(str_D, OBJPROP_YDISTANCE, Gi_13);
        ObjectSet(str_D, OBJPROP_BACK, 0);
        Gi_17 = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_16 = Gi_127;
        Gi_15 = Li_E70;
        str_E = ":";
        str_F = WindowExpertName();
        str_F = str_F + "LineX2";
        str_F = str_F + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_F) > -1)
        {
            ObjectDelete(0, str_F);
        }
        ObjectCreate(ChartID(), str_F, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_F, str_E, 10, "Arial", Gi_17);
        ObjectSet(str_F, OBJPROP_CORNER, 0);
        ObjectSet(str_F, OBJPROP_XDISTANCE, Gi_15);
        ObjectSet(str_F, OBJPROP_YDISTANCE, Gi_16);
        ObjectSet(str_F, OBJPROP_BACK, 0);
        Gi_1A = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_19 = Gi_127;
        Gi_18 = Li_E6C;
        str_10 = "Live";
        str_11 = WindowExpertName();
        str_11 = str_11 + "LineX3";
        str_11 = str_11 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_11) > -1)
        {
            ObjectDelete(0, str_11);
        }
        ObjectCreate(ChartID(), str_11, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_11, str_10, 10, "Arial", Gi_1A);
        ObjectSet(str_11, OBJPROP_CORNER, 0);
        ObjectSet(str_11, OBJPROP_XDISTANCE, Gi_18);
        ObjectSet(str_11, OBJPROP_YDISTANCE, Gi_19);
        ObjectSet(str_11, OBJPROP_BACK, 0);
        Li_E64 = Li_E64 + 1;
        Gi_1D = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_1C = Gi_127;
        Gi_1B = Li_E74;
        str_12 = "Broker";
        str_13 = WindowExpertName();
        str_13 = str_13 + "LineX1";
        str_13 = str_13 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_13) > -1)
        {
            ObjectDelete(0, str_13);
        }
        ObjectCreate(ChartID(), str_13, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_13, str_12, 10, "Arial", Gi_1D);
        ObjectSet(str_13, OBJPROP_CORNER, 0);
        ObjectSet(str_13, OBJPROP_XDISTANCE, Gi_1B);
        ObjectSet(str_13, OBJPROP_YDISTANCE, Gi_1C);
        ObjectSet(str_13, OBJPROP_BACK, 0);
        Gi_20 = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_1F = Gi_127;
        Gi_1E = Li_E70;
        str_14 = ":";
        str_15 = WindowExpertName();
        str_15 = str_15 + "LineX2";
        str_15 = str_15 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_15) > -1)
        {
            ObjectDelete(0, str_15);
        }
        ObjectCreate(ChartID(), str_15, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_15, str_14, 10, "Arial", Gi_20);
        ObjectSet(str_15, OBJPROP_CORNER, 0);
        ObjectSet(str_15, OBJPROP_XDISTANCE, Gi_1E);
        ObjectSet(str_15, OBJPROP_YDISTANCE, Gi_1F);
        ObjectSet(str_15, OBJPROP_BACK, 0);
        Gi_23 = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_22 = Gi_127;
        Gi_21 = Li_E6C;
        str_16 = AccountInfoString(ACCOUNT_COMPANY);
        str_17 = WindowExpertName();
        str_17 = str_17 + "LineX3";
        str_17 = str_17 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_17) > -1)
        {
            ObjectDelete(0, str_17);
        }
        ObjectCreate(ChartID(), str_17, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_17, str_16, 10, "Arial", Gi_23);
        ObjectSet(str_17, OBJPROP_CORNER, 0);
        ObjectSet(str_17, OBJPROP_XDISTANCE, Gi_21);
        ObjectSet(str_17, OBJPROP_YDISTANCE, Gi_22);
        ObjectSet(str_17, OBJPROP_BACK, 0);
        Ls_E50 = "1:" + IntegerToString(AccountInfoInteger(ACCOUNT_LEVERAGE), 0, 32);
        Li_E64 = Li_E64 + 1;
        Gi_26 = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_25 = Gi_127;
        Gi_24 = Li_E74;
        str_18 = "Leverage";
        str_19 = WindowExpertName();
        str_19 = str_19 + "LineX1";
        str_19 = str_19 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_19) > -1)
        {
            ObjectDelete(0, str_19);
        }
        ObjectCreate(ChartID(), str_19, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_19, str_18, 10, "Arial", Gi_26);
        ObjectSet(str_19, OBJPROP_CORNER, 0);
        ObjectSet(str_19, OBJPROP_XDISTANCE, Gi_24);
        ObjectSet(str_19, OBJPROP_YDISTANCE, Gi_25);
        ObjectSet(str_19, OBJPROP_BACK, 0);
        Gi_29 = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_28 = Gi_127;
        Gi_27 = Li_E70;
        str_1A = ":";
        str_1B = WindowExpertName();
        str_1B = str_1B + "LineX2";
        str_1B = str_1B + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_1B) > -1)
        {
            ObjectDelete(0, str_1B);
        }
        ObjectCreate(ChartID(), str_1B, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_1B, str_1A, 10, "Arial", Gi_29);
        ObjectSet(str_1B, OBJPROP_CORNER, 0);
        ObjectSet(str_1B, OBJPROP_XDISTANCE, Gi_27);
        ObjectSet(str_1B, OBJPROP_YDISTANCE, Gi_28);
        ObjectSet(str_1B, OBJPROP_BACK, 0);
        Gi_2C = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_2B = Gi_127;
        Gi_2A = Li_E6C;
        str_1C = Ls_E50;
        str_1D = WindowExpertName();
        str_1D = str_1D + "LineX3";
        str_1D = str_1D + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_1D) > -1)
        {
            ObjectDelete(0, str_1D);
        }
        ObjectCreate(ChartID(), str_1D, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_1D, str_1C, 10, "Arial", Gi_2C);
        ObjectSet(str_1D, OBJPROP_CORNER, 0);
        ObjectSet(str_1D, OBJPROP_XDISTANCE, Gi_2A);
        ObjectSet(str_1D, OBJPROP_YDISTANCE, Gi_2B);
        ObjectSet(str_1D, OBJPROP_BACK, 0);
        Ls_E40 = AccountInfoString(36);
        Li_E64 = Li_E64 + 1;
        Gi_2F = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_2E = Gi_127;
        Gi_2D = Li_E74;
        str_1E = "Currency";
        str_1F = WindowExpertName();
        str_1F = str_1F + "LineX1";
        str_1F = str_1F + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_1F) > -1)
        {
            ObjectDelete(0, str_1F);
        }
        ObjectCreate(ChartID(), str_1F, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_1F, str_1E, 10, "Arial", Gi_2F);
        ObjectSet(str_1F, OBJPROP_CORNER, 0);
        ObjectSet(str_1F, OBJPROP_XDISTANCE, Gi_2D);
        ObjectSet(str_1F, OBJPROP_YDISTANCE, Gi_2E);
        ObjectSet(str_1F, OBJPROP_BACK, 0);
        Gi_32 = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_31 = Gi_127;
        Gi_30 = Li_E70;
        str_20 = ":";
        str_21 = WindowExpertName();
        str_21 = str_21 + "LineX2";
        str_21 = str_21 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_21) > -1)
        {
            ObjectDelete(0, str_21);
        }
        ObjectCreate(ChartID(), str_21, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_21, str_20, 10, "Arial", Gi_32);
        ObjectSet(str_21, OBJPROP_CORNER, 0);
        ObjectSet(str_21, OBJPROP_XDISTANCE, Gi_30);
        ObjectSet(str_21, OBJPROP_YDISTANCE, Gi_31);
        ObjectSet(str_21, OBJPROP_BACK, 0);
        Gi_35 = 65535;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_34 = Gi_127;
        Gi_33 = Li_E6C;
        str_22 = Ls_E40;
        str_23 = WindowExpertName();
        str_23 = str_23 + "LineX3";
        str_23 = str_23 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_23) > -1)
        {
            ObjectDelete(0, str_23);
        }
        ObjectCreate(ChartID(), str_23, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_23, str_22, 10, "Arial", Gi_35);
        ObjectSet(str_23, OBJPROP_CORNER, 0);
        ObjectSet(str_23, OBJPROP_XDISTANCE, Gi_33);
        ObjectSet(str_23, OBJPROP_YDISTANCE, Gi_34);
        ObjectSet(str_23, OBJPROP_BACK, 0);
        str_24 = WindowExpertName();
        str_24 = str_24 + "RectLabel2";
        str_24 = str_24 + IntegerToString(ChartID(), 0, 32);
        Ls_E30 = str_24;
        RectLabelCreate(ChartID(), Ls_E30, 0, 5, 120, 200, 130, 42495, 1, 0, 7346457, 0, 10, false, false, true, 0);
        Li_E64 = Li_E64 + 1;
        Li_E64 = Li_E64 + 1;
        Gi_38 = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_37 = Gi_127;
        Gi_36 = Li_E74;
        str_24 = "Trade";
        str_25 = WindowExpertName();
        str_25 = str_25 + "LineX1";
        str_25 = str_25 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_25) > -1)
        {
            ObjectDelete(0, str_25);
        }
        ObjectCreate(ChartID(), str_25, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_25, str_24, 10, "Arial", Gi_38);
        ObjectSet(str_25, OBJPROP_CORNER, 0);
        ObjectSet(str_25, OBJPROP_XDISTANCE, Gi_36);
        ObjectSet(str_25, OBJPROP_YDISTANCE, Gi_37);
        ObjectSet(str_25, OBJPROP_BACK, 0);
        Gi_3B = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_3A = Gi_127;
        Gi_39 = Li_E70;
        str_26 = ":";
        str_27 = WindowExpertName();
        str_27 = str_27 + "LineX2";
        str_27 = str_27 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_27) > -1)
        {
            ObjectDelete(0, str_27);
        }
        ObjectCreate(ChartID(), str_27, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_27, str_26, 10, "Arial", Gi_3B);
        ObjectSet(str_27, OBJPROP_CORNER, 0);
        ObjectSet(str_27, OBJPROP_XDISTANCE, Gi_39);
        ObjectSet(str_27, OBJPROP_YDISTANCE, Gi_3A);
        ObjectSet(str_27, OBJPROP_BACK, 0);
        Gi_3E = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_3D = Gi_127;
        Gi_3C = Li_E6C;
        str_28 = "BUY";
        str_29 = WindowExpertName();
        str_29 = str_29 + "LineX3";
        str_29 = str_29 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_29) > -1)
        {
            ObjectDelete(0, str_29);
        }
        ObjectCreate(ChartID(), str_29, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_29, str_28, 10, "Arial", Gi_3E);
        ObjectSet(str_29, OBJPROP_CORNER, 0);
        ObjectSet(str_29, OBJPROP_XDISTANCE, Gi_3C);
        ObjectSet(str_29, OBJPROP_YDISTANCE, Gi_3D);
        ObjectSet(str_29, OBJPROP_BACK, 0);
        Li_E64 = Li_E64 + 1;
        Gi_41 = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_40 = Gi_127;
        Gi_3F = Li_E74;
        str_2A = "TP";
        str_2B = WindowExpertName();
        str_2B = str_2B + "LineX1";
        str_2B = str_2B + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_2B) > -1)
        {
            ObjectDelete(0, str_2B);
        }
        ObjectCreate(ChartID(), str_2B, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_2B, str_2A, 10, "Arial", Gi_41);
        ObjectSet(str_2B, OBJPROP_CORNER, 0);
        ObjectSet(str_2B, OBJPROP_XDISTANCE, Gi_3F);
        ObjectSet(str_2B, OBJPROP_YDISTANCE, Gi_40);
        ObjectSet(str_2B, OBJPROP_BACK, 0);
        Gi_44 = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_43 = Gi_127;
        Gi_42 = Li_E70;
        str_2C = ":";
        str_2D = WindowExpertName();
        str_2D = str_2D + "LineX2";
        str_2D = str_2D + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_2D) > -1)
        {
            ObjectDelete(0, str_2D);
        }
        ObjectCreate(ChartID(), str_2D, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_2D, str_2C, 10, "Arial", Gi_44);
        ObjectSet(str_2D, OBJPROP_CORNER, 0);
        ObjectSet(str_2D, OBJPROP_XDISTANCE, Gi_42);
        ObjectSet(str_2D, OBJPROP_YDISTANCE, Gi_43);
        ObjectSet(str_2D, OBJPROP_BACK, 0);
        Gi_47 = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_46 = Gi_127;
        Gi_45 = Li_E6C;
        str_2E = DoubleToString(Id_300, _Digits);
        str_2F = WindowExpertName();
        str_2F = str_2F + "LineX3";
        str_2F = str_2F + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_2F) > -1)
        {
            ObjectDelete(0, str_2F);
        }
        ObjectCreate(ChartID(), str_2F, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_2F, str_2E, 10, "Arial", Gi_47);
        ObjectSet(str_2F, OBJPROP_CORNER, 0);
        ObjectSet(str_2F, OBJPROP_XDISTANCE, Gi_45);
        ObjectSet(str_2F, OBJPROP_YDISTANCE, Gi_46);
        ObjectSet(str_2F, OBJPROP_BACK, 0);
        Li_E64 = Li_E64 + 1;
        Gi_4A = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_49 = Gi_127;
        Gi_48 = Li_E74;
        str_30 = "Remaining";
        str_31 = WindowExpertName();
        str_31 = str_31 + "LineX1";
        str_31 = str_31 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_31) > -1)
        {
            ObjectDelete(0, str_31);
        }
        ObjectCreate(ChartID(), str_31, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_31, str_30, 10, "Arial", Gi_4A);
        ObjectSet(str_31, OBJPROP_CORNER, 0);
        ObjectSet(str_31, OBJPROP_XDISTANCE, Gi_48);
        ObjectSet(str_31, OBJPROP_YDISTANCE, Gi_49);
        ObjectSet(str_31, OBJPROP_BACK, 0);
        Gi_4D = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_4C = Gi_127;
        Gi_4B = Li_E70;
        str_32 = ":";
        str_33 = WindowExpertName();
        str_33 = str_33 + "LineX2";
        str_33 = str_33 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_33) > -1)
        {
            ObjectDelete(0, str_33);
        }
        ObjectCreate(ChartID(), str_33, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_33, str_32, 10, "Arial", Gi_4D);
        ObjectSet(str_33, OBJPROP_CORNER, 0);
        ObjectSet(str_33, OBJPROP_XDISTANCE, Gi_4B);
        ObjectSet(str_33, OBJPROP_YDISTANCE, Gi_4C);
        ObjectSet(str_33, OBJPROP_BACK, 0);
        if ((Id_300 > 0))
        {
            Gi_50 = 16711680;
            Gi_127 = Li_E64 * Li_E60;
            Gi_127 = Li_E68 + Gi_127;
            Gi_4F = Gi_127;
            Gi_4E = Li_E6C;
            Gd_127 = (Id_300 - Bid);
            str_34 = DoubleToString((Gd_127 / (_Point * Id_8)), 1);
            str_35 = WindowExpertName();
            str_35 = str_35 + "LineX3";
            str_35 = str_35 + IntegerToString(Li_E64, 0, 32);
            if (ObjectFind(0, str_35) > -1)
            {
                ObjectDelete(0, str_35);
            }
            ObjectCreate(ChartID(), str_35, OBJ_LABEL, 0, 0, 0);
            ObjectSetText(str_35, str_34, 10, "Arial", Gi_50);
            ObjectSet(str_35, OBJPROP_CORNER, 0);
            ObjectSet(str_35, OBJPROP_XDISTANCE, Gi_4E);
            ObjectSet(str_35, OBJPROP_YDISTANCE, Gi_4F);
            ObjectSet(str_35, OBJPROP_BACK, 0);
        }
        else
        {
            Gi_53 = 16711680;
            Gi_127 = Li_E64 * Li_E60;
            Gi_127 = Li_E68 + Gi_127;
            Gi_52 = Gi_127;
            Gi_51 = Li_E6C;
            str_36 = DoubleToString(0, 0);
            str_37 = WindowExpertName();
            str_37 = str_37 + "LineX3";
            str_37 = str_37 + IntegerToString(Li_E64, 0, 32);
            if (ObjectFind(0, str_37) > -1)
            {
                ObjectDelete(0, str_37);
            }
            ObjectCreate(ChartID(), str_37, OBJ_LABEL, 0, 0, 0);
            ObjectSetText(str_37, str_36, 10, "Arial", Gi_53);
            ObjectSet(str_37, OBJPROP_CORNER, 0);
            ObjectSet(str_37, OBJPROP_XDISTANCE, Gi_51);
            ObjectSet(str_37, OBJPROP_YDISTANCE, Gi_52);
            ObjectSet(str_37, OBJPROP_BACK, 0);
        }
        Li_E64 = Li_E64 + 1;
        Gi_56 = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_55 = Gi_127;
        Gi_54 = Li_E74;
        str_38 = "Trade";
        str_39 = WindowExpertName();
        str_39 = str_39 + "LineX1";
        str_39 = str_39 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_39) > -1)
        {
            ObjectDelete(0, str_39);
        }
        ObjectCreate(ChartID(), str_39, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_39, str_38, 10, "Arial", Gi_56);
        ObjectSet(str_39, OBJPROP_CORNER, 0);
        ObjectSet(str_39, OBJPROP_XDISTANCE, Gi_54);
        ObjectSet(str_39, OBJPROP_YDISTANCE, Gi_55);
        ObjectSet(str_39, OBJPROP_BACK, 0);
        Gi_59 = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_58 = Gi_127;
        Gi_57 = Li_E70;
        str_3A = ":";
        str_3B = WindowExpertName();
        str_3B = str_3B + "LineX2";
        str_3B = str_3B + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_3B) > -1)
        {
            ObjectDelete(0, str_3B);
        }
        ObjectCreate(ChartID(), str_3B, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_3B, str_3A, 10, "Arial", Gi_59);
        ObjectSet(str_3B, OBJPROP_CORNER, 0);
        ObjectSet(str_3B, OBJPROP_XDISTANCE, Gi_57);
        ObjectSet(str_3B, OBJPROP_YDISTANCE, Gi_58);
        ObjectSet(str_3B, OBJPROP_BACK, 0);
        Gi_5C = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_5B = Gi_127;
        Gi_5A = Li_E6C;
        str_3C = "SELL";
        str_3D = WindowExpertName();
        str_3D = str_3D + "LineX3";
        str_3D = str_3D + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_3D) > -1)
        {
            ObjectDelete(0, str_3D);
        }
        ObjectCreate(ChartID(), str_3D, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_3D, str_3C, 10, "Arial", Gi_5C);
        ObjectSet(str_3D, OBJPROP_CORNER, 0);
        ObjectSet(str_3D, OBJPROP_XDISTANCE, Gi_5A);
        ObjectSet(str_3D, OBJPROP_YDISTANCE, Gi_5B);
        ObjectSet(str_3D, OBJPROP_BACK, 0);
        Li_E64 = Li_E64 + 1;
        Gi_5F = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_5E = Gi_127;
        Gi_5D = Li_E74;
        str_3E = "TP";
        str_3F = WindowExpertName();
        str_3F = str_3F + "LineX1";
        str_3F = str_3F + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_3F) > -1)
        {
            ObjectDelete(0, str_3F);
        }
        ObjectCreate(ChartID(), str_3F, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_3F, str_3E, 10, "Arial", Gi_5F);
        ObjectSet(str_3F, OBJPROP_CORNER, 0);
        ObjectSet(str_3F, OBJPROP_XDISTANCE, Gi_5D);
        ObjectSet(str_3F, OBJPROP_YDISTANCE, Gi_5E);
        ObjectSet(str_3F, OBJPROP_BACK, 0);
        Gi_62 = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_61 = Gi_127;
        Gi_60 = Li_E70;
        str_40 = ":";
        str_41 = WindowExpertName();
        str_41 = str_41 + "LineX2";
        str_41 = str_41 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_41) > -1)
        {
            ObjectDelete(0, str_41);
        }
        ObjectCreate(ChartID(), str_41, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_41, str_40, 10, "Arial", Gi_62);
        ObjectSet(str_41, OBJPROP_CORNER, 0);
        ObjectSet(str_41, OBJPROP_XDISTANCE, Gi_60);
        ObjectSet(str_41, OBJPROP_YDISTANCE, Gi_61);
        ObjectSet(str_41, OBJPROP_BACK, 0);
        Gi_65 = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_64 = Gi_127;
        Gi_63 = Li_E6C;
        str_42 = DoubleToString(Id_308, _Digits);
        str_43 = WindowExpertName();
        str_43 = str_43 + "LineX3";
        str_43 = str_43 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_43) > -1)
        {
            ObjectDelete(0, str_43);
        }
        ObjectCreate(ChartID(), str_43, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_43, str_42, 10, "Arial", Gi_65);
        ObjectSet(str_43, OBJPROP_CORNER, 0);
        ObjectSet(str_43, OBJPROP_XDISTANCE, Gi_63);
        ObjectSet(str_43, OBJPROP_YDISTANCE, Gi_64);
        ObjectSet(str_43, OBJPROP_BACK, 0);
        Li_E64 = Li_E64 + 1;
        Gi_68 = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_67 = Gi_127;
        Gi_66 = Li_E74;
        str_44 = "Remaining";
        str_45 = WindowExpertName();
        str_45 = str_45 + "LineX1";
        str_45 = str_45 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_45) > -1)
        {
            ObjectDelete(0, str_45);
        }
        ObjectCreate(ChartID(), str_45, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_45, str_44, 10, "Arial", Gi_68);
        ObjectSet(str_45, OBJPROP_CORNER, 0);
        ObjectSet(str_45, OBJPROP_XDISTANCE, Gi_66);
        ObjectSet(str_45, OBJPROP_YDISTANCE, Gi_67);
        ObjectSet(str_45, OBJPROP_BACK, 0);
        Gi_6B = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_6A = Gi_127;
        Gi_69 = Li_E70;
        str_46 = ":";
        str_47 = WindowExpertName();
        str_47 = str_47 + "LineX2";
        str_47 = str_47 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_47) > -1)
        {
            ObjectDelete(0, str_47);
        }
        ObjectCreate(ChartID(), str_47, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_47, str_46, 10, "Arial", Gi_6B);
        ObjectSet(str_47, OBJPROP_CORNER, 0);
        ObjectSet(str_47, OBJPROP_XDISTANCE, Gi_69);
        ObjectSet(str_47, OBJPROP_YDISTANCE, Gi_6A);
        ObjectSet(str_47, OBJPROP_BACK, 0);
        if ((Id_308 > 0))
        {
            Gi_6E = 16711680;
            Gi_127 = Li_E64 * Li_E60;
            Gi_127 = Li_E68 + Gi_127;
            Gi_6D = Gi_127;
            Gi_6C = Li_E6C;
            Gd_127 = (Ask - Id_308);
            str_48 = DoubleToString((Gd_127 / (_Point * Id_8)), 1);
            str_49 = WindowExpertName();
            str_49 = str_49 + "LineX3";
            str_49 = str_49 + IntegerToString(Li_E64, 0, 32);
            if (ObjectFind(0, str_49) > -1)
            {
                ObjectDelete(0, str_49);
            }
            ObjectCreate(ChartID(), str_49, OBJ_LABEL, 0, 0, 0);
            ObjectSetText(str_49, str_48, 10, "Arial", Gi_6E);
            ObjectSet(str_49, OBJPROP_CORNER, 0);
            ObjectSet(str_49, OBJPROP_XDISTANCE, Gi_6C);
            ObjectSet(str_49, OBJPROP_YDISTANCE, Gi_6D);
            ObjectSet(str_49, OBJPROP_BACK, 0);
        }
        else
        {
            Gi_71 = 16711680;
            Gi_127 = Li_E64 * Li_E60;
            Gi_127 = Li_E68 + Gi_127;
            Gi_70 = Gi_127;
            Gi_6F = Li_E6C;
            str_4A = DoubleToString(0, 0);
            str_4B = WindowExpertName();
            str_4B = str_4B + "LineX3";
            str_4B = str_4B + IntegerToString(Li_E64, 0, 32);
            if (ObjectFind(0, str_4B) > -1)
            {
                ObjectDelete(0, str_4B);
            }
            ObjectCreate(ChartID(), str_4B, OBJ_LABEL, 0, 0, 0);
            ObjectSetText(str_4B, str_4A, 10, "Arial", Gi_71);
            ObjectSet(str_4B, OBJPROP_CORNER, 0);
            ObjectSet(str_4B, OBJPROP_XDISTANCE, Gi_6F);
            ObjectSet(str_4B, OBJPROP_YDISTANCE, Gi_70);
            ObjectSet(str_4B, OBJPROP_BACK, 0);
        }
        Id_310 = 0;
        Id_318 = 0;
        Gi_72 = 0;
        HistorySelect(0, TimeCurrent());
        if (HistoryDealsTotal() > 0)
        {
            do
            {
               ulong ticket = HistoryDealGetTicket(Gi_72);
                if (HistoryDealSelect(ticket) &&
                    HistoryDealGetString(ticket, DEAL_SYMBOL) == _Symbol)
                {
                    if (HistoryDealGetInteger(ticket, DEAL_MAGIC) == MagicNumber_2 || 
                        HistoryDealGetInteger(ticket, DEAL_MAGIC) == MagicNumber_3)
                    {
                     
                        Gl_127 = HistoryDealGetInteger(ticket, DEAL_TIME);
                        if (Gl_127 >= iTime(_Symbol, PERIOD_D1, 0))
                        {
                            Gd_127 = HistoryDealGetDouble(ticket, DEAL_PROFIT);
                            Gd_127 = (Gd_127 + HistoryDealGetDouble(ticket, DEAL_SWAP));
                            Id_310 = ((Gd_127 + HistoryDealGetDouble(ticket, DEAL_COMMISSION)) + Id_310);
                        }
                        Gl_127 = HistoryDealGetInteger(ticket, DEAL_TIME);
                        if (Gl_127 >= iTime(_Symbol, PERIOD_W1, 0))
                        {
                            Gd_127 = HistoryDealGetDouble(ticket, DEAL_PROFIT);
                            Gd_127 = (Gd_127 + HistoryDealGetDouble(ticket, DEAL_SWAP));
                            Id_318 = ((Gd_127 + HistoryDealGetDouble(ticket, DEAL_COMMISSION)) + Id_318);
                        }
                    }
                }
                Gi_72 = Gi_72 + 1;
            } while (Gi_72 < HistoryDealsTotal());
        }
        Li_E64 = Li_E64 + 1;
        Gi_75 = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_74 = Gi_127;
        Gi_73 = Li_E74;
        str_4C = "Today Profit";
        str_4D = WindowExpertName();
        str_4D = str_4D + "LineX1";
        str_4D = str_4D + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_4D) > -1)
        {
            ObjectDelete(0, str_4D);
        }
        ObjectCreate(ChartID(), str_4D, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_4D, str_4C, 10, "Arial", Gi_75);
        ObjectSet(str_4D, OBJPROP_CORNER, 0);
        ObjectSet(str_4D, OBJPROP_XDISTANCE, Gi_73);
        ObjectSet(str_4D, OBJPROP_YDISTANCE, Gi_74);
        ObjectSet(str_4D, OBJPROP_BACK, 0);
        Gi_78 = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_77 = Gi_127;
        Gi_76 = Li_E70;
        str_4E = ":";
        str_4F = WindowExpertName();
        str_4F = str_4F + "LineX2";
        str_4F = str_4F + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_4F) > -1)
        {
            ObjectDelete(0, str_4F);
        }
        ObjectCreate(ChartID(), str_4F, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_4F, str_4E, 10, "Arial", Gi_78);
        ObjectSet(str_4F, OBJPROP_CORNER, 0);
        ObjectSet(str_4F, OBJPROP_XDISTANCE, Gi_76);
        ObjectSet(str_4F, OBJPROP_YDISTANCE, Gi_77);
        ObjectSet(str_4F, OBJPROP_BACK, 0);
        Gi_7B = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_7A = Gi_127;
        Gi_79 = Li_E6C;
        str_50 = DoubleToString(Id_310, 2);
        str_51 = WindowExpertName();
        str_51 = str_51 + "LineX3";
        str_51 = str_51 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_51) > -1)
        {
            ObjectDelete(0, str_51);
        }
        ObjectCreate(ChartID(), str_51, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_51, str_50, 10, "Arial", Gi_7B);
        ObjectSet(str_51, OBJPROP_CORNER, 0);
        ObjectSet(str_51, OBJPROP_XDISTANCE, Gi_79);
        ObjectSet(str_51, OBJPROP_YDISTANCE, Gi_7A);
        ObjectSet(str_51, OBJPROP_BACK, 0);
        Li_E64 = Li_E64 + 1;
        Gi_7E = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_7D = Gi_127;
        Gi_7C = Li_E74;
        str_52 = "Weekly Profit";
        str_53 = WindowExpertName();
        str_53 = str_53 + "LineX1";
        str_53 = str_53 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_53) > -1)
        {
            ObjectDelete(0, str_53);
        }
        ObjectCreate(ChartID(), str_53, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_53, str_52, 10, "Arial", Gi_7E);
        ObjectSet(str_53, OBJPROP_CORNER, 0);
        ObjectSet(str_53, OBJPROP_XDISTANCE, Gi_7C);
        ObjectSet(str_53, OBJPROP_YDISTANCE, Gi_7D);
        ObjectSet(str_53, OBJPROP_BACK, 0);
        Gi_81 = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_80 = Gi_127;
        Gi_7F = Li_E70;
        str_54 = ":";
        str_55 = WindowExpertName();
        str_55 = str_55 + "LineX2";
        str_55 = str_55 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_55) > -1)
        {
            ObjectDelete(0, str_55);
        }
        ObjectCreate(ChartID(), str_55, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_55, str_54, 10, "Arial", Gi_81);
        ObjectSet(str_55, OBJPROP_CORNER, 0);
        ObjectSet(str_55, OBJPROP_XDISTANCE, Gi_7F);
        ObjectSet(str_55, OBJPROP_YDISTANCE, Gi_80);
        ObjectSet(str_55, OBJPROP_BACK, 0);
        Gi_84 = 16711680;
        Gi_127 = Li_E64 * Li_E60;
        Gi_127 = Li_E68 + Gi_127;
        Gi_83 = Gi_127;
        Gi_82 = Li_E6C;
        str_56 = DoubleToString(Id_318, 2);
        str_57 = WindowExpertName();
        str_57 = str_57 + "LineX3";
        str_57 = str_57 + IntegerToString(Li_E64, 0, 32);
        if (ObjectFind(0, str_57) > -1)
        {
            ObjectDelete(0, str_57);
        }
        ObjectCreate(ChartID(), str_57, OBJ_LABEL, 0, 0, 0);
        ObjectSetText(str_57, str_56, 10, "Arial", Gi_84);
        ObjectSet(str_57, OBJPROP_CORNER, 0);
        ObjectSet(str_57, OBJPROP_XDISTANCE, Gi_82);
        ObjectSet(str_57, OBJPROP_YDISTANCE, Gi_83);
        ObjectSet(str_57, OBJPROP_BACK, 0);
    }
    Li_E24 = Ii_0;
    Ld_E18 = TakeProfit;
    Lb_E17 = UseStoplossPct;
    Ld_E08 = StoplossPct;
    Lb_E07 = UseTakeProfitPct;
    Ld_DF8 = TakeProfitPct;
    Lb_DF7 = UseTrailingStop;
    Ld_DE8 = StartTrailing;
    Ld_DE0 = StopTrailing;
    Ld_DD8 = Slippage;
    Gi_85 = 0;
    Id_290 = 0;
    Gd_86 = 0;
    Gi_127 = PositionsTotal() - 1;
    Gi_87 = Gi_127;
    if (Gi_127 >= 0)
    {
        do
        {
            if (OrderSelect(Gi_87, 0, 0) && OrderSymbol() == _Symbol)
            {
                Gb_127 = (OrderMagicNumber() == MagicNumber_3);
                Gi_127 = Gb_127;
                if (Gi_127 == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
                {
                    if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                    {
                     
                        Gi_85 = Gi_85 + 1;
                        Gd_127 = OrderProfit();
                        Id_290 = ((Gd_127 + OrderSwap()) + Id_290);
                        Gd_86 = (OrderLots() + Gd_86);
                    }
                }
            }
            Gi_87 = Gi_87 - 1;
        } while (Gi_87 >= 0);
    }
    Ii_1D0 = Gi_85;
    Gi_127 = TurboMode;
    if (Gi_127 == 1)
    {
        if (Ii_1D0 == 1)
        {
            Id_1E8 = (GetPipStarter(Ii_1D0) / TurboDivider);
        }
        if (Ii_1D0 == 2)
        {
            Id_1E8 = ((GetPipStarter(Ii_1D0) / TurboDivider) * 2);
        }
        if (Ii_1D0 >= 3)
        {
            Id_1E8 = GetPipStarter(Ii_1D0);
        }
    }
    else
    {
        Id_1E8 = GetPipStarter(Ii_1D0);
    }
    if (MM == 1)
    {
        if ((ceil(AccountBalance()) < 999))
        {
            Ld_80 = inputLots;
        }
        else
        {
            Ld_80 = (ceil((AccountBalance() / Divider)) * 1E-05);
        }
    }
    else
    {
        Ld_80 = inputLots;
    }
    if (Lb_DF7)
    {
        f0_24(Ld_DE8, Ld_DE0, Id_218);
    }
    if (Ib_1D4)
    {
        Gl_127 = TimeCurrent();
        Gl_128 = Ii_250;
        if (Gl_127 >= Gl_128)
        {
            Gi_128 = PositionsTotal() - 1;
            Gi_88 = Gi_128;
            if (Gi_128 >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_88, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
                    {
                        if (OrderType() == OP_BUY)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Bid, (Id_1F0 * Id_8), 11119017);
                        }
                        if (OrderType() == OP_SELL)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Ask, (Id_1F0 * Id_8), 3329434);
                        }
                    }
                    Sleep(600);
                    Gi_88 = Gi_88 - 1;
                } while (Gi_88 >= 0);
            }
            Print("Closed All system 3 trades because TimeOut was reached");
        }
    }
    Gd_89 = 0;
    Ii_260 = PositionsTotal() - 1;
    if (Ii_260 >= 0)
    {
        do
        {
            if (OrderSelect(Ii_260, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
            {
                if (OrderType() == OP_BUY || OrderType() == OP_SELL)
                {
                 
                    Gd_89 = (Gd_89 + OrderProfit());
                }
            }
            Ii_260 = Ii_260 - 1;
        } while (Ii_260 >= 0);
    }
    Ld_DD0 = Gd_89;
    Gi_12E = Lb_E17;
    if (Gi_12E == 1 && (Gd_89 < 0))
    {
        Gd_12E = fabs(Gd_89);
        Gd_12F = (Ld_E08 / 100);
        Gi_8A = 0;
        Id_290 = 0;
        Gd_8B = 0;
        Gi_130 = PositionsTotal() - 1;
        Gi_8C = Gi_130;
        if (Gi_130 >= 0)
        {
            do
            {
                if (OrderSelect(Gi_8C, 0, 0) && OrderSymbol() == _Symbol)
                {
                    Gb_130 = (OrderMagicNumber() == MagicNumber_3);
                    Gi_130 = Gb_130;
                    if (Gi_130 == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
                    {
                        if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                        {
                         
                            Gi_8A = Gi_8A + 1;
                            Gd_130 = OrderProfit();
                            Id_290 = ((Gd_130 + OrderSwap()) + Id_290);
                            Gd_8B = (OrderLots() + Gd_8B);
                        }
                    }
                }
                Gi_8C = Gi_8C - 1;
            } while (Gi_8C >= 0);
        }
        if (Gi_8A == 0)
        {
            Id_280 = AccountEquity();
        }
        if ((Id_280 < Id_288))
        {
            Id_280 = Id_288;
        }
        else
        {
            Id_280 = AccountEquity();
        }
        Id_288 = AccountEquity();
        if ((Gd_12E > (Gd_12F * Id_280)))
        {
            Gi_130 = PositionsTotal() - 1;
            Gi_8D = Gi_130;
            if (Gi_130 >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_8D, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
                    {
                        if (OrderType() == OP_BUY)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Bid, (Id_1F0 * Id_8), 11119017);
                        }
                        if (OrderType() == OP_SELL)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Ask, (Id_1F0 * Id_8), 3329434);
                        }
                    }
                    Sleep(600);
                    Gi_8D = Gi_8D - 1;
                } while (Gi_8D >= 0);
            }
            Print("Closed all trades under this pair because StoplossPCT was met");
            Ib_278 = false;
        }
    }
    if (Lb_E07 && (Ld_DD0 > 0))
    {
        Gd_136 = fabs(Ld_DD0);
        Gd_137 = (Ld_DF8 / 100);
        Gi_8E = 0;
        Id_290 = 0;
        Gd_8F = 0;
        Gi_138 = PositionsTotal() - 1;
        Gi_90 = Gi_138;
        if (Gi_138 >= 0)
        {
            do
            {
                if (OrderSelect(Gi_90, 0, 0) && OrderSymbol() == _Symbol)
                {
                    Gb_138 = (OrderMagicNumber() == MagicNumber_3);
                    Gi_138 = Gb_138;
                    if (Gi_138 == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
                    {
                        if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                        {
                         
                            Gi_8E = Gi_8E + 1;
                            Gd_138 = OrderProfit();
                            Id_290 = ((Gd_138 + OrderSwap()) + Id_290);
                            Gd_8F = (OrderLots() + Gd_8F);
                        }
                    }
                }
                Gi_90 = Gi_90 - 1;
            } while (Gi_90 >= 0);
        }
        if (Gi_8E == 0)
        {
            Id_280 = AccountEquity();
        }
        if ((Id_280 < Id_288))
        {
            Id_280 = Id_288;
        }
        else
        {
            Id_280 = AccountEquity();
        }
        Id_288 = AccountEquity();
        if ((Gd_136 > (Gd_137 * Id_280)))
        {
            Gi_138 = PositionsTotal() - 1;
            Gi_91 = Gi_138;
            if (Gi_138 >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_91, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
                    {
                        if (OrderType() == OP_BUY)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Bid, (Id_1F0 * Id_8), 11119017);
                        }
                        if (OrderType() == OP_SELL)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Ask, (Id_1F0 * Id_8), 3329434);
                        }
                    }
                    Sleep(600);
                    Gi_91 = Gi_91 - 1;
                } while (Gi_91 >= 0);
            }
            Print("Closed all trades under this pair because TakeProfitPCT was met");
            Ib_278 = false;
        }
    }
    Gi_13E = UseDollarTakeProfit_s3;
    if (Gi_13E == 1 && (Id_290 > DollarTakeProfit_s3))
    {
        Gi_13E = PositionsTotal() - 1;
        Gi_92 = Gi_13E;
        if (Gi_13E >= 0)
        {
            do
            {
                if (OrderSelect(Gi_92, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
                {
                    if (OrderType() == OP_BUY)
                    {
                        OrderClose(OrderTicket(), OrderLots(), Bid, (Id_1F0 * Id_8), 11119017);
                    }
                    if (OrderType() == OP_SELL)
                    {
                        OrderClose(OrderTicket(), OrderLots(), Ask, (Id_1F0 * Id_8), 3329434);
                    }
                }
                Sleep(600);
                Gi_92 = Gi_92 - 1;
            } while (Gi_92 >= 0);
        }
        Print("Closed all Strategy 3 trades under this pair because DollarTakeProfit was met!");
        Ib_278 = false;
    }
    Gl_145 = Ii_24C;
    if (Time[0] == Gl_145) return;
    Ii_24C = Time[0];
    Gi_93 = 0;
    Id_290 = 0;
    Gd_94 = 0;
    Gi_146 = PositionsTotal() - 1;
    Gi_95 = Gi_146;
    if (Gi_146 >= 0)
    {
        do
        {
            if (OrderSelect(Gi_95, 0, 0) && OrderSymbol() == _Symbol)
            {
                Gb_146 = (OrderMagicNumber() == MagicNumber_3);
                Gi_146 = Gb_146;
                if (Gi_146 == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
                {
                    if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                    {
                     
                        Gi_93 = Gi_93 + 1;
                        Gd_146 = OrderProfit();
                        Id_290 = ((Gd_146 + OrderSwap()) + Id_290);
                        Gd_94 = (OrderLots() + Gd_94);
                    }
                }
            }
            Gi_95 = Gi_95 - 1;
        } while (Gi_95 >= 0);
    }
    Strategy3_OpenOrdersCount = Gi_93;
    if (Gi_93 == 0)
    {
        Ib_248 = false;
    }
    Ii_260 = PositionsTotal() - 1;
    if (Ii_260 >= 0)
    {
        do
        {
            Lb_DCF = OrderSelect(Ii_260, 0, 0);
            if (Lb_DCF && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
            {
                if (OrderType() == OP_BUY)
                {
                    Ib_271 = true;
                    Ib_272 = false;
                    break;
                }
                if (OrderType() == OP_SELL)
                {
                    Ib_271 = false;
                    Ib_272 = true;
                    break;
                }
            }
            Ii_260 = Ii_260 - 1;
        } while (Ii_260 >= 0);
    }
    if (Strategy3_OpenOrdersCount <= MaxTrades_3)
    {
        Gd_96 = 0;
        Gi_97 = 0;
        Gi_98 = 0;
        Gi_146 = PositionsTotal() - 1;
        Gi_99 = Gi_146;
        if (Gi_146 >= 0)
        {
            do
            {
                if (OrderSelect(Gi_99, 0, 0) && OrderSymbol() == _Symbol)
                {
                    Gb_146 = (OrderMagicNumber() == MagicNumber_3);
                    Gi_146 = Gb_146;
                    if (Gi_146 == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3 && OrderType() == OP_BUY)
                    {
                        Gi_97 = OrderTicket();
                        if (Gi_97 > Gi_98)
                        {
                            Gd_96 = OrderOpenPrice();
                            Gi_98 = Gi_97;
                        }
                    }
                }
                Gi_99 = Gi_99 - 1;
            } while (Gi_99 >= 0);
        }
        Id_230 = Gd_96;
        Gd_9A = 0;
        Gi_9B = 0;
        Gi_9C = 0;
        Gi_146 = PositionsTotal() - 1;
        Gi_9D = Gi_146;
        if (Gi_146 >= 0)
        {
            do
            {
                if (OrderSelect(Gi_9D, 0, 0) && OrderSymbol() == _Symbol)
                {
                    Gb_146 = (OrderMagicNumber() == MagicNumber_3);
                    Gi_146 = Gb_146;
                    if (Gi_146 == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3 && OrderType() == OP_SELL)
                    {
                        Gi_9B = OrderTicket();
                        if (Gi_9B > Gi_9C)
                        {
                            Gd_9A = OrderOpenPrice();
                            Gi_9C = Gi_9B;
                        }
                    }
                }
                Gi_9D = Gi_9D - 1;
            } while (Gi_9D >= 0);
        }
        Id_238 = Gd_9A;
        Gi_146 = Ib_271;
        if (Gi_146 != 0)
        {
            Gd_146 = (Id_230 - Ask);
            if ((Gd_146 >= ((Id_1E8 * Id_8) * _Point)))
            {
                Ib_270 = true;
            }
        }
        Gi_146 = Ib_272;
        if (Gi_146 != 0)
        {
            Gd_146 = (Bid - Id_238);
            if ((Gd_146 >= ((Id_1E8 * Id_8) * _Point)))
            {
                Ib_270 = true;
            }
        }
    }
    if (Strategy3_OpenOrdersCount < 1)
    {
        Ib_272 = false;
        Ib_271 = false;
        Ib_270 = true;
        Id_200 = AccountEquity();
    }
    if (Ib_270 && IsTradingHours())
    {
        Gd_9E = 0;
        Gi_9F = 0;
        Gi_A0 = 0;
        Gi_146 = PositionsTotal() - 1;
        Gi_A1 = Gi_146;
        if (Gi_146 >= 0)
        {
            do
            {
                if (OrderSelect(Gi_A1, 0, 0) && OrderSymbol() == _Symbol)
                {
                    Gb_146 = (OrderMagicNumber() == MagicNumber_3);
                    Gi_146 = Gb_146;
                    if (Gi_146 == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3 && OrderType() == OP_BUY)
                    {
                        Gi_9F = OrderTicket();
                        if (Gi_9F > Gi_A0)
                        {
                            Gd_9E = OrderOpenPrice();
                            Gi_A0 = Gi_9F;
                        }
                    }
                }
                Gi_A1 = Gi_A1 - 1;
            } while (Gi_A1 >= 0);
        }
        Id_230 = Gd_9E;
        Gd_A2 = 0;
        Gi_A3 = 0;
        Gi_A4 = 0;
        Gi_146 = PositionsTotal() - 1;
        Gi_A5 = Gi_146;
        if (Gi_146 >= 0)
        {
            do
            {
                if (OrderSelect(Gi_A5, 0, 0) && OrderSymbol() == _Symbol)
                {
                    Gb_146 = (OrderMagicNumber() == MagicNumber_3);
                    Gi_146 = Gb_146;
                    if (Gi_146 == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3 && OrderType() == OP_SELL)
                    {
                        Gi_A3 = OrderTicket();
                        if (Gi_A3 > Gi_A4)
                        {
                            Gd_A2 = OrderOpenPrice();
                            Gi_A4 = Gi_A3;
                        }
                    }
                }
                Gi_A5 = Gi_A5 - 1;
            } while (Gi_A5 >= 0);
        }
        Id_238 = Gd_A2;
        if (Ib_272)
        {
            Ii_254 = Strategy3_OpenOrdersCount;
            Id_258 = MathMin(NormalizeDouble((Ld_80 * MathPow(GetBooster(Strategy3_OpenOrdersCount), Strategy3_OpenOrdersCount)), Li_E24), MaxLotSize);
            str_58 = system3_comment + ":  ";
            str_59 = (string)Strategy3_OpenOrdersCount;
            str_58 = str_58 + str_59;
            Ii_274 = f0_35(1, Id_258, NormalizeDouble(Bid, _Digits), (Ld_DD8 * Id_8), NormalizeDouble(Ask, _Digits), 0, 0, str_58, MagicNumber_3, 0, 0);
            if (Ii_274 < 0)
            {
                Print("Error_s3_1: ", GetLastError(), Id_258);
                return;
            }
            Gd_A6 = 0;
            Gi_A7 = 0;
            Gi_A8 = 0;
            Gi_147 = PositionsTotal() - 1;
            Gi_A9 = Gi_147;
            if (Gi_147 >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_A9, 0, 0) && OrderSymbol() == _Symbol)
                    {
                        Gb_147 = (OrderMagicNumber() == MagicNumber_3);
                        Gi_147 = Gb_147;
                        if (Gi_147 == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3 && OrderType() == OP_SELL)
                        {
                            Gi_A7 = OrderTicket();
                            if (Gi_A7 > Gi_A8)
                            {
                                Gd_A6 = OrderOpenPrice();
                                Gi_A8 = Gi_A7;
                            }
                        }
                    }
                    Gi_A9 = Gi_A9 - 1;
                } while (Gi_A9 >= 0);
            }
            Id_238 = Gd_A6;
            Ib_270 = false;
            Ib_278 = true;
        }
        else
        {
            if (Ib_271)
            {
                Ii_254 = Strategy3_OpenOrdersCount;
                Id_258 = MathMin(NormalizeDouble((Ld_80 * MathPow(GetBooster(Strategy3_OpenOrdersCount), Strategy3_OpenOrdersCount)), Li_E24), MaxLotSize);
                str_59 = system3_comment + "  ";
                str_5A = (string)Strategy3_OpenOrdersCount;
                str_59 = str_59 + str_5A;
                Ii_274 = f0_35(0, Id_258, NormalizeDouble(Ask, _Digits), (Ld_DD8 * Id_8), NormalizeDouble(Bid, _Digits), 0, 0, str_59, MagicNumber_3, 0, 32768);
                if (Ii_274 < 0)
                {
                    Print("Error_s3_2: ", GetLastError());
                    return;
                }
                Gd_AA = 0;
                Gi_AB = 0;
                Gi_AC = 0;
                Gi_148 = PositionsTotal() - 1;
                Gi_AD = Gi_148;
                if (Gi_148 >= 0)
                {
                    do
                    {
                        if (OrderSelect(Gi_AD, 0, 0) && OrderSymbol() == _Symbol)
                        {
                            Gb_148 = (OrderMagicNumber() == MagicNumber_3);
                            Gi_148 = Gb_148;
                            if (Gi_148 == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3 && OrderType() == OP_BUY)
                            {
                                Gi_AB = OrderTicket();
                                if (Gi_AB > Gi_AC)
                                {
                                    Gd_AA = OrderOpenPrice();
                                    Gi_AC = Gi_AB;
                                }
                            }
                        }
                        Gi_AD = Gi_AD - 1;
                    } while (Gi_AD >= 0);
                }
                Id_230 = Gd_AA;
                Ib_270 = false;
                Ib_278 = true;
            }
        }
    }
    Gi_148 = Ib_270;
    if (Gi_148 != 0 && Strategy3_OpenOrdersCount < 1 && IsTradingHours())
    {
        Ld_A0 = iHigh(_Symbol, 0, 1);
        Ld_98 = iLow(_Symbol, 0, 2);
        Id_220 = NormalizeDouble(Bid, _Digits);
        Id_228 = NormalizeDouble(Ask, _Digits);
        Gi_148 = Ib_272;
        if (Gi_148 == 0)
        {
            Gi_148 = Ib_271;
            if (Gi_148 == 0)
            {
                Ii_254 = Strategy3_OpenOrdersCount;
                Id_258 = MathMin(NormalizeDouble((Ld_80 * MathPow(GetBooster(Strategy3_OpenOrdersCount), Strategy3_OpenOrdersCount)), Li_E24), MaxLotSize);
                Gi_148 = UseStrategy_3;
                if (Gi_148 != 0)
                {
                    Gi_148 = ContinueTrading;
                    if (Gi_148 != 0)
                    {
                        if ((Ld_A0 > Ld_98))
                        {
                            if ((rsiBuffer[1] > 30))
                            {
                                str_5A = system3_comment + " ";
                                str_5B = (string)Strategy3_OpenOrdersCount;
                                str_5A = str_5A + str_5B;
                                Ii_274 = f0_35(1, Id_258, Id_220, (Ld_DD8 * Id_8), Id_220, 0, 0, str_5A, MagicNumber_3, 0, 0);
                                if (Ii_274 < 0)
                                {
                                    Print("Error_s3_3: ", GetLastError());
                                    return;
                                }
                                Gd_AE = 0;
                                Gi_AF = 0;
                                Gi_B0 = 0;
                                Gi_148 = PositionsTotal() - 1;
                                Gi_B1 = Gi_148;
                                if (Gi_148 >= 0)
                                {
                                    do
                                    {
                                        if (OrderSelect(Gi_B1, 0, 0) && OrderSymbol() == _Symbol)
                                        {
                                            Gb_148 = (OrderMagicNumber() == MagicNumber_3);
                                            Gi_148 = Gb_148;
                                            if (Gi_148 == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3 && OrderType() == OP_BUY)
                                            {
                                                Gi_AF = OrderTicket();
                                                if (Gi_AF > Gi_B0)
                                                {
                                                    Gd_AE = OrderOpenPrice();
                                                    Gi_B0 = Gi_AF;
                                                }
                                            }
                                        }
                                        Gi_B1 = Gi_B1 - 1;
                                    } while (Gi_B1 >= 0);
                                }
                                Id_230 = Gd_AE;
                                Ib_278 = true;
                            }
                        }
                        else if ((rsiBuffer[1] < 70))
                        {
                            str_5B = system3_comment + " ";
                            str_5C = (string)Ii_254;
                            str_5B = str_5B + str_5C;
                            Ii_274 = f0_35(0, Id_258, Id_228, (Ld_DD8 * Id_8), Id_228, 0, 0, str_5B, MagicNumber_3, 0, 32768);
                            if (Ii_274 < 0)
                            {
                                Print("Error_s3_4: ", GetLastError());
                                return;
                            }
                            Gd_B2 = 0;
                            Gi_B3 = 0;
                            Gi_B4 = 0;
                            Gi_148 = PositionsTotal() - 1;
                            Gi_B5 = Gi_148;
                            if (Gi_148 >= 0)
                            {
                                do
                                {
                                    if (OrderSelect(Gi_B5, 0, 0) && OrderSymbol() == _Symbol)
                                    {
                                        Gb_148 = (OrderMagicNumber() == MagicNumber_3);
                                        Gi_148 = Gb_148;
                                        if (Gi_148 == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3 && OrderType() == OP_SELL)
                                        {
                                            Gi_B3 = OrderTicket();
                                            if (Gi_B3 > Gi_B4)
                                            {
                                                Gd_B2 = OrderOpenPrice();
                                                Gi_B4 = Gi_B3;
                                            }
                                        }
                                    }
                                    Gi_B5 = Gi_B5 - 1;
                                } while (Gi_B5 >= 0);
                            }
                            Id_238 = Gd_B2;
                            Ib_278 = true;
                        }
                    }
                }
                if (Ii_274 > 0)
                {
                    Gl_148 = TimeCurrent();
                    Gd_149 = (Id_1D8 * 3600);
                    Ii_250 = (Gl_148 + Gd_149);
                }
                Ib_270 = false;
            }
        }
    }
    Gi_B6 = 0;
    Id_290 = 0;
    Gd_B7 = 0;
    Gi_149 = PositionsTotal() - 1;
    Gi_B8 = Gi_149;
    if (Gi_149 >= 0)
    {
        do
        {
            if (OrderSelect(Gi_B8, 0, 0) && OrderSymbol() == _Symbol)
            {
                Gb_149 = (OrderMagicNumber() == MagicNumber_3);
                Gi_149 = Gb_149;
                if (Gi_149 == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
                {
                    if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                    {
                     
                        Gi_B6 = Gi_B6 + 1;
                        Gd_149 = OrderProfit();
                        Id_290 = ((Gd_149 + OrderSwap()) + Id_290);
                        Gd_B7 = (OrderLots() + Gd_B7);
                    }
                }
            }
            Gi_B8 = Gi_B8 - 1;
        } while (Gi_B8 >= 0);
    }
    Strategy3_OpenOrdersCount = Gi_B6;
    Id_218 = 0;
    Ld_58 = 0;
    Ii_260 = PositionsTotal() - 1;
    if (Ii_260 >= 0)
    {
        do
        {
            Lb_DCF = OrderSelect(Ii_260, 0, 0);
            if (Lb_DCF && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
            {
                if (OrderType() == OP_BUY || OrderType() == OP_SELL)
                {
                 
                    Gd_149 = OrderOpenPrice();
                    Id_218 = ((Gd_149 * OrderLots()) + Id_218);
                    Ld_58 = (Ld_58 + OrderLots());
                }
            }
            Ii_260 = Ii_260 - 1;
        } while (Ii_260 >= 0);
    }
    if (Strategy3_OpenOrdersCount > 0)
    {
        Id_218 = NormalizeDouble((Id_218 / Ld_58), _Digits);
    }
    if (Ib_278)
    {
        Ii_260 = PositionsTotal() - 1;
        if (Ii_260 >= 0)
        {
            do
            {
                Lb_DCF = OrderSelect(Ii_260, 0, 0);
                if (Lb_DCF && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
                {
                    if (OrderType() == OP_BUY)
                    {
                        Id_1F8 = (((Ld_E18 * Id_8) * _Point) + Id_218);
                        Id_208 = Id_1F8;
                        Gd_149 = (Id_1E0 * _Point);
                        Id_268 = (Id_218 - Gd_149);
                        Ib_248 = true;
                    }
                    if (OrderType() == OP_SELL)
                    {
                        Gd_149 = ((Ld_E18 * Id_8) * _Point);
                        Id_1F8 = (Id_218 - Gd_149);
                        Id_210 = Id_1F8;
                        Id_268 = ((Id_1E0 * _Point) + Id_218);
                        Ib_248 = true;
                    }
                }
                Ii_260 = Ii_260 - 1;
            } while (Ii_260 >= 0);
        }
    }
    if (Ib_278)
    {
        Gi_149 = Ib_248;
        if (Gi_149 == 1)
        {
            Li_DC8 = PositionsTotal() - 1;
            if (Li_DC8 >= 0)
            {
                do
                {
                    Gi_BA = 0;
                    Gi_149 = OrderSelect(Li_DC8, 0, 0);
                    if (Gi_149 == 0)
                    {
                        Gi_B9 = 0;
                    }
                    else
                    {
                        if (OrderMagicNumber() != MagicNumber_3)
                        {
                            Gi_B9 = 0;
                        }
                        else
                        {
                            if (OrderSymbol() != _Symbol)
                            {
                                Gi_B9 = 0;
                            }
                            else
                            {
                                if (Gi_BA != 1)
                                {
                                    Gi_B9 = 1;
                                }
                                else
                                {
                                    Gb_149 = (OrderType() <= OP_SELL);
                                    Gi_B9 = Gb_149;
                                }
                            }
                        }
                    }
                    if (Gi_B9 != 0)
                    {
                        if (OrderModify(OrderTicket(), Id_218, OrderStopLoss(), Id_1F8, 0, 65535) != true)
                        {
                        }
                        Ib_278 = false;
                    }
                    Li_DC8 = Li_DC8 - 1;
                } while (Li_DC8 >= 0);
            }
        }
    }
    Li_4C = Ii_0;
    Ld_40 = TakeProfit;
    Lb_3F = UseStoplossPct;
    Ld_30 = StoplossPct;
    Lb_2F = UseTakeProfitPct;
    Ld_20 = TakeProfitPct;
    Lb_1F = UseTrailingStop;
    Ld_10 = StartTrailing;
    Ld_08 = StopTrailing;
    Ld_00 = Slippage;
    Gi_BB = 0;
    Id_F0 = 0;
    Gd_BC = 0;
    Gi_14B = PositionsTotal() - 1;
    Gi_BD = Gi_14B;
    if (Gi_14B >= 0)
    {
        do
        {
            if (OrderSelect(Gi_BD, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
            {
                if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                {
                 
                    Gi_BB = Gi_BB + 1;
                    Gd_BC = (OrderLots() + Gd_BC);
                    Gd_14B = OrderProfit();
                    Id_F0 = ((Gd_14B + OrderSwap()) + Id_F0);
                }
            }
            Gi_BD = Gi_BD - 1;
        } while (Gi_BD >= 0);
    }
    Ii_20 = Gi_BB;
    if (TurboMode)
    {
        if (Ii_20 == 1)
        {
            Id_40 = (GetPipStarter(Ii_20) / TurboDivider);
        }
        if (Ii_20 == 2)
        {
            Id_40 = ((GetPipStarter(Ii_20) / TurboDivider) * 2);
        }
        if (Ii_20 >= 3)
        {
            Id_40 = GetPipStarter(Ii_20);
        }
    }
    else
    {
        Id_40 = GetPipStarter(Ii_20);
    }
    if (MM == 1)
    {
        if ((ceil(AccountBalance()) < 999))
        {
            Ld_78 = inputLots;
        }
        else
        {
            Ld_78 = (ceil((AccountBalance() / Divider)) * 1E-05);
        }
    }
    else
    {
        Ld_78 = inputLots;
    }
    if (Lb_1F)
    {
        f0_33(Ld_10, Ld_08, Id_70);
    }
    if (Ib_30)
    {
        Gl_14B = TimeCurrent();
        Gl_14C = Ii_A8;
        if (Gl_14B >= Gl_14C)
        {
            Gi_14C = PositionsTotal() - 1;
            Gi_BE = Gi_14C;
            if (Gi_14C >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_BE, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
                    {
                        if (OrderType() == OP_BUY)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Bid, (Id_48 * Id_8), 11119017);
                        }
                        if (OrderType() == OP_SELL)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Ask, (Id_48 * Id_8), 3145645);
                        }
                    }
                    Sleep(500);
                    Gi_BE = Gi_BE - 1;
                } while (Gi_BE >= 0);
            }
            Print("Closed All system 1 trades due to TimeOut");
        }
    }
    Gd_BF = 0;
    Ii_B8 = PositionsTotal() - 1;
    if (Ii_B8 >= 0)
    {
        do
        {
            if (OrderSelect(Ii_B8, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
            {
                if (OrderType() == OP_BUY || OrderType() == OP_SELL)
                {
                 
                    Gd_BF = (Gd_BF + OrderProfit());
                }
            }
            Ii_B8 = Ii_B8 - 1;
        } while (Ii_B8 >= 0);
    }
    Ld_EF8 = Gd_BF;
    if (Lb_3F && (Gd_BF < 0))
    {
        Gd_152 = fabs(Gd_BF);
        Gd_153 = (Ld_30 / 100);
        Gi_C0 = 0;
        Id_F0 = 0;
        Gd_C1 = 0;
        Gi_154 = PositionsTotal() - 1;
        Gi_C2 = Gi_154;
        if (Gi_154 >= 0)
        {
            do
            {
                if (OrderSelect(Gi_C2, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
                {
                    if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                    {
                     
                        Gi_C0 = Gi_C0 + 1;
                        Gd_C1 = (OrderLots() + Gd_C1);
                        Gd_154 = OrderProfit();
                        Id_F0 = ((Gd_154 + OrderSwap()) + Id_F0);
                    }
                }
                Gi_C2 = Gi_C2 - 1;
            } while (Gi_C2 >= 0);
        }
        if (Gi_C0 == 0)
        {
            Id_D8 = AccountEquity();
        }
        if ((Id_D8 < Id_E0))
        {
            Id_D8 = Id_E0;
        }
        else
        {
            Id_D8 = AccountEquity();
        }
        Id_E0 = AccountEquity();
        if ((Gd_152 > (Gd_153 * Id_D8)))
        {
            Gi_154 = PositionsTotal() - 1;
            Gi_C3 = Gi_154;
            if (Gi_154 >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_C3, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
                    {
                        if (OrderType() == OP_BUY)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Bid, (Id_48 * Id_8), 11119017);
                        }
                        if (OrderType() == OP_SELL)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Ask, (Id_48 * Id_8), 3145645);
                        }
                    }
                    Sleep(500);
                    Gi_C3 = Gi_C3 - 1;
                } while (Gi_C3 >= 0);
            }
            Print("Closed all trades under this pair because StoplossPCT was met");
            Ib_D0 = false;
        }
    }
    if (Lb_2F && (Ld_EF8 > 0))
    {
        Gd_15A = fabs(Ld_EF8);
        Gd_15B = (Ld_20 / 100);
        Gi_C4 = 0;
        Id_F0 = 0;
        Gd_C5 = 0;
        Gi_15C = PositionsTotal() - 1;
        Gi_C6 = Gi_15C;
        if (Gi_15C >= 0)
        {
            do
            {
                if (OrderSelect(Gi_C6, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
                {
                    if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                    {
                     
                        Gi_C4 = Gi_C4 + 1;
                        Gd_C5 = (OrderLots() + Gd_C5);
                        Gd_15C = OrderProfit();
                        Id_F0 = ((Gd_15C + OrderSwap()) + Id_F0);
                    }
                }
                Gi_C6 = Gi_C6 - 1;
            } while (Gi_C6 >= 0);
        }
        if (Gi_C4 == 0)
        {
            Id_D8 = AccountEquity();
        }
        if ((Id_D8 < Id_E0))
        {
            Id_D8 = Id_E0;
        }
        else
        {
            Id_D8 = AccountEquity();
        }
        Id_E0 = AccountEquity();
        if ((Gd_15A > (Gd_15B * Id_D8)))
        {
            Gi_15C = PositionsTotal() - 1;
            Gi_C7 = Gi_15C;
            if (Gi_15C >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_C7, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
                    {
                        if (OrderType() == OP_BUY)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Bid, (Id_48 * Id_8), 11119017);
                        }
                        if (OrderType() == OP_SELL)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Ask, (Id_48 * Id_8), 3145645);
                        }
                    }
                    Sleep(500);
                    Gi_C7 = Gi_C7 - 1;
                } while (Gi_C7 >= 0);
            }
            Print("Closed all trades under this pair because TakeProfitPCT was met");
            Ib_D0 = false;
        }
    }
    if (UseDollarTakeProfit_s1 && (Ld_EF8 > DollarTakeProfit_s1))
    {
        Gi_162 = PositionsTotal() - 1;
        Gi_C8 = Gi_162;
        if (Gi_162 >= 0)
        {
            do
            {
                if (OrderSelect(Gi_C8, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
                {
                    if (OrderType() == OP_BUY)
                    {
                        OrderClose(OrderTicket(), OrderLots(), Bid, (Id_48 * Id_8), 11119017);
                    }
                    if (OrderType() == OP_SELL)
                    {
                        OrderClose(OrderTicket(), OrderLots(), Ask, (Id_48 * Id_8), 3145645);
                    }
                }
                Sleep(500);
                Gi_C8 = Gi_C8 - 1;
            } while (Gi_C8 >= 0);
        }
        Print("Closed all Strategy 1 trades under this pair because DollarTakeProfit was met!");
        Ib_D0 = false;
    }
    Gl_169 = Ii_A4;
    if (Time[0] != Gl_169)
    {
        Ii_A4 = Time[0];
        Gi_C9 = 0;
        Id_F0 = 0;
        Gd_CA = 0;
        Gi_16A = PositionsTotal() - 1;
        Gi_CB = Gi_16A;
        if (Gi_16A >= 0)
        {
            do
            {
                if (OrderSelect(Gi_CB, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
                {
                    if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                    {
                     
                        Gi_C9 = Gi_C9 + 1;
                        Gd_CA = (OrderLots() + Gd_CA);
                        Gd_16A = OrderProfit();
                        Id_F0 = ((Gd_16A + OrderSwap()) + Id_F0);
                    }
                }
                Gi_CB = Gi_CB - 1;
            } while (Gi_CB >= 0);
        }
        Strategy1_OpenOrdersCount = Gi_C9;
        if (Gi_C9 == 0)
        {
            Ib_A0 = false;
        }
        Ii_B8 = PositionsTotal() - 1;
        if (Ii_B8 >= 0)
        {
            do
            {
                Lb_DCF = OrderSelect(Ii_B8, 0, 0);
                if (Lb_DCF && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
                {
                    if (OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1 && OrderType() == OP_BUY)
                    {
                        Ib_C9 = true;
                        Ib_CA = false;
                        break;
                    }
                    if (OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1 && OrderType() == OP_SELL)
                    {
                        Ib_C9 = false;
                        Ib_CA = true;
                        break;
                    }
                }
                Ii_B8 = Ii_B8 - 1;
            } while (Ii_B8 >= 0);
        }
        if (Strategy1_OpenOrdersCount > 0 && MaxTrades_1 >= Strategy1_OpenOrdersCount)
        {
            Gd_CC = 0;
            Gi_CD = 0;
            Gi_CE = 0;
            Gi_16A = PositionsTotal() - 1;
            Gi_CF = Gi_16A;
            if (Gi_16A >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_CF, 0, 0) && OrderSymbol() == _Symbol)
                    {
                        Gb_16A = (OrderMagicNumber() == MagicNumber_1);
                        Gi_16A = Gb_16A;
                        if (Gi_16A == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1 && OrderType() == OP_BUY)
                        {
                            Gi_CD = OrderTicket();
                            if (Gi_CD > Gi_CE)
                            {
                                Gd_CC = OrderOpenPrice();
                                Gi_CE = Gi_CD;
                            }
                        }
                    }
                    Gi_CF = Gi_CF - 1;
                } while (Gi_CF >= 0);
            }
            Id_88 = Gd_CC;
            Gd_D0 = 0;
            Gi_D1 = 0;
            Gi_D2 = 0;
            Gi_16A = PositionsTotal() - 1;
            Gi_D3 = Gi_16A;
            if (Gi_16A >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_D3, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1 && OrderType() == OP_SELL)
                    {
                        Gi_D1 = OrderTicket();
                        if (Gi_D1 > Gi_D2)
                        {
                            Gd_D0 = OrderOpenPrice();
                            Gi_D2 = Gi_D1;
                        }
                    }
                    Gi_D3 = Gi_D3 - 1;
                } while (Gi_D3 >= 0);
            }
            Id_90 = Gd_D0;
            Gi_16A = Ib_C9;
            if (Gi_16A != 0)
            {
                Gd_16A = (Id_88 - Ask);
                if ((Gd_16A >= ((Id_40 * Id_8) * _Point)))
                {
                    Ib_C8 = true;
                }
            }
            Gi_16A = Ib_CA;
            if (Gi_16A != 0)
            {
                Gd_16A = (Bid - Id_90);
                if ((Gd_16A >= ((Id_40 * Id_8) * _Point)))
                {
                    Ib_C8 = true;
                }
            }
        }
        if (Strategy1_OpenOrdersCount < 1)
        {
            Ib_CA = false;
            Ib_C9 = false;
            Ib_C8 = true;
            Id_58 = AccountEquity();
        }
        if (Ib_C8 && IsTradingHours())
        {
            Gd_D4 = 0;
            Gi_D5 = 0;
            Gi_D6 = 0;
            Gi_16A = PositionsTotal() - 1;
            Gi_D7 = Gi_16A;
            if (Gi_16A >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_D7, 0, 0) && OrderSymbol() == _Symbol)
                    {
                        Gb_16A = (OrderMagicNumber() == MagicNumber_1);
                        Gi_16A = Gb_16A;
                        if (Gi_16A == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1 && OrderType() == OP_BUY)
                        {
                            Gi_D5 = OrderTicket();
                            if (Gi_D5 > Gi_D6)
                            {
                                Gd_D4 = OrderOpenPrice();
                                Gi_D6 = Gi_D5;
                            }
                        }
                    }
                    Gi_D7 = Gi_D7 - 1;
                } while (Gi_D7 >= 0);
            }
            Id_88 = Gd_D4;
            Gd_D8 = 0;
            Gi_D9 = 0;
            Gi_DA = 0;
            Gi_16A = PositionsTotal() - 1;
            Gi_DB = Gi_16A;
            if (Gi_16A >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_DB, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1 && OrderType() == OP_SELL)
                    {
                        Gi_D9 = OrderTicket();
                        if (Gi_D9 > Gi_DA)
                        {
                            Gd_D8 = OrderOpenPrice();
                            Gi_DA = Gi_D9;
                        }
                    }
                    Gi_DB = Gi_DB - 1;
                } while (Gi_DB >= 0);
            }
            Id_90 = Gd_D8;
            if (Ib_CA)
            {
                Ii_AC = Strategy1_OpenOrdersCount;
                Id_B0 = MathMin(NormalizeDouble((Ld_78 * MathPow(GetBooster(Strategy1_OpenOrdersCount), Strategy1_OpenOrdersCount)), Li_4C), MaxLotSize);
                str_5C = system1_comment + " ";
                str_5D = (string)Strategy1_OpenOrdersCount;
                str_5C = str_5C + str_5D;
                Ii_CC = f0_7(1, Id_B0, NormalizeDouble(Bid, _Digits), (Ld_00 * Id_8), NormalizeDouble(Ask, _Digits), 0, 0, str_5C, MagicNumber_1, 0, 0);
                if (Ii_CC < 0)
                {
                    Print("Error_s1_1: ", GetLastError());
                    return;
                }
                Gd_DC = 0;
                Gi_DD = 0;
                Gi_DE = 0;
                Gi_16B = PositionsTotal() - 1;
                Gi_DF = Gi_16B;
                if (Gi_16B >= 0)
                {
                    do
                    {
                        if (OrderSelect(Gi_DF, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1 && OrderType() == OP_SELL)
                        {
                            Gi_DD = OrderTicket();
                            if (Gi_DD > Gi_DE)
                            {
                                Gd_DC = OrderOpenPrice();
                                Gi_DE = Gi_DD;
                            }
                        }
                        Gi_DF = Gi_DF - 1;
                    } while (Gi_DF >= 0);
                }
                Id_90 = Gd_DC;
                Ib_C8 = false;
                Ib_D0 = true;
            }
            else
            {
                if (Ib_C9)
                {
                    Ii_AC = Strategy1_OpenOrdersCount;
                    Id_B0 = MathMin(NormalizeDouble((Ld_78 * MathPow(GetBooster(Strategy1_OpenOrdersCount), Strategy1_OpenOrdersCount)), Li_4C), MaxLotSize);
                    str_5D = system1_comment + " ";
                    str_5E = (string)Strategy1_OpenOrdersCount;
                    str_5D = str_5D + str_5E;
                    Ii_CC = f0_7(0, Id_B0, NormalizeDouble(Ask, _Digits), (Ld_00 * Id_8), NormalizeDouble(Bid, _Digits), 0, 0, str_5D, MagicNumber_1, 0, 32768);
                    if (Ii_CC < 0)
                    {
                        Print("Error:_s1_2 ", GetLastError());
                        return;
                    }
                    Gd_E0 = 0;
                    Gi_E1 = 0;
                    Gi_E2 = 0;
                    Gi_16C = PositionsTotal() - 1;
                    Gi_E3 = Gi_16C;
                    if (Gi_16C >= 0)
                    {
                        do
                        {
                            if (OrderSelect(Gi_E3, 0, 0) && OrderSymbol() == _Symbol)
                            {
                                Gb_16C = (OrderMagicNumber() == MagicNumber_1);
                                Gi_16C = Gb_16C;
                                if (Gi_16C == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1 && OrderType() == OP_BUY)
                                {
                                    Gi_E1 = OrderTicket();
                                    if (Gi_E1 > Gi_E2)
                                    {
                                        Gd_E0 = OrderOpenPrice();
                                        Gi_E2 = Gi_E1;
                                    }
                                }
                            }
                            Gi_E3 = Gi_E3 - 1;
                        } while (Gi_E3 >= 0);
                    }
                    Id_88 = Gd_E0;
                    Ib_C8 = false;
                    Ib_D0 = true;
                }
            }
        }
    }
    Gl_16C = iTime(NULL, (ENUM_TIMEFRAMES)Ii_24, 0);
    Gl_16D = Ii_E8;
    if (Gl_16C != Gl_16D && IsTradingHours())
    {
        Li_74 = PositionsTotal();
        Li_70 = 0;
        Li_DC4 = Li_74;
        if (Li_74 >= 1)
        {
            do
            {
                Lb_DCF = OrderSelect((Li_DC4 - 1), 0, 0);
                if (Lb_DCF && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
                {
                    Li_70 = Li_70 + 1;
                }
                Li_DC4 = Li_DC4 - 1;
            } while (Li_DC4 >= 1);
        }
        if (Li_74 == 0 || Li_70 < 1)
        {
         
            Ld_90 = iClose(_Symbol, 0, 2);
            Ld_88 = iClose(_Symbol, 0, 1);
            Id_78 = NormalizeDouble(Bid, _Digits);
            Id_80 = NormalizeDouble(Ask, _Digits);
            if (Ib_CA == 0 && Ib_C9 == 0)
            {
                Ii_AC = Strategy1_OpenOrdersCount;
                Id_B0 = MathMin(NormalizeDouble((Ld_78 * MathPow(GetBooster(Strategy1_OpenOrdersCount), Strategy1_OpenOrdersCount)), Li_4C), MaxLotSize);
                if ((Ld_90 > Ld_88) && UseStrategy_1 && ContinueTrading)
                {
                    str_5E = system1_comment + " ";
                    str_5F = (string)Strategy1_OpenOrdersCount;
                    str_5E = str_5E + str_5F;
                    Ii_CC = f0_7(1, Id_B0, Id_78, (Ld_00 * Id_8), Id_78, 0, 0, str_5E, MagicNumber_1, 0, 0);
                    if (Ii_CC < 0)
                    {
                        Print("Error_s1_3: ", GetLastError());
                        return;
                    }
                    Gd_E4 = 0;
                    Gi_E5 = 0;
                    Gi_E6 = 0;
                    Gi_16D = PositionsTotal() - 1;
                    Gi_E7 = Gi_16D;
                    if (Gi_16D >= 0)
                    {
                        do
                        {
                            if (OrderSelect(Gi_E7, 0, 0) && OrderSymbol() == _Symbol)
                            {
                                Gb_16D = (OrderMagicNumber() == MagicNumber_1);
                                Gi_16D = Gb_16D;
                                if (Gi_16D == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1 && OrderType() == OP_BUY)
                                {
                                    Gi_E5 = OrderTicket();
                                    if (Gi_E5 > Gi_E6)
                                    {
                                        Gd_E4 = OrderOpenPrice();
                                        Gi_E6 = Gi_E5;
                                    }
                                }
                            }
                            Gi_E7 = Gi_E7 - 1;
                        } while (Gi_E7 >= 0);
                    }
                    Id_88 = Gd_E4;
                    Ib_D0 = true;
                }
            }
            else
            {
                Gi_16D = UseStrategy_1;
                if (Gi_16D != 0)
                {
                    Gi_16D = ContinueTrading;
                    if (Gi_16D != 0)
                    {
                        str_5F = system1_comment + " ";
                        str_60 = (string)Ii_AC;
                        str_5F = str_5F + str_60;
                        Ii_CC = f0_7(0, Id_B0, Id_80, (Ld_00 * Id_8), Id_80, 0, 0, str_5F, MagicNumber_1, 0, 32768);
                        if (Ii_CC < 0)
                        {
                            Print("Error_s1_4: ", GetLastError());
                            return;
                        }
                        Gd_E8 = 0;
                        Gi_E9 = 0;
                        Gi_EA = 0;
                        Gi_16D = PositionsTotal() - 1;
                        Gi_EB = Gi_16D;
                        if (Gi_16D >= 0)
                        {
                            do
                            {
                                if (OrderSelect(Gi_EB, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1 && OrderType() == OP_SELL)
                                {
                                    Gi_E9 = OrderTicket();
                                    if (Gi_E9 > Gi_EA)
                                    {
                                        Gd_E8 = OrderOpenPrice();
                                        Gi_EA = Gi_E9;
                                    }
                                }
                                Gi_EB = Gi_EB - 1;
                            } while (Gi_EB >= 0);
                        }
                        Id_90 = Gd_E8;
                        Ib_D0 = true;
                    }
                }
            }
            if (Ii_CC > 0)
            {
                Gl_16D = TimeCurrent();
                Gd_16E = (Id_38 * 3600);
                Ii_A8 = (Gl_16D + Gd_16E);
            }
            Ib_C8 = false;
        }
        Ii_E8 = iTime(NULL, (ENUM_TIMEFRAMES)Ii_24, 0);
    }
    Gi_EC = 0;
    Id_F0 = 0;
    Gd_ED = 0;
    Gi_16E = PositionsTotal() - 1;
    Gi_EE = Gi_16E;
    if (Gi_16E >= 0)
    {
        do
        {
            if (OrderSelect(Gi_EE, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
            {
                if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                {
                 
                    Gi_EC = Gi_EC + 1;
                    Gd_ED = (OrderLots() + Gd_ED);
                    Gd_16E = OrderProfit();
                    Id_F0 = ((Gd_16E + OrderSwap()) + Id_F0);
                }
            }
            Gi_EE = Gi_EE - 1;
        } while (Gi_EE >= 0);
    }
    Strategy1_OpenOrdersCount = Gi_EC;
    Id_70 = 0;
    Ld_EF0 = 0;
    Ii_B8 = PositionsTotal() - 1;
    if (Ii_B8 >= 0)
    {
        do
        {
            Lb_DCF = OrderSelect(Ii_B8, 0, 0);
            if (Lb_DCF && OrderSymbol() == _Symbol)
            {
                Gb_16E = (OrderMagicNumber() == MagicNumber_1);
                Gi_16E = Gb_16E;
                if (Gi_16E == 1 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
                {
                    if (OrderType() == OP_BUY || OrderType() == OP_SELL)
                    {
                     
                        Gd_16E = OrderOpenPrice();
                        Id_70 = ((Gd_16E * OrderLots()) + Id_70);
                        Ld_EF0 = (Ld_EF0 + OrderLots());
                    }
                }
            }
            Ii_B8 = Ii_B8 - 1;
        } while (Ii_B8 >= 0);
    }
    if (Strategy1_OpenOrdersCount > 0)
    {
        Id_70 = NormalizeDouble((Id_70 / Ld_EF0), _Digits);
    }
    if (Ib_D0)
    {
        Ii_B8 = PositionsTotal() - 1;
        if (Ii_B8 >= 0)
        {
            do
            {
                Lb_DCF = OrderSelect(Ii_B8, 0, 0);
                if (Lb_DCF && OrderSymbol() == _Symbol)
                {
                    Gb_16E = (OrderMagicNumber() == MagicNumber_1);
                    Gi_16E = Gb_16E;
                    if (Gi_16E == 1)
                    {
                        if (OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1 && OrderType() == OP_BUY)
                        {
                            Id_50 = (((Ld_40 * Id_8) * _Point) + Id_70);
                            Id_60 = Id_50;
                            Gd_16E = (Id_28 * _Point);
                            Id_C0 = (Id_70 - Gd_16E);
                            Ib_A0 = true;
                        }
                        if (OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1 && OrderType() == OP_SELL)
                        {
                            Gd_16E = ((Ld_40 * Id_8) * _Point);
                            Id_50 = (Id_70 - Gd_16E);
                            Id_68 = Id_50;
                            Id_C0 = ((Id_28 * _Point) + Id_70);
                            Ib_A0 = true;
                        }
                    }
                }
                Ii_B8 = Ii_B8 - 1;
            } while (Ii_B8 >= 0);
        }
    }
    if (Ib_D0)
    {
        Gi_16E = Ib_A0;
        if (Gi_16E == 1)
        {
            Li_DC0 = PositionsTotal() - 1;
            if (Li_DC0 >= 0)
            {
                do
                {
                    Gi_F0 = 0;
                    Gi_16E = OrderSelect(Li_DC0, 0, 0);
                    if (Gi_16E == 0)
                    {
                        Gi_EF = 0;
                    }
                    else
                    {
                        if (OrderMagicNumber() != MagicNumber_1)
                        {
                            Gi_EF = 0;
                        }
                        else
                        {
                            if (OrderSymbol() != _Symbol)
                            {
                                Gi_EF = 0;
                            }
                            else
                            {
                                if (Gi_F0 != 1)
                                {
                                    Gi_EF = 1;
                                }
                                else
                                {
                                    Gb_16E = (OrderType() <= OP_SELL);
                                    Gi_EF = Gb_16E;
                                }
                            }
                        }
                    }
                    if (Gi_EF != 0)
                    {
                        if (OrderModify(OrderTicket(), Id_70, OrderStopLoss(), Id_50, 0, 65535) != true)
                        {
                        }
                        Ib_D0 = false;
                    }
                    Li_DC0 = Li_DC0 - 1;
                } while (Li_DC0 >= 0);
            }
        }
    }
    Li_EE4 = Ii_0;
    Ld_ED8 = TakeProfit;
    Lb_ED7 = UseStoplossPct;
    Ld_EC8 = StoplossPct;
    Lb_EC7 = UseTakeProfitPct;
    Ld_EB8 = TakeProfitPct;
    Lb_EB7 = UseTrailingStop;
    Ld_EA8 = StartTrailing;
    Ld_EA0 = StopTrailing;
    Ld_E98 = Slippage;
    Gi_F1 = 0;
    Gd_F2 = 0;
    Id_1C8 = 0;
    Gi_170 = PositionsTotal() - 1;
    Gi_F3 = Gi_170;
    if (Gi_170 >= 0)
    {
        do
        {
            if (OrderSelect(Gi_F3, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2)
            {
                if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                {
                 
                    Gi_F1 = Gi_F1 + 1;
                    Gd_F2 = (OrderLots() + Gd_F2);
                    Gd_170 = OrderProfit();
                    Id_1C8 = ((Gd_170 + OrderSwap()) + Id_1C8);
                }
            }
            Gi_F3 = Gi_F3 - 1;
        } while (Gi_F3 >= 0);
    }
    Ii_F8 = Gi_F1;
    if (TurboMode)
    {
        if (Ii_F8 == 1)
        {
            Id_118 = (GetPipStarter(Ii_F8) / TurboDivider);
        }
        if (Ii_F8 == 2)
        {
            Id_118 = ((GetPipStarter(Ii_F8) / TurboDivider) * 2);
        }
        if (Ii_F8 >= 3)
        {
            Id_118 = GetPipStarter(Ii_F8);
        }
    }
    else
    {
        Id_118 = GetPipStarter(Ii_F8);
    }
    if (MM)
    {
        if ((ceil(AccountBalance()) < 999))
        {
            Ld_68 = inputLots;
        }
        else
        {
            Ld_68 = (ceil((AccountBalance() / Divider)) * 1E-05);
        }
    }
    else
    {
        Ld_68 = inputLots;
    }
    if (Lb_EB7)
    {
        f0_10(Ld_EA8, Ld_EA0, Id_148);
    }
    if (Ib_108)
    {
        Gl_170 = TimeCurrent();
        Gl_171 = Ii_180;
        if (Gl_170 >= Gl_171)
        {
            Gi_171 = PositionsTotal() - 1;
            Gi_F4 = Gi_171;
            if (Gi_171 >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_F4, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2)
                    {
                        if (OrderType() == OP_BUY)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Bid, (Id_120 * Id_8), 11119017);
                        }
                        if (OrderType() == OP_SELL)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Ask, (Id_120 * Id_8), 3145645);
                        }
                    }
                    Sleep(500);
                    Gi_F4 = Gi_F4 - 1;
                } while (Gi_F4 >= 0);
            }
            Print("Closed All system 2 trades due to TimeOut");
        }
    }
    Gd_F5 = 0;
    Ii_190 = PositionsTotal() - 1;
    if (Ii_190 >= 0)
    {
        do
        {
            if (OrderSelect(Ii_190, 0, 0) && OrderSymbol() == _Symbol)
            {
                Gb_177 = (OrderMagicNumber() == MagicNumber_2);
                Gi_177 = Gb_177;
                if (Gi_177 == 1)
                {
                    if (OrderType() == OP_BUY || OrderType() == OP_SELL)
                    {
                     
                        Gd_F5 = (Gd_F5 + OrderProfit());
                    }
                }
            }
            Ii_190 = Ii_190 - 1;
        } while (Ii_190 >= 0);
    }
    Ld_E90 = Gd_F5;
    if (Lb_ED7 && (Gd_F5 < 0))
    {
        Gd_177 = fabs(Gd_F5);
        Gd_178 = (Ld_EC8 / 100);
        Gi_F6 = 0;
        Gd_F7 = 0;
        Id_1C8 = 0;
        Gi_179 = PositionsTotal() - 1;
        Gi_F8 = Gi_179;
        if (Gi_179 >= 0)
        {
            do
            {
                if (OrderSelect(Gi_F8, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2)
                {
                    if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                    {
                     
                        Gi_F6 = Gi_F6 + 1;
                        Gd_F7 = (OrderLots() + Gd_F7);
                        Gd_179 = OrderProfit();
                        Id_1C8 = ((Gd_179 + OrderSwap()) + Id_1C8);
                    }
                }
                Gi_F8 = Gi_F8 - 1;
            } while (Gi_F8 >= 0);
        }
        if (Gi_F6 == 0)
        {
            Id_1B0 = AccountEquity();
        }
        if ((Id_1B0 < Id_1B8))
        {
            Id_1B0 = Id_1B8;
        }
        else
        {
            Id_1B0 = AccountEquity();
        }
        Id_1B8 = AccountEquity();
        if ((Gd_177 > (Gd_178 * Id_1B0)))
        {
            Gi_179 = PositionsTotal() - 1;
            Gi_F9 = Gi_179;
            if (Gi_179 >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_F9, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2)
                    {
                        if (OrderType() == OP_BUY)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Bid, (Id_120 * Id_8), 11119017);
                        }
                        if (OrderType() == OP_SELL)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Ask, (Id_120 * Id_8), 3145645);
                        }
                    }
                    Sleep(500);
                    Gi_F9 = Gi_F9 - 1;
                } while (Gi_F9 >= 0);
            }
            Print("Closed all trades under this pair because StoplossPCT was met");
            Ib_1A8 = false;
        }
    }
    if (Lb_EC7 && (Ld_E90 > 0))
    {
        Gd_17F = fabs(Ld_E90);
        Gd_180 = (Ld_EB8 / 100);
        Gi_FA = 0;
        Gd_FB = 0;
        Id_1C8 = 0;
        Gi_181 = PositionsTotal() - 1;
        Gi_FC = Gi_181;
        if (Gi_181 >= 0)
        {
            do
            {
                if (OrderSelect(Gi_FC, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2)
                {
                    if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                    {
                     
                        Gi_FA = Gi_FA + 1;
                        Gd_FB = (OrderLots() + Gd_FB);
                        Gd_181 = OrderProfit();
                        Id_1C8 = ((Gd_181 + OrderSwap()) + Id_1C8);
                    }
                }
                Gi_FC = Gi_FC - 1;
            } while (Gi_FC >= 0);
        }
        if (Gi_FA == 0)
        {
            Id_1B0 = AccountEquity();
        }
        if ((Id_1B0 < Id_1B8))
        {
            Id_1B0 = Id_1B8;
        }
        else
        {
            Id_1B0 = AccountEquity();
        }
        Id_1B8 = AccountEquity();
        if ((Gd_17F > (Gd_180 * Id_1B0)))
        {
            Gi_181 = PositionsTotal() - 1;
            Gi_FD = Gi_181;
            if (Gi_181 >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_FD, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2)
                    {
                        if (OrderType() == OP_BUY)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Bid, (Id_120 * Id_8), 11119017);
                        }
                        if (OrderType() == OP_SELL)
                        {
                            OrderClose(OrderTicket(), OrderLots(), Ask, (Id_120 * Id_8), 3145645);
                        }
                    }
                    Sleep(500);
                    Gi_FD = Gi_FD - 1;
                } while (Gi_FD >= 0);
            }
            Print("Closed all trades under this pair because TakeProfitPCT was met");
            Ib_1A8 = false;
        }
    }
    if (UseDollarTakeProfit_s2 && (Ld_E90 > DollarTakeProfit_s2))
    {
        Gi_187 = PositionsTotal() - 1;
        Gi_FE = Gi_187;
        if (Gi_187 >= 0)
        {
            do
            {
                if (OrderSelect(Gi_FE, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2)
                {
                    if (OrderType() == OP_BUY)
                    {
                        OrderClose(OrderTicket(), OrderLots(), Bid, (Id_120 * Id_8), 11119017);
                    }
                    if (OrderType() == OP_SELL)
                    {
                        OrderClose(OrderTicket(), OrderLots(), Ask, (Id_120 * Id_8), 3145645);
                    }
                }
                Sleep(500);
                Gi_FE = Gi_FE - 1;
            } while (Gi_FE >= 0);
        }
        Print("Closed all Strategy 2 trades under this pair because DollarTakeProfit was met!");
        Ib_1A8 = false;
    }
    Gl_18E = Ii_17C;
    if (Time[0] != Gl_18E)
    {
        Ii_17C = Time[0];
        Gi_FF = 0;
        Gd_100 = 0;
        Id_1C8 = 0;
        Gi_18F = PositionsTotal() - 1;
        Gi_101 = Gi_18F;
        if (Gi_18F >= 0)
        {
            do
            {
                if (OrderSelect(Gi_101, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2)
                {
                    if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                    {
                     
                        Gi_FF = Gi_FF + 1;
                        Gd_100 = (OrderLots() + Gd_100);
                        Gd_18F = OrderProfit();
                        Id_1C8 = ((Gd_18F + OrderSwap()) + Id_1C8);
                    }
                }
                Gi_101 = Gi_101 - 1;
            } while (Gi_101 >= 0);
        }
        Strategy2_OpenOrdersCount = Gi_FF;
        if (Gi_FF == 0)
        {
            Ib_178 = false;
        }
        Ii_190 = PositionsTotal() - 1;
        if (Ii_190 >= 0)
        {
            do
            {
                Lb_DCF = OrderSelect(Ii_190, 0, 0);
                if (Lb_DCF && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2)
                {
                    if (OrderType() == OP_BUY)
                    {
                        Ib_1A1 = true;
                        Ib_1A2 = false;
                        break;
                    }
                    if (OrderType() == OP_SELL)
                    {
                        Ib_1A1 = false;
                        Ib_1A2 = true;
                        break;
                    }
                }
                Ii_190 = Ii_190 - 1;
            } while (Ii_190 >= 0);
        }
        if (Strategy2_OpenOrdersCount <= MaxTrades_2)
        {
            Gd_102 = 0;
            Gi_103 = 0;
            Gi_104 = 0;
            Gi_18F = PositionsTotal() - 1;
            Gi_105 = Gi_18F;
            if (Gi_18F >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_105, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2 && OrderType() == OP_BUY)
                    {
                        Gi_103 = OrderTicket();
                        if (Gi_103 > Gi_104)
                        {
                            Gd_102 = OrderOpenPrice();
                            Gi_104 = Gi_103;
                        }
                    }
                    Gi_105 = Gi_105 - 1;
                } while (Gi_105 >= 0);
            }
            Id_160 = Gd_102;
            Gd_106 = 0;
            Gi_107 = 0;
            Gi_108 = 0;
            Gi_18F = PositionsTotal() - 1;
            Gi_109 = Gi_18F;
            if (Gi_18F >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_109, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2 && OrderType() == OP_SELL)
                    {
                        Gi_107 = OrderTicket();
                        if (Gi_107 > Gi_108)
                        {
                            Gd_106 = OrderOpenPrice();
                            Gi_108 = Gi_107;
                        }
                    }
                    Gi_109 = Gi_109 - 1;
                } while (Gi_109 >= 0);
            }
            Id_168 = Gd_106;
            Gi_18F = Ib_1A1;
            if (Gi_18F != 0)
            {
                Gd_18F = (Id_160 - Ask);
                if ((Gd_18F >= ((Id_118 * Id_8) * _Point)))
                {
                    Ib_1A0 = true;
                }
            }
            Gi_18F = Ib_1A2;
            if (Gi_18F != 0)
            {
                Gd_18F = (Bid - Id_168);
                if ((Gd_18F >= ((Id_118 * Id_8) * _Point)))
                {
                    Ib_1A0 = true;
                }
            }
        }
        if (Strategy2_OpenOrdersCount < 1)
        {
            Ib_1A2 = false;
            Ib_1A1 = false;
            Ib_1A0 = true;
            Id_130 = AccountEquity();
        }
        if (Ib_1A0 && IsTradingHours())
        {
            Gd_10A = 0;
            Gi_10B = 0;
            Gi_10C = 0;
            Gi_18F = PositionsTotal() - 1;
            Gi_10D = Gi_18F;
            if (Gi_18F >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_10D, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2 && OrderType() == OP_BUY)
                    {
                        Gi_10B = OrderTicket();
                        if (Gi_10B > Gi_10C)
                        {
                            Gd_10A = OrderOpenPrice();
                            Gi_10C = Gi_10B;
                        }
                    }
                    Gi_10D = Gi_10D - 1;
                } while (Gi_10D >= 0);
            }
            Id_160 = Gd_10A;
            Gd_10E = 0;
            Gi_10F = 0;
            Gi_110 = 0;
            Gi_18F = PositionsTotal() - 1;
            Gi_111 = Gi_18F;
            if (Gi_18F >= 0)
            {
                do
                {
                    if (OrderSelect(Gi_111, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2 && OrderType() == OP_SELL)
                    {
                        Gi_10F = OrderTicket();
                        if (Gi_10F > Gi_110)
                        {
                            Gd_10E = OrderOpenPrice();
                            Gi_110 = Gi_10F;
                        }
                    }
                    Gi_111 = Gi_111 - 1;
                } while (Gi_111 >= 0);
            }
            Id_168 = Gd_10E;
            if (Ib_1A2)
            {
                Ii_184 = Strategy2_OpenOrdersCount;
                Id_188 = MathMin(NormalizeDouble((Ld_68 * MathPow(GetBooster(Strategy2_OpenOrdersCount), Strategy2_OpenOrdersCount)), Li_EE4), MaxLotSize);
                str_60 = system2_comment + " ";
                str_61 = (string)Strategy2_OpenOrdersCount;
                str_60 = str_60 + str_61;
                Ii_1A4 = f0_6(1, Id_188, NormalizeDouble(Bid, _Digits), (Ld_E98 * Id_8), NormalizeDouble(Ask, _Digits), 0, 0, str_60, MagicNumber_2, 0, 0);
                if (Ii_1A4 < 0)
                {
                    Print("Error_s2_1: ", GetLastError());
                    return;
                }
                Gd_112 = 0;
                Gi_113 = 0;
                Gi_114 = 0;
                Gi_190 = PositionsTotal() - 1;
                Gi_115 = Gi_190;
                if (Gi_190 >= 0)
                {
                    do
                    {
                        if (OrderSelect(Gi_115, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2 && OrderType() == OP_SELL)
                        {
                            Gi_113 = OrderTicket();
                            if (Gi_113 > Gi_114)
                            {
                                Gd_112 = OrderOpenPrice();
                                Gi_114 = Gi_113;
                            }
                        }
                        Gi_115 = Gi_115 - 1;
                    } while (Gi_115 >= 0);
                }
                Id_168 = Gd_112;
                Ib_1A0 = false;
                Ib_1A8 = true;
            }
            else
            {
                if (Ib_1A1)
                {
                    Ii_184 = Strategy2_OpenOrdersCount;
                    Id_188 = MathMin(NormalizeDouble((Ld_68 * MathPow(GetBooster(Strategy2_OpenOrdersCount), Strategy2_OpenOrdersCount)), Li_EE4), MaxLotSize);
                    str_61 = system2_comment + " ";
                    str_62 = (string)Strategy2_OpenOrdersCount;
                    str_61 = str_61 + str_62;
                    Ii_1A4 = f0_6(0, Id_188, NormalizeDouble(Ask, _Digits), (Ld_E98 * Id_8), NormalizeDouble(Bid, _Digits), 0, 0, str_61, MagicNumber_2, 0, 32768);
                    if (Ii_1A4 < 0)
                    {
                        Print("Error_s2_2: ", GetLastError());
                        return;
                    }
                    Gd_116 = 0;
                    Gi_117 = 0;
                    Gi_118 = 0;
                    Gi_191 = PositionsTotal() - 1;
                    Gi_119 = Gi_191;
                    if (Gi_191 >= 0)
                    {
                        do
                        {
                            if (OrderSelect(Gi_119, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2 && OrderType() == OP_BUY)
                            {
                                Gi_117 = OrderTicket();
                                if (Gi_117 > Gi_118)
                                {
                                    Gd_116 = OrderOpenPrice();
                                    Gi_118 = Gi_117;
                                }
                            }
                            Gi_119 = Gi_119 - 1;
                        } while (Gi_119 >= 0);
                    }
                    Id_160 = Gd_116;
                    Ib_1A0 = false;
                    Ib_1A8 = true;
                }
            }
        }
    }
    Gl_191 = iTime(NULL, PERIOD_M1, 0);
    Gl_192 = Ii_1C0;
    if (Gl_191 != Gl_192 && IsTradingHours())
    {
        Li_64 = PositionsTotal();
        Li_60 = 0;
        Li_DBC = Li_64;
        if (Li_64 >= 1)
        {
            do
            {
                Lb_DCF = OrderSelect((Li_DBC - 1), 0, 0);
                if (Lb_DCF && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2)
                {
                    Li_60 = Li_60 + 1;
                }
                Li_DBC = Li_DBC - 1;
            } while (Li_DBC >= 1);
        }
        if (Li_64 == 0 || Li_60 < 1)
        {         
            Ld_90 = iClose(_Symbol, 0, 2);
            Ld_88 = iClose(_Symbol, 0, 1);
            Id_150 = NormalizeDouble(Bid, _Digits);
            Id_158 = NormalizeDouble(Ask, _Digits);
            Gi_192 = Ib_1A2;
            if (Gi_192 == 0)
            {
                Gi_192 = Ib_1A1;
                if (Gi_192 == 0)
                {
                    Ii_184 = Strategy2_OpenOrdersCount;
                    Id_188 = MathMin(NormalizeDouble((Ld_68 * MathPow(GetBooster(Strategy2_OpenOrdersCount), Strategy2_OpenOrdersCount)), Li_EE4), MaxLotSize);
                    Gi_192 = UseStrategy_2;
                    if (Gi_192 != 0)
                    {
                        Gi_192 = ContinueTrading;
                        if (Gi_192 != 0)
                        {
                            if ((Ld_90 > Ld_88))
                            {
                                if ((rsiBuffer[1] > 30))
                                {
                                    str_62 = system2_comment + " ";
                                    str_63 = (string)Strategy2_OpenOrdersCount;
                                    str_62 = str_62 + str_63;
                                    Ii_1A4 = f0_6(1, Id_188, Id_150, (Ld_E98 * Id_8), Id_150, 0, 0, str_62, MagicNumber_2, 0, 0);
                                    if (Ii_1A4 < 0)
                                    {
                                        Print("Error_s2_3: ", GetLastError());
                                        return;
                                    }
                                    Gd_11A = 0;
                                    Gi_11B = 0;
                                    Gi_11C = 0;
                                    Gi_192 = PositionsTotal() - 1;
                                    Gi_11D = Gi_192;
                                    if (Gi_192 >= 0)
                                    {
                                        do
                                        {
                                            if (OrderSelect(Gi_11D, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2 && OrderType() == OP_BUY)
                                            {
                                                Gi_11B = OrderTicket();
                                                if (Gi_11B > Gi_11C)
                                                {
                                                    Gd_11A = OrderOpenPrice();
                                                    Gi_11C = Gi_11B;
                                                }
                                            }
                                            Gi_11D = Gi_11D - 1;
                                        } while (Gi_11D >= 0);
                                    }
                                    Id_160 = Gd_11A;
                                    Ib_1A8 = true;
                                }
                            }
                            else if ((rsiBuffer[1] < 70))
                            {
                                str_63 = system2_comment + " ";
                                str_64 = (string)Ii_184;
                                str_63 = str_63 + str_64;
                                Ii_1A4 = f0_6(0, Id_188, Id_158, (Ld_E98 * Id_8), Id_158, 0, 0, str_63, MagicNumber_2, 0, 32768);
                                if (Ii_1A4 < 0)
                                {
                                    Print("Error_s2_4: ", GetLastError());
                                    return;
                                }
                                Gd_11E = 0;
                                Gi_11F = 0;
                                Gi_120 = 0;
                                Gi_192 = PositionsTotal() - 1;
                                Gi_121 = Gi_192;
                                if (Gi_192 >= 0)
                                {
                                    do
                                    {
                                        if (OrderSelect(Gi_121, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2 && OrderType() == OP_SELL)
                                        {
                                            Gi_11F = OrderTicket();
                                            if (Gi_11F > Gi_120)
                                            {
                                                Gd_11E = OrderOpenPrice();
                                                Gi_120 = Gi_11F;
                                            }
                                        }
                                        Gi_121 = Gi_121 - 1;
                                    } while (Gi_121 >= 0);
                                }
                                Id_168 = Gd_11E;
                                Ib_1A8 = true;
                            }
                        }
                    }
                    if (Ii_1A4 > 0)
                    {
                        Gl_192 = TimeCurrent();
                        Gd_193 = (Id_110 * 3600);
                        Ii_180 = (Gl_192 + Gd_193);
                    }
                    Ib_1A0 = false;
                }
            }
        }
        Ii_1C0 = iTime(NULL, PERIOD_M1, 0);
    }
    Gi_122 = 0;
    Gd_123 = 0;
    Id_1C8 = 0;
    Gi_193 = PositionsTotal() - 1;
    Gi_124 = Gi_193;
    if (Gi_193 >= 0)
    {
        do
        {
            if (OrderSelect(Gi_124, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2 && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2)
            {
                if (OrderType() == OP_SELL || OrderType() == OP_BUY)
                {
                 
                    Gi_122 = Gi_122 + 1;
                    Gd_123 = (OrderLots() + Gd_123);
                    Gd_193 = OrderProfit();
                    Id_1C8 = ((Gd_193 + OrderSwap()) + Id_1C8);
                }
            }
            Gi_124 = Gi_124 - 1;
        } while (Gi_124 >= 0);
    }
    Strategy2_OpenOrdersCount = Gi_122;
    Id_148 = 0;
    Ld_E88 = 0;
    Ii_190 = PositionsTotal() - 1;
    if (Ii_190 >= 0)
    {
        do
        {
            Lb_DCF = OrderSelect(Ii_190, 0, 0);
            if (Lb_DCF && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2)
            {
                if (OrderType() == OP_BUY || OrderType() == OP_SELL)
                {
                 
                    Gd_193 = OrderOpenPrice();
                    Id_148 = ((Gd_193 * OrderLots()) + Id_148);
                    Ld_E88 = (Ld_E88 + OrderLots());
                }
            }
            Ii_190 = Ii_190 - 1;
        } while (Ii_190 >= 0);
    }
    if (Strategy2_OpenOrdersCount > 0)
    {
        Id_148 = NormalizeDouble((Id_148 / Ld_E88), _Digits);
    }
    if (Ib_1A8)
    {
        Ii_190 = PositionsTotal() - 1;
        if (Ii_190 >= 0)
        {
            do
            {
                Lb_DCF = OrderSelect(Ii_190, 0, 0);
                if (Lb_DCF && OrderSymbol() == _Symbol)
                {
                    Gb_193 = (OrderMagicNumber() == MagicNumber_2);
                    Gi_193 = Gb_193;
                    if (Gi_193 == 1)
                    {
                        if (OrderType() == OP_BUY)
                        {
                            Id_128 = (((Ld_ED8 * Id_8) * _Point) + Id_148);
                            Id_138 = Id_128;
                            Gd_193 = (Id_100 * _Point);
                            Id_198 = (Id_148 - Gd_193);
                            Ib_178 = true;
                        }
                        if (OrderType() == OP_SELL)
                        {
                            Gd_193 = ((Ld_ED8 * Id_8) * _Point);
                            Id_128 = (Id_148 - Gd_193);
                            Id_140 = Id_128;
                            Id_198 = ((Id_100 * _Point) + Id_148);
                            Ib_178 = true;
                        }
                    }
                }
                Ii_190 = Ii_190 - 1;
            } while (Ii_190 >= 0);
        }
    }
    if (Ib_1A8 == false) return;
    Gi_193 = Ib_178;
    if (Gi_193 != 1) return;
    Li_DB8 = PositionsTotal() - 1;
    if (Li_DB8 < 0) return;
    do
    {
        Gi_126 = 0;
        Gi_193 = OrderSelect(Li_DB8, 0, 0);
        if (Gi_193 == 0)
        {
            Gi_125 = 0;
        }
        else
        {
            if (OrderMagicNumber() != MagicNumber_2)
            {
                Gi_125 = 0;
            }
            else
            {
                if (OrderSymbol() != _Symbol)
                {
                    Gi_125 = 0;
                }
                else
                {
                    if (Gi_126 != 1)
                    {
                        Gi_125 = 1;
                    }
                    else
                    {
                        Gb_193 = (OrderType() <= OP_SELL);
                        Gi_125 = Gb_193;
                    }
                }
            }
        }
        if (Gi_125 != 0)
        {
            if (OrderModify(OrderTicket(), Id_148, OrderStopLoss(), Id_128, 0, 65535) != true)
            {
            }
            Ib_1A8 = false;
        }
        Li_DB8 = Li_DB8 - 1;
    } while (Li_DB8 >= 0);
                                          
}


//+==================================================================+
//| V1.3: OnTradeTransaction - כל המדידות אחרי הפתיחה               |
//+==================================================================+
void OnTradeTransaction(const MqlTradeTransaction& trans,
                        const MqlTradeRequest&     request,
                        const MqlTradeResult&      result)
{
    if(!V1_LogOnlyMode) return;
    if(trans.type != TRADE_TRANSACTION_DEAL_ADD) return;
    
    ulong dealTicket = trans.deal;
    if(!HistoryDealSelect(dealTicket)) return;
    
    long dealEntry = HistoryDealGetInteger(dealTicket, DEAL_ENTRY);
    if(dealEntry != DEAL_ENTRY_IN) return;  // רק עסקאות פתיחה
    
    string dealSymbol = HistoryDealGetString(dealTicket, DEAL_SYMBOL);
    if(dealSymbol != _Symbol) return;
    
    long dealType = HistoryDealGetInteger(dealTicket, DEAL_TYPE);
    int  orderType = (dealType == DEAL_TYPE_BUY ? 0 : 1);
    double dealVolume = HistoryDealGetDouble(dealTicket, DEAL_VOLUME);
    double dealPrice  = HistoryDealGetDouble(dealTicket, DEAL_PRICE);
    long   dealMagic  = HistoryDealGetInteger(dealTicket, DEAL_MAGIC);
    string dealComment = HistoryDealGetString(dealTicket, DEAL_COMMENT);
    double dealProfit  = HistoryDealGetDouble(dealTicket, DEAL_PROFIT);
    datetime dealTime  = (datetime)HistoryDealGetInteger(dealTicket, DEAL_TIME);
    
    g_V1_TotalRealOpened++;
    
    // אימות מול Intent
    int intentIdx = -1;
    bool matched = V1_FindMatchingIntent(dealSymbol, orderType, dealVolume, dealMagic, intentIdx);
    
    if(matched && intentIdx >= 0)
    {
        g_V1_RecentIntents[intentIdx].matched = true;
    }
    else
    {
        g_V1_OpenedWithoutIntent++;
        if(V1_LogLevel >= 2)
        {
            Print("V1.3 WARNING: Position opened without prior intent! ",
                  "symbol=", dealSymbol, " type=", (orderType==0?"BUY":"SELL"),
                  " volume=", dealVolume, " magic=", dealMagic);
        }
    }
    
    // סיווג ב-OnTradeTransaction בלבד (לא משבש state)
    SR_TRADE_REASON reason = V1_ClassifyByComment(dealComment);
    
    if(reason == SR_REASON_NORMAL)        g_V1_Intents_Normal++;
    else if(reason == SR_REASON_BOOSTER)  g_V1_Intents_Booster++;
    else if(reason == SR_REASON_RECOVERY) g_V1_Intents_Recovery++;
    
    // CSV
    V1_WriteCSVRecord("DEAL_OPENED", dealTime, dealSymbol, orderType,
                      dealVolume, dealMagic, dealComment, reason,
                      dealPrice, dealProfit, matched);
}

void OnDeinit(const int reason)
{
    string str_0;
    string str_1;

    Gi_0 = 0;
    Gi_1 = 0;
    str_1 = WindowExpertName();
    Gi_0 = 1;
    do
    {
        Gi_0 = 0;
        Gi_1 = 0;
        if (ObjectsTotal(-1) > 0)
        {
            do
            {
                str_0 = ObjectName(ChartID(), Gi_1, 0, -1);
                if (StringFind(str_0, str_1, 0) > -1)
                {
                    ObjectDelete(ChartID(), str_0);
                    Gi_0 = Gi_0 + 1;
                }
                Gi_1 = Gi_1 + 1;
            } while (Gi_1 < ObjectsTotal(-1));
        }
    } while (Gi_0 > 0);
    Comment("");
    
    // === V1.3: סיכום ===
    if(V1_LogOnlyMode)
    {
        Print("=================================================================");
        Print("V1.3 LogOnly Audit - SUMMARY");
        Print("=================================================================");
        Print("Total trade intents:           ", g_V1_TotalIntents);
        Print("Total real opened trades:      ", g_V1_TotalRealOpened);
        Print("Opened WITHOUT prior intent:   ", g_V1_OpenedWithoutIntent);
        Print("");
        Print("--- Classified by Comment ---");
        Print("  NORMAL:    ", g_V1_Intents_Normal);
        Print("  BOOSTER:   ", g_V1_Intents_Booster);
        Print("  RECOVERY:  ", g_V1_Intents_Recovery);
        Print("=================================================================");
        
        if(g_V1_CSV_Handle != INVALID_HANDLE)
        {
            FileFlush(g_V1_CSV_Handle);
            FileClose(g_V1_CSV_Handle);
            Print("V1.3 LogOnly: CSV closed: ", g_V1_CSV_Filename);
        }
    }
}

int f0_35(int arg_0, double arg_1, double arg_2, double arg_3, double arg_4, int arg_5, int arg_6, string arg_7, int arg_8, int arg_9, int arg_A)
{
   if (arg_0 == OP_BUY && !AllowBUY)
   {
      Print("BUY is not allowed");
      return -1;
   }
   
   if (arg_0 == OP_SELL && !AllowSELL)
   {
      Print("SELL is not allowed");
      return -1;
   }
   
    int Li_C;
    int Li_8;
    int Li_4;
    int Li_0;
    int Li_EC;

    Li_C = 0;
    Li_8 = 0;
    Li_4 = 0;
    Li_0 = 0;
    Li_EC = 0;
    Gd_0 = 0;
    Gd_1 = 0;
    Gi_2 = 0;
    Gd_3 = 0;
    Gd_4 = 0;
    Gi_5 = 0;
    Gd_6 = 0;
    Gd_7 = 0;
    Gi_8 = 0;
    Gd_9 = 0;
    Gd_A = 0;
    Gi_B = 0;

    Li_8 = 0;
    Li_4 = 0;
    Li_0 = 0;
    Li_EC = 100;
    if (arg_0 == 0)
    {
        Li_0 = 0;
        if (Li_EC <= 0) return Li_8;
        do
        {
            Gi_C = arg_A;
            Gi_5 = arg_6;
            Gd_4 = Ask;
            if (arg_6 == 0)
            {
                Gd_3 = 0;
            }
            else
            {
                Gd_3 = ((Gi_5 * _Point) + Gd_4);
            }
            Gi_2 = arg_5;
            Gd_1 = Bid;
            if (arg_5 == 0)
            {
                Gd_0 = 0;
            }
            else
            {
                Gd_11 = (Gi_2 * _Point);
                Gd_0 = (Gd_1 - Gd_11);
            }
            if (Ask - Bid > MaxSpread * _Point)
            {
               Li_8 = 0;
               Print("Spread is too big");
            }
            else
               Li_8 = OrderSend(_Symbol, 0, arg_1, NormalizeDouble(Ask, _Digits), (arg_3 * Id_8), NormalizeDouble(Gd_0, _Digits), NormalizeDouble(Gd_3, _Digits), arg_7, arg_8, arg_9, Gi_C);
            Gi_12 = GetLastError();
            Li_4 = Gi_12;
            if (Gi_12 == 0) return Li_8;
            if (Gi_12 != 4) return Li_8;
            if (Gi_12 != 137) return Li_8;
            if (Gi_12 != 146) return Li_8;
            if (Gi_12 != 136) return Li_8;
            Sleep(3000);
            Li_0 = Li_0 + 1;
        } while (Li_0 < Li_EC);
        return Li_8;
    }
    else if (arg_0 == 1)
    {
        Li_0 = 0;
        if (Li_EC <= 0) return Li_8;
        do
        {
            Gi_12 = arg_A;
            Gi_B = arg_6;
            Gd_A = Bid;
            if (arg_6 == 0)
            {
                Gd_9 = 0;
            }
            else
            {
                Gd_16 = (Gi_B * _Point);
                Gd_9 = (Gd_A - Gd_16);
            }
            Gi_8 = arg_5;
            Gd_7 = Ask;
            if (arg_5 == 0)
            {
                Gd_6 = 0;
            }
            else
            {
                Gd_6 = ((Gi_8 * _Point) + Gd_7);
            }
            if (Ask - Bid > MaxSpread * _Point)
            {
               Li_8 = 0;
               Print("Spread is too big");
            }
            else
               Li_8 = OrderSend(_Symbol, 1, arg_1, NormalizeDouble(Bid, _Digits), (arg_3 * Id_8), NormalizeDouble(Gd_6, _Digits), NormalizeDouble(Gd_9, _Digits), arg_7, arg_8, arg_9, Gi_12);
            Gi_18 = GetLastError();
            Li_4 = Gi_18;
            if (Gi_18 == 0) return Li_8;
            if (Gi_18 != 4) return Li_8;
            if (Gi_18 != 137) return Li_8;
            if (Gi_18 != 146) return Li_8;
            if (Gi_18 != 136) return Li_8;
            Sleep(3500);
            Li_0 = Li_0 + 1;
        } while (Li_0 < Li_EC);
    }
    Li_C = Li_8;
   
    return Li_C;
}

void f0_24(double arg_0, double arg_1, double arg_2)
{
    int Li_C;
    double Ld_0;
    double Ld_E8;
    int Li_E4;
    bool Lb_E3;
    bool Lb_E2;

    Li_C = 0;
    Ld_0 = 0;
    Ld_E8 = 0;
    Li_E4 = 0;
    Lb_E3 = false;
    Lb_E2 = false;
    Li_C = 0;
    Ld_0 = 0;
    Ld_E8 = 0;
    if ((arg_1 == 0)) return;
    Li_E4 = PositionsTotal() - 1;
    if (Li_E4 < 0) return;
    do
    {
        if (OrderSelect(Li_E4, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_3)
        {
            if (OrderType() == OP_BUY)
            {
                Gd_0 = (Bid - arg_2);
                Gd_0 = floor((Gd_0 / _Point));
                Li_C = Gd_0;
                if (Li_C >= arg_0)
                {
                    Ld_0 = OrderStopLoss();
                    Gd_0 = ((arg_1 * Id_8) * _Point);
                    Ld_E8 = (Bid - Gd_0);
                    if ((Ld_0 == 0) || (Ld_0 < Ld_E8))
                    {
                     
                        Lb_E3 = OrderModify(OrderTicket(), arg_2, Ld_E8, OrderTakeProfit(), 0, 8421504);
                    }
                }
            }
            else if (OrderType() == OP_SELL)
            {
                Gd_1 = (arg_2 - Ask);
                Gd_1 = floor((Gd_1 / _Point));
                Li_C = Gd_1;
                if (Li_C >= arg_0)
                {
                    Ld_0 = OrderStopLoss();
                    Ld_E8 = (((arg_1 * Id_8) * _Point) + Ask);
                    if ((Ld_0 == 0) || (Ld_0 > Ld_E8))
                    {
                     
                        Lb_E2 = OrderModify(OrderTicket(), arg_2, Ld_E8, OrderTakeProfit(), 0, 8388352);
                    }
                }
            }
        }
        Li_E4 = Li_E4 - 1;
    } while (Li_E4 >= 0);
                                          
}

int f0_7(int arg_0, double arg_1, double arg_2, double arg_3, double arg_4, int arg_5, int arg_6, string arg_7, int arg_8, int arg_9, int arg_A)
{
   if (arg_0 == OP_BUY && !AllowBUY)
   {
      Print("BUY is not allowed");
      return -1;
   }
   
   if (arg_0 == OP_SELL && !AllowSELL)
   {
      Print("SELL is not allowed");
      return -1;
   }
   
    int Li_C;
    int Li_8;
    int Li_4;
    int Li_0;
    int Li_EC;

    Li_C = 0;
    Li_8 = 0;
    Li_4 = 0;
    Li_0 = 0;
    Li_EC = 0;
    Gd_0 = 0;
    Gd_1 = 0;
    Gi_2 = 0;
    Gd_3 = 0;
    Gd_4 = 0;
    Gi_5 = 0;
    Gd_6 = 0;
    Gd_7 = 0;
    Gi_8 = 0;
    Gd_9 = 0;
    Gd_A = 0;
    Gi_B = 0;

    Li_8 = 0;
    Li_4 = 0;
    Li_0 = 0;
    Li_EC = 100;
    if (arg_0 == 0)
    {
        Li_0 = 0;
        if (Li_EC <= 0) return Li_8;
        do
        {
            Gi_C = arg_A;
            Gi_5 = arg_6;
            Gd_4 = Ask;
            if (arg_6 == 0)
            {
                Gd_3 = 0;
            }
            else
            {
                Gd_3 = ((Gi_5 * _Point) + Gd_4);
            }
            Gi_2 = arg_5;
            Gd_1 = Bid;
            if (arg_5 == 0)
            {
                Gd_0 = 0;
            }
            else
            {
                Gd_11 = (Gi_2 * _Point);
                Gd_0 = (Gd_1 - Gd_11);
            }
            if (Ask - Bid > MaxSpread * _Point)
            {
               Li_8 = 0;
               Print("Spread is too big");
            }
            else
               Li_8 = OrderSend(_Symbol, 0, arg_1, NormalizeDouble(Ask, _Digits), (arg_3 * Id_8), NormalizeDouble(Gd_0, _Digits), NormalizeDouble(Gd_3, _Digits), arg_7, arg_8, arg_9, Gi_C);
            Gi_12 = GetLastError();
            Li_4 = Gi_12;
            if (Gi_12 == 0) return Li_8;
            if (Gi_12 != 4) return Li_8;
            if (Gi_12 != 136) return Li_8;
            if (Gi_12 != 137) return Li_8;
            if (Gi_12 != 146) return Li_8;
            Sleep(4000);
            Li_0 = Li_0 + 1;
        } while (Li_0 < Li_EC);
        return Li_8;
    }
    else if (arg_0 == 1)
    {
        Li_0 = 0;
        if (Li_EC <= 0) return Li_8;
        do
        {
            Gi_12 = arg_A;
            Gi_B = arg_6;
            Gd_A = Bid;
            if (arg_6 == 0)
            {
                Gd_9 = 0;
            }
            else
            {
                Gd_16 = (Gi_B * _Point);
                Gd_9 = (Gd_A - Gd_16);
            }
            Gi_8 = arg_5;
            Gd_7 = Ask;
            if (arg_5 == 0)
            {
                Gd_6 = 0;
            }
            else
            {
                Gd_6 = ((Gi_8 * _Point) + Gd_7);
            }
            if (Ask - Bid > MaxSpread * _Point)
            {
               Li_8 = 0;
               Print("Spread is too big");
            }
            else
               Li_8 = OrderSend(_Symbol, 1, arg_1, NormalizeDouble(Bid, _Digits), (arg_3 * Id_8), NormalizeDouble(Gd_6, _Digits), NormalizeDouble(Gd_9, _Digits), arg_7, arg_8, arg_9, Gi_12);
            Gi_18 = GetLastError();
            Li_4 = Gi_18;
            if (Gi_18 == 0) return Li_8;
            if (Gi_18 != 4) return Li_8;
            if (Gi_18 != 137) return Li_8;
            if (Gi_18 != 146) return Li_8;
            if (Gi_18 != 136) return Li_8;
            Sleep(4500);
            Li_0 = Li_0 + 1;
        } while (Li_0 < Li_EC);
    }
    Li_C = Li_8;
   
    return Li_C;
}

void f0_33(double arg_0, double arg_1, double arg_2)
{
    string str_0;
    int Li_C;
    double Ld_0;
    double Ld_E8;
    int Li_E4;
    bool Lb_E3;
    bool Lb_E2;

    Li_C = 0;
    Ld_0 = 0;
    Ld_E8 = 0;
    Li_E4 = 0;
    Lb_E3 = false;
    Lb_E2 = false;
    Li_C = 0;
    Ld_0 = 0;
    Ld_E8 = 0;
    if ((arg_1 == 0)) return;
    Li_E4 = PositionsTotal() - 1;
    if (Li_E4 < 0) return;
    do
    {
        if (OrderSelect(Li_E4, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_1)
        {
            if (OrderType() == OP_BUY)
            {
                Gd_0 = (Bid - arg_2);
                Gd_0 = floor((Gd_0 / _Point));
                Li_C = Gd_0;
                if (Li_C >= arg_0)
                {
                    Ld_0 = OrderStopLoss();
                    Gd_0 = ((arg_1 * Id_8) * _Point);
                    Ld_E8 = (Bid - Gd_0);
                    if ((Ld_0 == 0) || (Ld_0 < Ld_E8))
                    {
                     
                        Lb_E3 = OrderModify(OrderTicket(), arg_2, Ld_E8, OrderTakeProfit(), 0, 9470064);
                    }
                }
            }
            else if (OrderType() == OP_SELL)
            {
                Gd_1 = (arg_2 - Ask);
                Gd_1 = floor((Gd_1 / _Point));
                Li_C = Gd_1;
                if (Li_C >= arg_0)
                {
                    Ld_0 = OrderStopLoss();
                    Ld_E8 = (((arg_1 * Id_8) * _Point) + Ask);
                    if ((Ld_0 == 0) || (Ld_0 > Ld_E8))
                    {
                     
                        Lb_E2 = OrderModify(OrderTicket(), arg_2, Ld_E8, OrderTakeProfit(), 0, 8388352);
                        str_0 = (string)Ld_E8;
                        str_0 = "STOPLOSS IS:" + str_0;
                        Print(str_0);
                    }
                }
            }
        }
        Li_E4 = Li_E4 - 1;
    } while (Li_E4 >= 0);
                                          
}

int f0_6(int arg_0, double arg_1, double arg_2, double arg_3, double arg_4, int arg_5, int arg_6, string arg_7, int arg_8, int arg_9, int arg_A)
{
   if (arg_0 == OP_BUY && !AllowBUY)
   {
      Print("BUY is not allowed");
      return -1;
   }
   
   if (arg_0 == OP_SELL && !AllowSELL)
   {
      Print("SELL is not allowed");
      return -1;
   }
   
    int Li_C;
    int Li_8;
    int Li_4;
    int Li_0;
    int Li_EC;

    Li_C = 0;
    Li_8 = 0;
    Li_4 = 0;
    Li_0 = 0;
    Li_EC = 0;
    Gd_0 = 0;
    Gd_1 = 0;
    Gi_2 = 0;
    Gd_3 = 0;
    Gd_4 = 0;
    Gi_5 = 0;
    Gd_6 = 0;
    Gd_7 = 0;
    Gi_8 = 0;
    Gd_9 = 0;
    Gd_A = 0;
    Gi_B = 0;

    Li_8 = 0;
    Li_4 = 0;
    Li_0 = 0;
    Li_EC = 100;
    if (arg_0 == 0)
    {
        Li_0 = 0;
        if (Li_EC <= 0) return Li_8;
        do
        {
            Gi_C = arg_A;
            Gi_5 = arg_6;
            Gd_4 = Ask;
            if (arg_6 == 0)
            {
                Gd_3 = 0;
            }
            else
            {
                Gd_3 = ((Gi_5 * _Point) + Gd_4);
            }
            Gi_2 = arg_5;
            Gd_1 = Bid;
            if (arg_5 == 0)
            {
                Gd_0 = 0;
            }
            else
            {
                Gd_11 = (Gi_2 * _Point);
                Gd_0 = (Gd_1 - Gd_11);
            }
            if (Ask - Bid > MaxSpread * _Point)
            {
               Li_8 = 0;
               Print("Spread is too big");
            }
            else
               Li_8 = OrderSend(_Symbol, 0, arg_1, NormalizeDouble(Ask, _Digits), (arg_3 * Id_8), NormalizeDouble(Gd_0, _Digits), NormalizeDouble(Gd_3, _Digits), arg_7, arg_8, arg_9, Gi_C);
            Gi_12 = GetLastError();
            Li_4 = Gi_12;
            if (Gi_12 == 0) return Li_8;
            if (Gi_12 != 4) return Li_8;
            if (Gi_12 != 137) return Li_8;
            if (Gi_12 != 146) return Li_8;
            if (Gi_12 != 136) return Li_8;
            Sleep(5000);
            Li_0 = Li_0 + 1;
        } while (Li_0 < Li_EC);
        return Li_8;
    }
    else if (arg_0 == 1)
    {
        Li_0 = 0;
        if (Li_EC <= 0) return Li_8;
        do
        {
            Gi_12 = arg_A;
            Gi_B = arg_6;
            Gd_A = Bid;
            if (arg_6 == 0)
            {
                Gd_9 = 0;
            }
            else
            {
                Gd_16 = (Gi_B * _Point);
                Gd_9 = (Gd_A - Gd_16);
            }
            Gi_8 = arg_5;
            Gd_7 = Ask;
            if (arg_5 == 0)
            {
                Gd_6 = 0;
            }
            else
            {
                Gd_6 = ((Gi_8 * _Point) + Gd_7);
            }
            if (Ask - Bid > MaxSpread * _Point)
            {
               Li_8 = 0;
               Print("Spread is too big");
            }
            else
               Li_8 = OrderSend(_Symbol, 1, arg_1, NormalizeDouble(Bid, _Digits), (arg_3 * Id_8), NormalizeDouble(Gd_6, _Digits), NormalizeDouble(Gd_9, _Digits), arg_7, arg_8, arg_9, Gi_12);
            Gi_18 = GetLastError();
            Li_4 = Gi_18;
            if (Gi_18 == 0) return Li_8;
            if (Gi_18 != 4) return Li_8;
            if (Gi_18 != 136) return Li_8;
            if (Gi_18 != 137) return Li_8;
            if (Gi_18 != 146) return Li_8;
            Sleep(5500);
            Li_0 = Li_0 + 1;
        } while (Li_0 < Li_EC);
    }
    Li_C = Li_8;
   
    return Li_C;
}

void f0_10(double arg_0, double arg_1, double arg_2)
{
    int Li_C;
    double Ld_0;
    double Ld_E8;
    int Li_E4;
    bool Lb_E3;
    bool Lb_E2;

    Li_C = 0;
    Ld_0 = 0;
    Ld_E8 = 0;
    Li_E4 = 0;
    Lb_E3 = false;
    Lb_E2 = false;
    Li_C = 0;
    Ld_0 = 0;
    Ld_E8 = 0;
    if ((arg_1 == 0)) return;
    Li_E4 = PositionsTotal() - 1;
    if (Li_E4 < 0) return;
    do
    {
        if (OrderSelect(Li_E4, 0, 0) && OrderSymbol() == _Symbol && OrderMagicNumber() == MagicNumber_2)
        {
            if (OrderType() == OP_BUY)
            {
                Gd_0 = (Bid - arg_2);
                Gd_0 = floor((Gd_0 / _Point));
                Li_C = Gd_0;
                if (Li_C >= arg_0)
                {
                    Ld_0 = OrderStopLoss();
                    Gd_0 = ((arg_1 * Id_8) * _Point);
                    Ld_E8 = (Bid - Gd_0);
                    if ((Ld_0 == 0) || (Ld_0 < Ld_E8))
                    {
                     
                        Lb_E3 = OrderModify(OrderTicket(), arg_2, Ld_E8, OrderTakeProfit(), 0, 9470064);
                    }
                }
            }
            else if (OrderType() == OP_SELL)
            {
                Gd_1 = (arg_2 - Ask);
                Gd_1 = floor((Gd_1 / _Point));
                Li_C = Gd_1;
                if (Li_C >= arg_0)
                {
                    Ld_0 = OrderStopLoss();
                    Ld_E8 = (((arg_1 * Id_8) * _Point) + Ask);
                    if ((Ld_0 == 0) || (Ld_0 > Ld_E8))
                    {
                     
                        Lb_E2 = OrderModify(OrderTicket(), arg_2, Ld_E8, OrderTakeProfit(), 0, 8388352);
                    }
                }
            }
        }
        Li_E4 = Li_E4 - 1;
    } while (Li_E4 >= 0);
                                          
}

bool RectLabelCreate(const long             chart_ID=0,               // chart's ID
                     const string           name="RectLabel",         // label name
                     const int              sub_window=0,             // subwindow index
                     const int              x=0,                      // X coordinate
                     const int              y=0,                      // Y coordinate
                     const int              width=50,                 // width
                     const int              height=18,                // height
                     const color            back_clr=C'236,233,216',  // background color
                     const ENUM_BORDER_TYPE border=BORDER_SUNKEN,     // border type
                     const ENUM_BASE_CORNER corner=CORNER_LEFT_UPPER, // chart corner for anchoring
                     const color            clr=clrRed,               // flat border color (Flat)
                     const ENUM_LINE_STYLE  style=STYLE_SOLID,        // flat border style
                     const int              line_width=1,             // flat border width
                     const bool             back=false,               // in the background
                     const bool             selection=false,          // highlight to move
                     const bool             hidden=true,              // hidden in the object list
                     const long             z_order=0)                // priority for mouse click
  {
//--- reset the error value
   ResetLastError();
//--- create a rectangle label
   if(!ObjectCreate(chart_ID,name,OBJ_RECTANGLE_LABEL,sub_window,0,0))
     {
      Print(__FUNCTION__,
            ": failed to create a rectangle label! Error code = ",GetLastError());
      return(false);
     }
//--- set label coordinates
   ObjectSetInteger(chart_ID,name,OBJPROP_XDISTANCE,x);
   ObjectSetInteger(chart_ID,name,OBJPROP_YDISTANCE,y);
//--- set label size
   ObjectSetInteger(chart_ID,name,OBJPROP_XSIZE,width);
   ObjectSetInteger(chart_ID,name,OBJPROP_YSIZE,height);
//--- set background color
   ObjectSetInteger(chart_ID,name,OBJPROP_BGCOLOR,back_clr);
//--- set border type
   ObjectSetInteger(chart_ID,name,OBJPROP_BORDER_TYPE,border);
//--- set the chart's corner, relative to which point coordinates are defined
   ObjectSetInteger(chart_ID,name,OBJPROP_CORNER,corner);
//--- set flat border color (in Flat mode)
   ObjectSetInteger(chart_ID,name,OBJPROP_COLOR,clr);
//--- set flat border line style
   ObjectSetInteger(chart_ID,name,OBJPROP_STYLE,style);
//--- set flat border width
   ObjectSetInteger(chart_ID,name,OBJPROP_WIDTH,line_width);
//--- display in the foreground (false) or background (true)
   ObjectSetInteger(chart_ID,name,OBJPROP_BACK,back);
//--- enable (true) or disable (false) the mode of moving the label by mouse
   ObjectSetInteger(chart_ID,name,OBJPROP_SELECTABLE,selection);
   ObjectSetInteger(chart_ID,name,OBJPROP_SELECTED,selection);
//--- hide (true) or display (false) graphical object name in the object list
   ObjectSetInteger(chart_ID,name,OBJPROP_HIDDEN,hidden);
//--- set the priority for receiving the event of a mouse click in the chart
   ObjectSetInteger(chart_ID,name,OBJPROP_ZORDER,z_order);
//--- successful execution
   return(true);
  }

double MarketInfo(string symbol, int type)
{
   switch(type)
  {
   case MODE_LOW:
      return(SymbolInfoDouble(symbol,SYMBOL_LASTLOW));
   case MODE_HIGH:
      return(SymbolInfoDouble(symbol,SYMBOL_LASTHIGH));
   case MODE_TIME:
      return(SymbolInfoInteger(symbol,SYMBOL_TIME));
   case MODE_BID:
      return(SymbolInfoDouble(symbol, SYMBOL_BID));
   case MODE_ASK:
      return(SymbolInfoDouble(symbol, SYMBOL_ASK));
   case MODE_POINT:
      return(SymbolInfoDouble(symbol,SYMBOL_POINT));
   case MODE_DIGITS:
      return(SymbolInfoInteger(symbol,SYMBOL_DIGITS));
   case MODE_SPREAD:
      return(SymbolInfoInteger(symbol,SYMBOL_SPREAD));
   case MODE_STOPLEVEL:
      return(SymbolInfoInteger(symbol,SYMBOL_TRADE_STOPS_LEVEL));
   case MODE_LOTSIZE:
      return(SymbolInfoDouble(symbol,SYMBOL_TRADE_CONTRACT_SIZE));
   case MODE_TICKVALUE:
      return(SymbolInfoDouble(symbol,SYMBOL_TRADE_TICK_VALUE));
   case MODE_TICKSIZE:
      return(SymbolInfoDouble(symbol,SYMBOL_TRADE_TICK_SIZE));
   case MODE_SWAPLONG:
      return(SymbolInfoDouble(symbol,SYMBOL_SWAP_LONG));
   case MODE_SWAPSHORT:
      return(SymbolInfoDouble(symbol,SYMBOL_SWAP_SHORT));
   case MODE_STARTING:
      return(0);
   case MODE_EXPIRATION:
      return(0);
   case MODE_TRADEALLOWED:
      return(0);
   case MODE_MINLOT:
      return(SymbolInfoDouble(symbol,SYMBOL_VOLUME_MIN));
   case MODE_LOTSTEP:
      return(SymbolInfoDouble(symbol,SYMBOL_VOLUME_STEP));
   case MODE_MAXLOT:
      return(SymbolInfoDouble(symbol,SYMBOL_VOLUME_MAX));
   case MODE_SWAPTYPE:
      return(SymbolInfoInteger(symbol,SYMBOL_SWAP_MODE));
   case MODE_PROFITCALCMODE:
      return(SymbolInfoInteger(symbol,SYMBOL_TRADE_CALC_MODE));
   case MODE_MARGINCALCMODE:
      return(0);
   case MODE_MARGININIT:
      return(0);
   case MODE_MARGINMAINTENANCE:
      return(0);
   case MODE_MARGINHEDGED:
      return(0);
   case MODE_MARGINREQUIRED:
      return(0);
   case MODE_FREEZELEVEL:
      return(SymbolInfoInteger(symbol,SYMBOL_TRADE_FREEZE_LEVEL));

   default: return(0);
  }
   return(0);
}

bool OrderSelect(ulong value, int selectionMode, int liveOrHistory)
{
   if (liveOrHistory != 0)
   {
      return false;
   }

   if (selectionMode == 1)
   {
      return PositionSelectByTicket(value);
   }
   else if (selectionMode == 0)
   {
      ulong ticket = PositionGetTicket(value);
      return PositionSelectByTicket(ticket);
   }
   
   return false;
}

int OrderMagicNumber()
{
   return (int)PositionGetInteger(POSITION_MAGIC);
}

string OrderSymbol()
{
   return PositionGetString(POSITION_SYMBOL);
}

int OrderType()
{
   return (int)PositionGetInteger(POSITION_TYPE);
}

double OrderLots()
{
   return PositionGetDouble(POSITION_VOLUME);
}

double OrderProfit()
{
   return PositionGetDouble(POSITION_PROFIT);
}

double OrderOpenPrice()
{
   return PositionGetDouble(POSITION_PRICE_OPEN);
}

double OrderStopLoss()
{
   return PositionGetDouble(POSITION_SL);
}

double OrderTakeProfit()
{
   return PositionGetDouble(POSITION_TP);
}

datetime OrderOpenTime()
{
   return (datetime)PositionGetInteger(POSITION_TIME);
}

ulong OrderTicket()
{
   return PositionGetInteger(POSITION_TICKET);
}

double OrderSwap()
{
   return PositionGetDouble(POSITION_SWAP);
}

string WindowExpertName()
{
   return MQLInfoString(MQL_PROGRAM_NAME);
}

bool ObjectSetText(string name, string text, int font_size, string font="", color text_color=CLR_NONE)
{
   int tmpObjType=(int)ObjectGetInteger(0,name,OBJPROP_TYPE);
   if(tmpObjType!=OBJ_LABEL && tmpObjType!=OBJ_TEXT) return(false);
   if(StringLen(text)>0 && font_size>0)
  {
   if(ObjectSetString(0,name,OBJPROP_TEXT,text)==true
      && ObjectSetInteger(0,name,OBJPROP_FONTSIZE,font_size)==true)
     {
      if((StringLen(font)>0)
         && ObjectSetString(0,name,OBJPROP_FONT,font)==false)
         return(false);
      if(text_color != clrNONE
         && ObjectSetInteger(0,name,OBJPROP_COLOR,text_color)==false)
         return(false);
      return(true);
     }
   return(false);
  }
   return(false);
}

bool ObjectSet(string name, int index, double value)
{
   switch(index)
  {
   case OBJPROP_TIME1:
      ObjectSetInteger(0,name,OBJPROP_TIME,(int)value);return(true);
   case OBJPROP_PRICE1:
      ObjectSetDouble(0,name,OBJPROP_PRICE,value);return(true);
   case OBJPROP_TIME2:
      ObjectSetInteger(0,name,OBJPROP_TIME,1,(int)value);return(true);
   case OBJPROP_PRICE2:
      ObjectSetDouble(0,name,OBJPROP_PRICE,1,value);return(true);
   case OBJPROP_TIME3:
      ObjectSetInteger(0,name,OBJPROP_TIME,2,(int)value);return(true);
   case OBJPROP_PRICE3:
      ObjectSetDouble(0,name,OBJPROP_PRICE,2,value);return(true);
   case OBJPROP_COLOR:
      ObjectSetInteger(0,name,OBJPROP_COLOR,(int)value);return(true);
   case OBJPROP_STYLE:
      ObjectSetInteger(0,name,OBJPROP_STYLE,(int)value);return(true);
   case OBJPROP_WIDTH:
      ObjectSetInteger(0,name,OBJPROP_WIDTH,(int)value);return(true);
   case OBJPROP_BACK:
      ObjectSetInteger(0,name,OBJPROP_BACK,(int)value);return(true);
   case OBJPROP_RAY:
      ObjectSetInteger(0,name,OBJPROP_RAY_RIGHT,(int)value);return(true);
   case OBJPROP_ELLIPSE:
      ObjectSetInteger(0,name,OBJPROP_ELLIPSE,(int)value);return(true);
   case OBJPROP_SCALE:
      ObjectSetDouble(0,name,OBJPROP_SCALE,value);return(true);
   case OBJPROP_ANGLE:
      ObjectSetDouble(0,name,OBJPROP_ANGLE,value);return(true);
   case OBJPROP_ARROWCODE:
      ObjectSetInteger(0,name,OBJPROP_ARROWCODE,(int)value);return(true);
   case OBJPROP_TIMEFRAMES:
      ObjectSetInteger(0,name,OBJPROP_TIMEFRAMES,(int)value);return(true);
   case OBJPROP_DEVIATION:
      ObjectSetDouble(0,name,OBJPROP_DEVIATION,value);return(true);
   case OBJPROP_FONTSIZE:
      ObjectSetInteger(0,name,OBJPROP_FONTSIZE,(int)value);return(true);
   case OBJPROP_CORNER:
      ObjectSetInteger(0,name,OBJPROP_CORNER,(int)value);return(true);
   case OBJPROP_ANCHOR:
      ObjectSetInteger(0,name,OBJPROP_ANCHOR,(int)value);return(true);
   case OBJPROP_XDISTANCE:
      ObjectSetInteger(0,name,OBJPROP_XDISTANCE,(int)value);return(true);
   case OBJPROP_YDISTANCE:
      ObjectSetInteger(0,name,OBJPROP_YDISTANCE,(int)value);return(true);
   case OBJPROP_LEVELS:
      ObjectSetInteger(0,name,OBJPROP_LEVELS,(int)value);return(true);
   case OBJPROP_LEVELCOLOR:
      ObjectSetInteger(0,name,OBJPROP_LEVELCOLOR,(int)value);return(true);
   case OBJPROP_LEVELSTYLE:
      ObjectSetInteger(0,name,OBJPROP_LEVELSTYLE,(int)value);return(true);
   case OBJPROP_LEVELWIDTH:
      ObjectSetInteger(0,name,OBJPROP_LEVELWIDTH,(int)value);return(true);

   default: return(false);
  }
   return(false);
}


double AccountEquity()
{
   return AccountInfoDouble(ACCOUNT_EQUITY);
}

double AccountBalance()
{
   return AccountInfoDouble(ACCOUNT_BALANCE);
}

long AccountNumber()
{
   return AccountInfoInteger(ACCOUNT_LOGIN);
}

ulong OrderSend(string symbol, int orderType, double volume, double price, int slippage, double sl, double tp, string orderComment, int magicNumber, int expiration, color clr)
{
   // ★★★ V1.3: שמירת Intent מינימלית - ללא state queries! ★★★
   if(V1_LogOnlyMode && (orderType == 0 || orderType == 1))
   {
      V1_StoreIntentOnly(symbol, orderType, volume, magicNumber, orderComment);
   }
   
   trade.SetExpertMagicNumber(magicNumber);
   trade.SetDeviationInPoints(slippage);
   
   if (orderType == 0)
   {
      trade.Buy(volume, symbol, price, sl, tp, orderComment);
   }
   else if (orderType == 1)
   {
      trade.Sell(volume, symbol, price, sl, tp, orderComment);
   }
   else if (orderType == 2)
   {
      trade.BuyLimit(volume, price, symbol, sl, tp, 0, expiration, orderComment);
   }
   else if (orderType == 3)
   {
      trade.SellLimit(volume, price, symbol, sl, tp, 0, expiration, orderComment);
   }
   else if (orderType == 4)
   {
      trade.BuyStop(volume, price, symbol, sl, tp, 0, expiration, orderComment);
   }
   else if (orderType == 5)
   {
      trade.SellStop(volume, price, symbol, sl, tp, 0, expiration, orderComment);
   }
   
   return 0;
}

bool OrderModify(ulong ticket, double price, double sl, double tp, int expiration, color clr)
{
   return trade.PositionModify(ticket, sl, tp);
}

bool OrderClose(ulong ticket, double volume, double price, int slippage, color clr)
{
   return trade.PositionClose(ticket, slippage);
}

double GetPipStarter(int ordersCount)
{
   if (ordersCount >= MaxTrades4) return PipStarter5;
   if (ordersCount >= MaxTrades3) return PipStarter4;
   if (ordersCount >= MaxTrades2) return PipStarter3;
   if (ordersCount >= MaxTrades1) return PipStarter2;
   return PipStarter1;
}

double GetBooster(int ordersCount)
{
   if (ordersCount >= MaxTrades4) return Booster5;
   if (ordersCount >= MaxTrades3) return Booster4;
   if (ordersCount >= MaxTrades2) return Booster3;
   if (ordersCount >= MaxTrades1) return Booster2;
   return Booster1;
}

bool IsTradingHours()
{
   datetime currentTime = TimeCurrent();
   
   datetime startTime = StringToTime(Start_Trading);
   datetime endTime = StringToTime(Stop_Trading);
   
   return currentTime >= startTime && currentTime < endTime;
}