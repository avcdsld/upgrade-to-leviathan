# The hundred organs

Index, contract, function, and source of each organ, in the order of
[`script/Clauses.sol`](../script/Clauses.sol).

**Source** is the system named in the contract's own comment; it is blank where the
code names none. A linked source has a function with the same signature, and the link
leads to it. An unlinked source names the system only.

| # | Organ | Function | Source |
| ---: | --- | --- | --- |
| 0 | [`Kyc`](../src/monstrum/Kyc.sol) | `isVerified(address)` | [ERC-3643](https://github.com/TokenySolutions/T-REX) |
| 1 | [`Attestation`](../src/monstrum/Attestation.sol) | `attest((bytes32,(address,uint64,bool,bytes32,bytes,uint256)))` | [EAS](https://etherscan.io/address/0xA1207F3BBa224E2c9c3c6D5aF63D0eb1582Ce587) |
| 2 | [`Tier`](../src/monstrum/Tier.sol) | `requireVerifiedLevel(uint8)` |  |
| 3 | [`Binding`](../src/monstrum/Binding.sol) | `bindWallet(address,bytes32)` |  |
| 4 | [`Revocation`](../src/monstrum/Revocation.sol) | `revokeVerification(address)` |  |
| 5 | [`KycSignature`](../src/monstrum/KycSignature.sol) | `submitKycSignature(bytes32,uint8,bytes32,bytes32)` |  |
| 6 | [`GovId`](../src/monstrum/GovId.sol) | `requireGovId()` |  |
| 7 | [`ProofOfAddress`](../src/monstrum/ProofOfAddress.sol) | `requireProofOfAddress()` |  |
| 8 | [`Expiry`](../src/monstrum/Expiry.sol) | `requireUnexpired()` |  |
| 9 | [`NameLinking`](../src/monstrum/NameLinking.sol) | `linkAllWallets(bytes32)` |  |
| 10 | [`LegalName`](../src/monstrum/LegalName.sol) | `requireLegalName()` | ENS |
| 11 | [`Residence`](../src/monstrum/Residence.sol) | `requireResidence()` | Quadrata |
| 12 | [`Passport`](../src/monstrum/Passport.sol) | `requirePassportNumber()` |  |
| 13 | [`DateOfBirth`](../src/monstrum/DateOfBirth.sol) | `requireDateOfBirth()` | Quadrata |
| 14 | [`Nationality`](../src/monstrum/Nationality.sol) | `getAttributes(address,bytes32)` | [Quadrata](https://etherscan.io/address/0xFEB98861425C6d2819c0d0Ee70E45AbcF71b43Da) |
| 15 | [`CounterpartyClaims`](../src/monstrum/CounterpartyClaims.sol) | `requireCounterpartyClaims(address)` | ERC-3643 |
| 16 | [`SourceOfFunds`](../src/monstrum/SourceOfFunds.sol) | `requireSourceOfFunds(bytes32)` |  |
| 17 | [`ClaimTopic`](../src/monstrum/ClaimTopic.sol) | `addClaimTopic(uint256)` | [ERC-3643](https://github.com/TokenySolutions/T-REX) |
| 18 | [`Sanctions`](../src/monstrum/Sanctions.sol) | `isSanctioned(address)` | [Chainalysis](https://etherscan.io/address/0x40C57923924B5c5c5455c48D93317139ADDaC8fb) |
| 19 | [`CounterpartyScreening`](../src/monstrum/CounterpartyScreening.sol) | `screenCounterparty(address)` |  |
| 20 | [`SanctionedCountry`](../src/monstrum/SanctionedCountry.sol) | `blockSanctionedCountry(bytes2)` | OFAC |
| 21 | [`MixerTaint`](../src/monstrum/MixerTaint.sol) | `flagMixerTaint(address)` | Tornado Cash |
| 22 | [`CleanScore`](../src/monstrum/CleanScore.sol) | `requireCleanScore(int256)` |  |
| 23 | [`SanctionFreeze`](../src/monstrum/SanctionFreeze.sol) | `freezeOnSanctionUpdate(address)` |  |
| 24 | [`Quarantine`](../src/monstrum/Quarantine.sol) | `quarantineInflow(address,uint256)` |  |
| 25 | [`FiuReport`](../src/monstrum/FiuReport.sol) | `reportToFIU(address,uint256)` |  |
| 26 | [`Blacklist`](../src/monstrum/Blacklist.sol) | `addBlackList(address)` | [Tether](https://etherscan.io/address/0xdAC17F958D2ee523a2206206994597C13D831ec7) |
| 27 | [`BlacklistCheck`](../src/monstrum/BlacklistCheck.sol) | `requireNotBlacklisted()` |  |
| 28 | [`BlackFunds`](../src/monstrum/BlackFunds.sol) | `destroyBlackFunds(address)` | [Tether](https://etherscan.io/address/0xdAC17F958D2ee523a2206206994597C13D831ec7) |
| 29 | [`Freeze`](../src/monstrum/Freeze.sol) | `freeze(address)` | [Paxos](https://etherscan.io/address/0x8E870D67F660D95d5be530380D0eC0bd388289E1) |
| 30 | [`Seizure`](../src/monstrum/Seizure.sol) | `forcedTransfer(address,address,uint256)` | [ERC-3643](https://github.com/TokenySolutions/T-REX) |
| 31 | [`Clawback`](../src/monstrum/Clawback.sol) | `clawback(address,uint256)` | Circle |
| 32 | [`Wipe`](../src/monstrum/Wipe.sol) | `wipeFrozenAddress(address)` | [Paxos](https://etherscan.io/address/0x8E870D67F660D95d5be530380D0eC0bd388289E1) |
| 33 | [`HeuristicBlacklist`](../src/monstrum/HeuristicBlacklist.sol) | `blacklistByHeuristic(address,bytes32)` | TRM Labs |
| 34 | [`Allowlist`](../src/monstrum/Allowlist.sol) | `requireAllowlisted(bytes32,bytes32[])` |  |
| 35 | [`AllowlistGrant`](../src/monstrum/AllowlistGrant.sol) | `allowlist(address)` | Circle |
| 36 | [`BothAllowed`](../src/monstrum/BothAllowed.sol) | `requireBothAllowed(address)` |  |
| 37 | [`PermissionedPool`](../src/monstrum/PermissionedPool.sol) | `requirePermissionedPool(bytes32)` | Aave Arc |
| 38 | [`Invitation`](../src/monstrum/Invitation.sol) | `requireInvitedBy(address)` |  |
| 39 | [`ParticipantCap`](../src/monstrum/ParticipantCap.sol) | `capParticipants(uint256,uint256)` |  |
| 40 | [`Accreditation`](../src/monstrum/Accreditation.sol) | `requireAccredited()` | Reg D |
| 41 | [`ApprovedRelay`](../src/monstrum/ApprovedRelay.sol) | `requireApprovedRelay()` | ERC-2771 |
| 42 | [`OperatorCensor`](../src/monstrum/OperatorCensor.sol) | `updateOperators(address,address[],bool)` | [OpenSea](https://etherscan.io/address/0x000000000000AAeB6D7670E522A718067333cd4E) |
| 43 | [`MetadataRewrite`](../src/monstrum/MetadataRewrite.sol) | `rewriteMetadata(string)` |  |
| 44 | [`OfacDrop`](../src/monstrum/OfacDrop.sol) | `dropIfOfac()` | OFAC SDN |
| 45 | [`InclusionList`](../src/monstrum/InclusionList.sol) | `requireInclusionList()` |  |
| 46 | [`CanTransfer`](../src/monstrum/CanTransfer.sol) | `canTransfer(address,address,uint256)` | [ERC-3643](https://github.com/TokenySolutions/T-REX) |
| 47 | [`RestrictedTransfer`](../src/monstrum/RestrictedTransfer.sol) | `detectTransferRestriction(address,address,uint256)`<br>`messageForTransferRestriction(uint8)` | [ERC-1404](https://github.com/simple-restricted-token/simple-restricted-token) |
| 48 | [`TotalLog`](../src/monstrum/TotalLog.sol) | `logEverything(bytes)` |  |
| 49 | [`Reporting`](../src/monstrum/Reporting.sol) | `emitReport(address,uint256)` |  |
| 50 | [`WalletTag`](../src/monstrum/WalletTag.sol) | `tagWallet(address,bytes32)` |  |
| 51 | [`HistoryRecall`](../src/monstrum/HistoryRecall.sol) | `getPastVotes(address,uint256)` | [OpenZeppelin](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/governance/utils/Votes.sol) |
| 52 | [`OffchainId`](../src/monstrum/OffchainId.sol) | `linkOffchainId(bytes32)` |  |
| 53 | [`BehaviorScore`](../src/monstrum/BehaviorScore.sol) | `scoreBehavior(address,int256)` |  |
| 54 | [`Watchlist`](../src/monstrum/Watchlist.sol) | `watchlist(address)` |  |
| 55 | [`Humanity`](../src/monstrum/Humanity.sol) | `requireHuman(uint256,uint256,uint256[8])` | Worldcoin |
| 56 | [`UniqueHuman`](../src/monstrum/UniqueHuman.sol) | `requireUniqueHuman(uint256)` | Worldcoin |
| 57 | [`OrbVerified`](../src/monstrum/OrbVerified.sol) | `requireOrbVerified()` | Worldcoin |
| 58 | [`Denylist`](../src/monstrum/Denylist.sol) | `blacklist(address)` | [Circle](https://etherscan.io/address/0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48) |
| 59 | [`ReVerify`](../src/monstrum/ReVerify.sol) | `requireReVerify(uint64)` |  |
| 60 | [`ActionCap`](../src/monstrum/ActionCap.sol) | `capActionsPerHuman(uint256,uint256)` | Worldcoin |
| 61 | [`Consent`](../src/monstrum/Consent.sol) | `requireConsent(bytes32)` |  |
| 62 | [`Acceptance`](../src/monstrum/Acceptance.sol) | `accept(bytes32)` |  |
| 63 | [`NonUSPerson`](../src/monstrum/NonUSPerson.sol) | `requireNotUSPerson()` |  |
| 64 | [`Disclaimer`](../src/monstrum/Disclaimer.sol) | `requireDisclaimer()` |  |
| 65 | [`TermsUpdate`](../src/monstrum/TermsUpdate.sol) | `updateTerms(bytes32)` |  |
| 66 | [`ValidTerms`](../src/monstrum/ValidTerms.sol) | `setValidTerms(uint256[])` |  |
| 67 | [`Jurisdiction`](../src/monstrum/Jurisdiction.sol) | `requireAllowedJurisdiction()` |  |
| 68 | [`NationalityBlock`](../src/monstrum/NationalityBlock.sol) | `blockByNationality(bytes3)` |  |
| 69 | [`ResidencePermit`](../src/monstrum/ResidencePermit.sol) | `requireResidencePermit()` |  |
| 70 | [`RemoveBlackList`](../src/monstrum/RemoveBlackList.sol) | `removeBlackList(address)` | [Tether](https://etherscan.io/address/0xdAC17F958D2ee523a2206206994597C13D831ec7) |
| 71 | [`Vote`](../src/monstrum/Vote.sol) | `castVote(uint256,uint8)` | [OpenZeppelin](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/governance/Governor.sol) |
| 72 | [`Redeem`](../src/monstrum/Redeem.sol) | `redeem(uint256)` | [Tether](https://etherscan.io/address/0xdAC17F958D2ee523a2206206994597C13D831ec7) |
| 73 | [`Levy`](../src/monstrum/Levy.sol) | `levy(uint256)` |  |
| 74 | [`Withholding`](../src/monstrum/Withholding.sol) | `withholdTax(uint256,uint256)` |  |
| 75 | [`TaxRate`](../src/monstrum/TaxRate.sol) | `setTaxRate(uint256)` |  |
| 76 | [`ProtocolShare`](../src/monstrum/ProtocolShare.sol) | `setFeeProtocol(uint8,uint8)` | [Uniswap V3](https://etherscan.io/address/0x88e6A0c2dDD26FEEb64F039a2c41296FcB3f5640) |
| 77 | [`ExitTax`](../src/monstrum/ExitTax.sol) | `exitTax(uint256,uint256)` |  |
| 78 | [`Escheat`](../src/monstrum/Escheat.sol) | `escheat(address)` |  |
| 79 | [`AmountCap`](../src/monstrum/AmountCap.sol) | `capAmount(uint256,uint256)` |  |
| 80 | [`DailyCap`](../src/monstrum/DailyCap.sol) | `capDaily(address,uint256,uint256)` |  |
| 81 | [`Timelock`](../src/monstrum/Timelock.sol) | `schedule(bytes32,uint256)`<br>`execute(bytes32)` | OpenZeppelin |
| 82 | [`RateLimit`](../src/monstrum/RateLimit.sol) | `rateLimit(address)` |  |
| 83 | [`CoolingOff`](../src/monstrum/CoolingOff.sol) | `requestWithdrawal()`<br>`withdraw()` |  |
| 84 | [`Quota`](../src/monstrum/Quota.sol) | `quota(address,uint256,uint256)` |  |
| 85 | [`License`](../src/monstrum/License.sol) | `requireLicense()` |  |
| 86 | [`Registration`](../src/monstrum/Registration.sol) | `registerIdentity(address,address,uint16)` | [ERC-3643](https://github.com/TokenySolutions/T-REX) |
| 87 | [`Bond`](../src/monstrum/Bond.sol) | `bond()`<br>`requireBonded(uint256)` |  |
| 88 | [`LicenseSuspension`](../src/monstrum/LicenseSuspension.sol) | `suspendLicense(address,uint64)` |  |
| 89 | [`LicenseRenewal`](../src/monstrum/LicenseRenewal.sol) | `renewLicense(address,uint64)` |  |
| 90 | [`ApprovedImpl`](../src/monstrum/ApprovedImpl.sol) | `requireApprovedImpl(address)` | ERC-1967 |
| 91 | [`Pause`](../src/monstrum/Pause.sol) | `pause()` | OpenZeppelin |
| 92 | [`NotPaused`](../src/monstrum/NotPaused.sol) | `paused()` | [OpenZeppelin](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/utils/Pausable.sol) |
| 93 | [`OnlySovereign`](../src/monstrum/OnlySovereign.sol) | `onlySovereign()` |  |
| 94 | [`GlobalUpgrade`](../src/monstrum/GlobalUpgrade.sol) | `deprecate(address)` | [Tether](https://etherscan.io/address/0xdAC17F958D2ee523a2206206994597C13D831ec7) |
| 95 | [`KillSwitch`](../src/monstrum/KillSwitch.sol) | `cage()` | [MakerDAO](https://etherscan.io/address/0x0e2e8F1D1326A4B9633D96222Ce399c708B19c28) |
| 96 | [`WithdrawBlock`](../src/monstrum/WithdrawBlock.sol) | `blockWithdraw(address)` |  |
| 97 | [`Issue`](../src/monstrum/Issue.sol) | `issue(uint256)` | [Tether](https://etherscan.io/address/0xdAC17F958D2ee523a2206206994597C13D831ec7) |
| 98 | [`Exit`](../src/monstrum/Exit.sol) | `exit()` |  |
| 99 | [`Finalization`](../src/monstrum/Finalization.sol) | `finalize(address)` |  |
