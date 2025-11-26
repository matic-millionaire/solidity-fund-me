-include .env

build:; forge build

deploy-sepolia:
	forge script script/DeployFundMe.s.sol:DeployFundMe --broadcast --rpc-url $(SEPOLIA_RPC) --private-key $(SEPOLIA_PK)

deploy-localhost:
	forge script script/DeployFundMe.s.sol:DeployFundMe --broadcast --rpc-url $(RPC_URL) --private-key $(PRIVATE_KEY)