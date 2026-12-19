Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702013;
	b=cyykKq0ObDJXaeKBek2Ac4vJCw/l6vIGCK2Dtqzeu2SoWqvJi264Xdp7LasaJVH58p6N
	 FviCtgz5SKqVRO//8Tp9Ooxh13Tn+yLfO5ExaQNCHFlSbaW5C5NzloNTTGTUOMoJ9TDHo
	 I6yHMHVj0d7EUkN2fMMHk8Tk8tEOsBopilaeq1KxYGA86sphaQKB2EACxU3Fubz4NClaE
	 aGXKwles8WXc10BVP8B9E3zcsZ1Wa++GwaGS+hbDNmPMTdX/LAWmebkM3D14Dyh0Gqsm7
	 x6+yndXSg0ftSZno/59LdVUHZPJt4juy7T1NsLHhVcpdVqaKclxyTf+dJGQ3R7sZpwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hhTyvLJR1xmioWCha3naBpBnlVjLD3mhENcn1FKil8I=;
	b=3bGiO5tvuAZTRAWeT6GLRyf/iVJHzmsrGjvKwYp753VsCqCLtOdO0Z5HaeiE94ukoe9o
	 Dp08z4XJV2iPqnpuT0BC7RWHLuzq74LBD2Jedd14SrX/rZjFwl4WbZgDbxvS1D9si/Y65
	 nr819DkeAJFSXz5vbNtlILaZlT1ojbkylWkKJVlk2y5qrN23F1/mCeKwkCUzAsdhbAhlm
	 wde+kAbwSB1e3i2pIVgsqcfMape6k2wUOmz7Vb+BGn99g8/Z/FlADCz3YCl+6q8+KCgoq
	 xRGKpYMcAvu7a9HnP7S+jEDXGQjxisxASx+oww2oMcXgXrY4Gm/kCcE3dMUtz9N7eqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgkOJesy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDD5606A32F;
	Sat, 19 Dec 2026 17:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgkOJesy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78BF1F000D9;
	Sat, 19 Dec 2026 17:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702013;
	bh=hhTyvLJR1xmioWCha3naBpBnlVjLD3mhENcn1FKil8I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NgkOJesyc8UReFKU7bolQgCPJpFjJBg2VAmrtCqf8/6089+hweLe3EoMiV+Br0Wqk
	 d+1IlNVdUsWo6oKhxB9SZ73SLCrQSvSvvF/KxwQPx9LmtgLaZT8iRosMnLPPzdEQmr
	 KLSPn8JP6qpnwT4z9of2rrzDN3ofGfEzvK2rtXd2zvC4okTlfBDEuJCVhJpMDWf1AU
	 0Ut47a9saxn+s+n9tbenJmgNCVXZm+xtrvt20T06zKexYrYJiPj3ZacbCY/wLt4Fys
	 wANk41wVlYbH89l+I14DTZCy8axzDpq0F5lULtgwnHe3qQ+thMjGZ9UmUNM0M0yA8Q
	 RQRbEiW3VnFKQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBB539D0C3A;
	Sat, 19 Dec 2026 17:40:13 +0000 (UTC)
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
Subject: Re: [PATCH net-next 01/16] can: replace GPLv2 license headers with
 SPDX-License-Identifier
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770201251.2412725.16931548620262211123.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 17:40:12 +0000
References: <20261218102036.781628-2-mkl@pengutronix.de>
In-Reply-To: <20261218102036.781628-2-mkl@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, enelsonmoore@gmail.com

Hello:

This series was applied to netdev/net-next.git (main)
by Marc Kleine-Budde <mkl@pengutronix.de>:

On Fri, 18 Dec 2026 11:02:13 +0100 you wrote:
> From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> 
> Several files in drivers/net/can contain GPLv2 boilerplate text in their
> header comments. Replace this text with SPDX-License-Identifier
> comments.
> 
> These changes were largely scripted.
> 
> [...]

Here is the summary with links:
  - [net-next,01/16] can: replace GPLv2 license headers with SPDX-License-Identifier
    https://git.kernel.org/netdev/net-next/c/174db35266d5
  - [net-next,02/16] can: sja1000: remove the EMS CPC-CARD PCMCIA driver
    https://git.kernel.org/netdev/net-next/c/0cbff1b02d01
  - [net-next,03/16] can: ctucanfd: enable NAPI before starting the controller
    https://git.kernel.org/netdev/net-next/c/233fd174dde6
  - [net-next,04/16] can: xilinx_can: enable NAPI before starting the controller
    https://git.kernel.org/netdev/net-next/c/1dc65c5e2a07
  - [net-next,05/16] can: flexcan: flexcan_setup_stop_mode_gpr: fix OF node reference leak
    https://git.kernel.org/netdev/net-next/c/93532a0fffa7
  - [net-next,06/16] dt-bindings: can: flexcan: document the SpacemiT K1 controller
    https://git.kernel.org/netdev/net-next/c/1733520cdb29
  - [net-next,07/16] can: flexcan: use 32-bit writes to initialize ECC RAM
    https://git.kernel.org/netdev/net-next/c/06ab0f65947e
  - [net-next,08/16] can: flexcan: add support for SpacemiT K1 CAN0
    https://git.kernel.org/netdev/net-next/c/cffe95050620
  - [net-next,09/16] can: flexcan: document SpacemiT K1 hardware features
    https://git.kernel.org/netdev/net-next/c/49635d2564cc
  - [net-next,10/16] can: cc770: fix the clock divider check on the platform bus
    https://git.kernel.org/netdev/net-next/c/0b9e12322571
  - [net-next,11/16] can: kvaser_pciefd: fix use-after-free in bec poll timer
    https://git.kernel.org/netdev/net-next/c/7b6b15c27540
  - [net-next,12/16] can: ems_usb: use usb_kill_urb() to stop the intr URB
    https://git.kernel.org/netdev/net-next/c/d7f17dbe83e5
  - [net-next,13/16] can: esd: acc_start_xmit(): avoid use-after-free of skb after can_put_echo_skb()
    https://git.kernel.org/netdev/net-next/c/908d7826106f
  - [net-next,14/16] can: kvaser_usb: refactor endpoint lookup
    https://git.kernel.org/netdev/net-next/c/846f90cae4b2
  - [net-next,15/16] can: kvaser_usb: validate command format before parsing in hydra receive path
    (no matching commit)
  - [net-next,16/16] can: kvaser_usb: fix potential crash in probe
    https://git.kernel.org/netdev/net-next/c/b77369a2e0e4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


