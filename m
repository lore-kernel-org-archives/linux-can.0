Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004814;
	b=LVHAYN7D78IYgOf49gZddImBfAAYmgsKRNuHE5O/AqlO9Dpg1GNDzxSBY3GJRTVlzaqz
	 mqVH+/q2owFfaSckKL9d2fCnsmBQEUjeKI410lzIqznK4K9I+56EwIfyecNdlrb/dGG/K
	 Zf7JHG01jXF/SlDC3HxguUu50o48lbf8nM6vkeF8HjBN1DnsUbkvf7x13gPa+izuQpQ5T
	 IpJ6y9sCYZa8m3NIeo6zYLz65QFZFfQnCOPKc7ApwRqw6I1+36hFVVYTTGAL+RU0TN5fk
	 tBIqTyLps/7W+OQ2KKctHP55MarHW08dJ2BpgUtKPxO1EeSEai1PxxQBH6FXIOKVGsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004814;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2FqkkHN1TxKYwlCoL77zyMJCKMTvCK06kNzVilP4fx4=;
	b=RRm9ny9vDMJ2+JOVnwPNSTm1smcZ6fnE+st5dCofOJ4vxmAtezUJTIM0ivgMurpBpEX6
	 1pvxM8JnnZfleD/Kvuo9P6sP2tZ3MfZun29EhmSnhcehq8Cwtj7Tr4eHzPVcMYh9iNEzI
	 o+lrvfPaip30y/ADFo83gZVbADIuKu/vQUlcYe59Uexjg6buMh51hjksM4Voz7DXz4q0k
	 yishzvmUG+6REtFz2CjnwI+th2amiab5PymSHa1akKCcHZv2pkBoL2MF6hnOu3WUnjuv4
	 5qY/3N4iBGKJBJKcHMAx5p8xVVPMuvy8RoX/LNgn6M7GI/DxuuhH3eRmWTueh7zcWhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PljfNdWn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FDF606A329;
	Fri, 11 Dec 2026 16:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PljfNdWn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9F011F01563;
	Fri, 11 Dec 2026 16:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004814;
	bh=2FqkkHN1TxKYwlCoL77zyMJCKMTvCK06kNzVilP4fx4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PljfNdWna5v/JPeVDVRVx3X5Mg9HM40ineNb/LxkC798urpPmOC+pvd2csikCBOOE
	 3oGmQqR0JaoLkCNT/fwTDDL5OwOleGE1ExZK9lwDeFVuf9tfEIueguYZJEgx2KTMSv
	 v+MqDyW2BWl9aup7g4sdFM6bq8UfQQmtXJCihr9u/solnmERZvzjAsUawqkG2YFUnj
	 G5dAFH3CfbHZjBWPT8ocCQrHTtez/84i/ovZ20fGwb6mBRpuoO4Xx04InVrFvKpnzW
	 xNV2+ujPgdRZiy5HU/TiZU/aG2zmKhNk1grMnCwglEpDIsJRvmbTnvBmVaNNa2u9Bq
	 TZ+AzpTJt0jQw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B2B391B04D;
	Fri, 11 Dec 2026 16:00:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next 01/33] selftests: can: install net/lib.sh with
 the
 CAN tests
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700481315.736481.3048428797196831463.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:00:13 +0000
References: <20261210093211.3771009-2-mkl@pengutronix.de>
In-Reply-To: <20261210093211.3771009-2-mkl@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, o.rempel@pengutronix.de

Hello:

This series was applied to netdev/net-next.git (main)
by Marc Kleine-Budde <mkl@pengutronix.de>:

On Thu, 10 Dec 2026 10:27:33 +0100 you wrote:
> From: Oleksij Rempel <o.rempel@pengutronix.de>
> 
> Add ../lib.sh and ../lib/sh/*.sh to TEST_INCLUDES. net/lib.sh sources
> lib/sh/defer.sh. The install needs lib.sh and the lib/sh scripts.
> 
> test_raw_filter.sh sources ../lib.sh, but the Makefile does not install
> lib.sh. A full selftest install works, because the net tests install
> lib.sh. An install of only net/can does not work. The installed
> test_raw_filter.sh cannot find lib.sh.
> 
> [...]

Here is the summary with links:
  - [net-next,01/33] selftests: can: install net/lib.sh with the CAN tests
    https://git.kernel.org/netdev/net-next/c/357134feba5b
  - [net-next,02/33] selftests: can: add J1939 test helper header and library
    https://git.kernel.org/netdev/net-next/c/025290f16050
  - [net-next,03/33] selftests: can: add J1939 base functional tests
    https://git.kernel.org/netdev/net-next/c/f0c2b08b4756
  - [net-next,04/33] selftests: can: add J1939 socket option and metadata tests
    https://git.kernel.org/netdev/net-next/c/adc5dd840eb5
  - [net-next,05/33] selftests: can: add J1939 addressing and concurrency tests
    https://git.kernel.org/netdev/net-next/c/e0055f2a93f2
  - [net-next,06/33] selftests: can: add J1939 wire-format tests against CAN_RAW
    https://git.kernel.org/netdev/net-next/c/02ee8491c5ab
  - [net-next,07/33] selftests: can: add J1939 TP/ETP multi-frame tests against CAN_RAW
    https://git.kernel.org/netdev/net-next/c/c7fd78532454
  - [net-next,08/33] selftests: can: cover J1939 transport abort and timeout paths
    https://git.kernel.org/netdev/net-next/c/984ef8a61bf6
  - [net-next,09/33] selftests: can: check SO_J1939_PROMISC receive effect
    https://git.kernel.org/netdev/net-next/c/e692efa03f54
  - [net-next,10/33] can: raw: read socket options under conf_lock in raw_getsockopt()
    https://git.kernel.org/netdev/net-next/c/fbf39d654157
  - [net-next,11/33] can: isotp: read socket options under conf_lock in isotp_getsockopt()
    https://git.kernel.org/netdev/net-next/c/c3eca74945a1
  - [net-next,12/33] can: enable memcg accounting for user triggered allocations
    https://git.kernel.org/netdev/net-next/c/c98bf7495e0e
  - [net-next,13/33] can: isotp: do not send FC.OVFLW in listen mode
    https://git.kernel.org/netdev/net-next/c/9094076c3261
  - [net-next,14/33] can: isotp: check the CAN_ISOTP_OPTS values before applying them
    https://git.kernel.org/netdev/net-next/c/8bc98d001fb4
  - [net-next,15/33] can: isotp: add the frame transmission time to the CF broadcast gap
    https://git.kernel.org/netdev/net-next/c/11c11ea15b3e
  - [net-next,16/33] can: isotp: limit the frame transmission time to the N_As/N_Ar timeout
    https://git.kernel.org/netdev/net-next/c/79a57d4e7687
  - [net-next,17/33] can: isotp: add N_As timeout monitoring for SF/FF/CF
    https://git.kernel.org/netdev/net-next/c/7f8784bd67dd
  - [net-next,18/33] can: isotp: add N_Ar timeout monitoring for FC
    https://git.kernel.org/netdev/net-next/c/86abac06637d
  - [net-next,19/33] can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS
    https://git.kernel.org/netdev/net-next/c/1b85e7f3a2c1
  - [net-next,20/33] can: isotp: reject reserved STmin values in CAN_ISOTP_RECV_FC
    https://git.kernel.org/netdev/net-next/c/d38ea9149a6e
  - [net-next,21/33] can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
    https://git.kernel.org/netdev/net-next/c/ca32cb921825
  - [net-next,22/33] can: isotp: drop frames without N_PCI
    https://git.kernel.org/netdev/net-next/c/8d0fa8de6ef0
  - [net-next,23/33] can: isotp: drop FF frames with invalid length extension
    https://git.kernel.org/netdev/net-next/c/aa2ec3285355
  - [net-next,24/33] can: isotp: check the minimum FF_DL
    https://git.kernel.org/netdev/net-next/c/998d3a67dc9f
  - [net-next,25/33] can: isotp: check the data length of the last CF
    https://git.kernel.org/netdev/net-next/c/de93c423dc32
  - [net-next,26/33] can: isotp: drop inline keyword, let the compiler decide
    https://git.kernel.org/netdev/net-next/c/d9c0021f11f3
  - [net-next,27/33] can: isotp: rename rx_lock as it has become state machine lock
    https://git.kernel.org/netdev/net-next/c/11af339b75d2
  - [net-next,28/33] can: isotp: introduce isotp_invalid_canid() to verify proper CAN-IDs
    https://git.kernel.org/netdev/net-next/c/71ff9a96a824
  - [net-next,29/33] can: isotp: rename variable for the required content length
    https://git.kernel.org/netdev/net-next/c/251c21ea4daf
  - [net-next,30/33] can: isotp: rename checkpad functions returning bool values
    https://git.kernel.org/netdev/net-next/c/06d8f61bbedf
  - [net-next,31/33] can: isotp: change return type of functions to void
    https://git.kernel.org/netdev/net-next/c/5f3323e86fc9
  - [net-next,32/33] can: isotp: rename pointer in isotp_rcv() prototype
    https://git.kernel.org/netdev/net-next/c/02b783c68dd4
  - [net-next,33/33] can: isotp: introduce CAN_ISOTP_MIN_TX_DL
    https://git.kernel.org/netdev/net-next/c/85209a5f42b9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


