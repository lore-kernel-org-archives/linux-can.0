Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376096;
	b=upwVpcdsolhcGAgj+1k/zZXD9Pr10xayjxgu7BrXLHC6vAVEPt94iWtZSq7oaA7k9lcd
	 V9+3WPbGbjcmwAXIEDpSLlSJtI+1Asoe4cnyBxUs1Dqa2YwwgMXtu/e9MqBpxSqX3VrtB
	 S6IUCF/tq0jl2MzrUUZGdnEmCeuJwsXVOq4M24x+nUWsA6dTvyjikQYcq+9ljOPnw5IyL
	 b0Tq1FhLMfTvRYE4XPzpJ9Dp5Y+nmkMK7RG/KAZDW7XM3Z2KkRZ+FEpvlOxTp/PTQUvRS
	 e59CEKfnNXmjfEysHk++owMh2vCjGmTuVDGtNKkQxbEz4AggzHFgHesQnYT1lPKfyyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376096;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c/tUSJvR/k6FUEk4wjOEoHfDrN15jJjE5i61oSlZ1e8=;
	b=UNhHLslje172aY40mV2EIO52YNzSONcl+WaV1uUyAmB9aQYaa15xEAZZsu+aZ3dI768x
	 70ou5OG66ajGuPVG5BcQC3dDyiw5MxD3Bt09Kx+rs/c0bWw7WaRnn8699X+KFSPUcySxL
	 sY6+wLPZkCIPNGBVe3FkYhIK6aUlrBregEDb2fyJF7uWAw7evNjY6mIltzZGkKfbwEpQL
	 hKSO1RWFMeMqyxfDVOXLfzzdI/FKAwWi4lptg+336y95Ed/frkKB+nHTgBehrL0CLoUYj
	 NmJ+4oqjkDX+yYjzzZCrk0C0j4Wba+rHcZKmkbAi7OrE3Wl0xXwcL71q9xb3y6NLJ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=g5AFuOvQ;
	arc=none smtp.remote-ip=212.27.42.4
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7D5606A338;
	Fri,  4 Dec 2026 09:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF7D5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=g5AFuOvQ
Received: from stf-laptop (unknown [IPv6:2a02:8424:8fef:6e01:4ccb:e0e2:59f2:f2f0])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp4-g21.free.fr (Postfix) with ESMTPSA id 0FEF619F5A5;
	Fri,  4 Dec 2026 10:21:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796376094;
	bh=c/tUSJvR/k6FUEk4wjOEoHfDrN15jJjE5i61oSlZ1e8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=g5AFuOvQ2SSYeuAEPU0JGenpTuPj4UHajl8SJ7bOUMPqCyTleHRf/9KNoju6y+8sd
	 MHeuT79NoD+ZXv1PoSZmUPK5uG42KRLC5I0SFfcE8aYiBdmZCUGjspkMAT9oeftu6S
	 SiotczmQScf1Nq3XHU8qZGc2c/5PwdbTE6hiSdFZjMMpdW53J+AIXFK3Zbib6IUnyL
	 K3MwFskvhethNYUlK16hz2ZahBCTeCvo5P1/aJYbwSXpLoh4HsSZTYjOvjfYay09Ki
	 b6i+QibmafHLxcynm3AsC8S8PBEloQofRFlrXpHiDB7grkgX/DrOJYAudm0pGsiD+o
	 mWBWsO9vvvW6A==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: netdev-bot+sashiko@kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	s.grosjean@peak-system.fr
Subject: Re: [PATCH net-next 16/23] can: peak_usb: register the netdevs only once all channels are set up
Date: Fri,  4 Dec 2026 10:20:54 +0100
Message-ID: <20261204092058.21192-3-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179633953890.3146.16528120683494522758@kernel.org>
References: <20261202230853.2665144-17-mkl@pengutronix.de> <179633953890.3146.16528120683494522758@kernel.org>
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

On 04/12/2026 00:12, netdev-bot+sashiko@kernel.org wrote:
[...]
> [Severity: Low]
> The new comment says dev_xxx() is used here because this runs during probe,
> before the netdev is registered. Shouldn't the same apply to the helpers on
> this path?
[...]
> Could these helpers be converted too, so the code matches the new comment?
> They are still unconverted at the end of the series.

Yes, but in a separate patch. This was raised on v6 and v9 of the
series and answered there [1][2]: these helpers only log on error, and
since SET_NETDEV_DEV() has already been called, the message is still
attached to the USB interface: only its prefix is wrong. I'll convert
them in a separate patch for linux-can-next.

[1] https://lore.kernel.org/r/20261030102705.30262-4-stephane.grosjean@free.fr
[2] https://lore.kernel.org/r/20261126120018.28871-1-stephane.grosjean@free.fr

> [Severity: High]
> This is a pre-existing issue, not one introduced by this patch, but it is in
> the probe/disconnect code this patch reworks. Can the PCAN-USB restart_timer
> still fire after free_candev() has freed it?
[...]
> Should the timer be shut down, and the restart URB killed, before
> free_candev() runs here? This is still present at the end of the series.

This one is fixed by Tristan Madani's "can: peak_usb: fix
use-after-free on PCAN-USB disconnect" [3], which adds a dev_free()
callback to the PCAN-USB that calls timer_shutdown_sync() on
restart_timer. The restart URB doesn't need to be killed by the
driver: peak_usb doesn't set soft_unbind, so usb_unbind_interface()
calls usb_disable_interface() before peak_usb_disconnect(), which
flushes the endpoints and waits for every pending URB, the restart one
included, to complete. So its completion handler can only arm the
timer before dev_free() shuts it down.

[3] https://lore.kernel.org/r/20261030112039.422849-1-tristmd@gmail.com

Thanks!

Stéphane
