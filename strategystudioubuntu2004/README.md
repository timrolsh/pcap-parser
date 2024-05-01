# Strategy Studio with OneTick Connector

This folder sets up a Strategy Studio instance in a vagrant VM with OneTick connecter installed

## Install Instructions

1. Clone this folder
2. Download the Strategy Studio setup files into this folder, namely
```
strategy_studio_ubuntu20_gcc940_server_backtesting_upgrade.3.4.0.0.tar.gz
strategy_studio_ubuntu20_gcc940_sdk.3.4.0.0.tar.gz
license.txt
```
3. Download the OneTick linux client file to this folder, namely
```
one_market_data_client_64_gcc4.8_Linux_x86_64.tar.gz
```
4. Run `vagrant up`
5. Run `vagrant ssh` to get into the VM

## Configuring installation

### Connection to OneTick DB

Enter the IP address and the port number of the OneTick Server in `./OMD/client_data/config/one_tick_config.txt`. By default we use `localhost` for the IP address and `40001` for the port.

To test connection to the DB, edit the `OMD/queries/test.py` to include the correct date and symbol. Run `python3 OMD/queries/test.py`

### SS and OneTick connector

Edit the OneTick part of `backup_files/backtester_config.txt` for your OneTick installation. Leave it unchanged to use the default install.

To test if SS and OneTick are talking to each other, first edit the sybmols in `provision_scripts/build_strategy.sh` and the dates in `provision_scripts/run_backtest.sh` to reflect the data stored in the OneTick server

Run the following commands in the VM
```
/vagrant/strategystudioubuntu2004/provision_scripts/build_strategy.sh
/vagrant/strategystudioubuntu2004/provision_scripts/run_backtest.sh
```

If it connected to the DB you will see the ticks printed in the terminal.