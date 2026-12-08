# SimpleMaRsiStrategy — 均线 + RSI 入门示例策略（仅供学习）
#
# 逻辑（5 分钟 K 线）：
#   买入：10 周期均线上穿 30 周期均线，且 RSI < 70（不在超买区追高）
#   卖出：10 周期均线下穿 30 周期均线，或 RSI > 78（超买离场）
#   止损：-10%，单笔目标：见策略 minimal_roi
#
# 这是教学示例，不是赚钱保证。回测好看不代表未来能赚钱，
# 震荡行情里均线策略经常来回止损。请先回测、再模拟盘，绝不上实盘。

from freqtrade.strategy import IStrategy
import talib.abstract as ta
from pandas import DataFrame


class SimpleMaRsiStrategy(IStrategy):
    INTERFACE_VERSION = 3

    timeframe = '5m'
    can_short = False

    # 至少 30 根 K 线才能算出均线和 RSI
    startup_candle_count: int = 30

    # 止损 -10%；达到 5% 收益后，持仓 60 分钟以上可按 0% 止盈离场
    minimal_roi = {
        "0": 0.05,
        "60": 0.0,
    }
    stoploss = -0.10
    trailing_stop = False

    process_only_new_candles = True
    use_exit_signal = True
    exit_profit_only = False
    ignore_roi_if_entry_signal = False

    def populate_indicators(self, dataframe: DataFrame, metadata: dict) -> DataFrame:
        dataframe['sma_fast'] = ta.SMA(dataframe, timeperiod=10)
        dataframe['sma_slow'] = ta.SMA(dataframe, timeperiod=30)
        dataframe['rsi'] = ta.RSI(dataframe, timeperiod=14)
        return dataframe

    def populate_entry_trend(self, dataframe: DataFrame, metadata: dict) -> DataFrame:
        dataframe.loc[
            (
                (dataframe['sma_fast'] > dataframe['sma_slow'])
                & (dataframe['rsi'] < 70)
                & (dataframe['volume'] > 0)
            ),
            'enter_long'] = 1
        return dataframe

    def populate_exit_trend(self, dataframe: DataFrame, metadata: dict) -> DataFrame:
        dataframe.loc[
            (
                (dataframe['sma_fast'] < dataframe['sma_slow'])
                | (dataframe['rsi'] > 78)
            ),
            'exit_long'] = 1
        return dataframe
