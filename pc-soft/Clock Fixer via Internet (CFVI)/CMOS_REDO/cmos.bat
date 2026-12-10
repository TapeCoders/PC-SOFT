@echo off
:: Wait for the internet to connect (crucial for dead CMOS)
timeout /t 10
:: Force the service to be ready
sc triggerinfo w32time start/networkon stop/networkoff
net stop w32time
w32tm /unregister
w32tm /register
net start w32time
:: Force the internet sync
w32tm /resync /force
exit