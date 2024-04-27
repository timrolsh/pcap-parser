#!/bin/bash
cd /home/vagrant/ss/sdk/RCM/StrategyStudio/examples/strategies/
#git clone git@gitlab.engr.illinois.edu:shared_code/example_trading_strategies/dia_index_arb_strategy.git
git clone https://oauth2:glpat-SoENCtAH9Kv7y86xNDCa@gitlab.engr.illinois.edu/shared_code/example_trading_strategies/dia_index_arb_strategy.git
cd dia_index_arb_strategy
mkdir -p /home/vagrant/ss/bt/strategies_dlls
make copy_strategy
cd /home/vagrant/ss/bt/ ; ./StrategyServerBacktesting &
sleep 1
cd /home/vagrant/ss/bt/utilities
./StrategyCommandLine cmd create_instance TestOneDiaIndexArbStrategy DiaIndexArbStrategy UIUC SIM-1001-101 dlariviere 1000000 -symbols "DIA|UNH|GS|HD|MSFT|CRM|MCD|HON|BA|V|AMGN|CAT|MMM|NKE|AXP|DIS|JPM|JNJ|TRV|AAPL|WMT|PG|IBM|CVX|MRK|DOW|CSCO|KO|VZ|INTC|WBA|KD"
./StrategyCommandLine cmd strategy_instance_list
./StrategyCommandLine cmd quit


