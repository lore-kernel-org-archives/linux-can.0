Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003412;
	b=ZhzAnGgLgLzc3YZy6+OWv7r8PMRzwr9xiT17SSAMhebMNYAZC19cjfUfUejqRZKyflKN
	 QOmLdimiOpiYGsjtsZQO+Fhuami13tuUIOtUo8erESPuqEOgRtP47c75LDXsZhnkx9lKu
	 noshmR/6dV3hqehaLHuQFP8cXYk6Vv5zfvVppCyDWT5dy22VcUuywPoD4Ba3Vy+uLd0Ns
	 Kx6jhtB4/7lcxxiBYM/xMbgLxgBPVmNUtR8gU+/Pl8yusuXsbyLW63wgmZnzY92ymZsiC
	 1PrOfH7ay5dFlY49yGt2kQQ/Z0A2EvPN9SxZtYmIRsiLSOGMo1UdHj0rALPOKq9gIXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003412;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dYLH3We4NIIG40F+AGVtUUrdhTie435qOOIs8AFHdes=;
	b=TruhjsG/wSXcgJHgTwvD9G+HKMnF+/QJ6EZeg6sdXdiYgM+ayxPqi0GaFAb+Qh2X11VS
	 hyRks0uV3bRhtD1/L+wOX6BpiqhTZ29LR2e/BfCZ0qg6VxvicBQDzoxokWNJ+SGdDqht4
	 d0yLOc3miZ6qccyArCG9xTbZsy1byyoIziP+bXzkaFu1iUuAs+/S7UH4SWs97oZlOfGb5
	 cENnF0DQOmaM5KtW4IWXeichyeHmX5zaOMngl45TLRWu3JWOIYoldgz5zhspP+M9OUEq/
	 BAV22k51/w8By4LnwKfZ7TJ+HXXaMWqOFzbFI0PpkxXvc8c9wKAz9EnhBQdOqH2CQnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Sg66KhW6;
	arc=none smtp.remote-ip=212.27.42.4
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BA4606A31D;
	Fri, 11 Dec 2026 15:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Sg66KhW6
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:5381:8308:68f8:4012])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp4-g21.free.fr (Postfix) with ESMTPSA id 686DF19F5C6;
	Fri, 11 Dec 2026 16:36:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797003410;
	bh=qjDBQYgHTC8YO7FjC4vLSdyYyxFWU3J9yMrbx0pQv+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Sg66KhW6Qi/hpJpvU4g7zBR2s6Mo80ieijlr2kEQwHMDswwnHBJUBZ5D8wnzzjxxt
	 r/lKE2RIYoxEVtNdHynRwYDlZhVt+EZyYdjV6xIMgCtLJNRV0MnMNj3fJHdQhSmqqV
	 7GCkLwXa1PZaFJv7As+0ox949lVHgh7de+AAHApDcd8m+x9jjGa/aSXDc/+ZE2bqr4
	 8EkdL2xhA8H7mIyzVbvRaW2dBOxwOi6+sWmxkgKoS+lMqzsBNUvluzql0ipibcTW/3
	 2oJCx/+nevG423e930lldWqefnYbilhaO3qTSkfbM/ZcJalR+TUrZ2QnDyZI/ClS2W
	 4kYQ8cPgtbfQA==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: netdev-bot+sashiko@kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	o.rempel@pengutronix.de,
	s.grosjean@peak-system.fr
Subject: Re: [PATCH net-next 17/24] can: peak_usb: register the netdevs only once all channels are set up
Date: Fri, 11 Dec 2026 16:36:11 +0100
Message-ID: <20261211153614.102422-3-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179666533514.3148.1632499371940744479@kernel.org>
References: <20261206173931.2992820-18-mkl@pengutronix.de> <179666533514.3148.1632499371940744479@kernel.org>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 07/12/2026 18:42, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] can: peak_usb: RX decoders race with register_candev() on
>   sibling channel
> - [Low] This patch moves dev_init(), dev_set_bus(dev, 0) and
>   dev_get_can_channel_id() in peak_usb_create_dev()…
>
> Pre-existing issues:
> - [Low] On PCAN-USB Pro and the PCAN-USB FD family, the first channel's
>   dev_init() changes device state.

Marc took the peak_usb patches out of this pull request. They were
resent as v10:

https://lore.kernel.org/r/20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr

[...]
> Should the decoders drop records for a channel without
> PCAN_USB_STATE_STARTED set? Or should usb_if->dev[] only be published
> once the netdev has been registered?

Fixed in v10 patch 8 (this patch): the decoders ignore the records of a
channel whose STARTED bit is clear, and peak_usb_ndo_stop() waits for
the decoders with synchronize_net() after clearing it.

[...]
> If a USB command fails during probe, these messages now print with
> "(unnamed net_device) (uninitialized)" instead of the canN name.

Already reported on v9 07/14 and answered there: cosmetic, it only
matters when a USB command fails during probe. It is left for a separate
linux-can-next patch, as said in the v10 changelog.

[...]
> Should peak_usb_disconnect() call dev_exit() for the channels whose
> dev_init() succeeded?

Pre-existing, as noted. It is on the list of the disconnect issues
(bus-off and "driver loaded" state not cleared while the device is
still attached) left for a separate series.

Thanks!

Stéphane
