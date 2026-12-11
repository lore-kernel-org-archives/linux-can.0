Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003402;
	b=05vBii5on5P0acZ2y/RMptjU8dheluBHUkL+nWe8LjcO1xLcYs1ti+HlGKbG+vbPssJl
	 J1C1sfspn5jsNWCU+STA/LnUrHBUuL5ISLgYfIIAfVmOYvtj4ivEcM+vrMoES+8JRTrbh
	 3VlgVoaU+G0+e0xHWtg0UAnRVerwqp/3AGu5UsftEYQwSF1tjwOUcxzyAFwYQ2/TpjKcY
	 L+umVWgskkA+6u6ZUm6nvXTZv2VeF8ds2NQ6clMA7Ke162mog+i6UPJKei1vcI6nsHq9E
	 EkQlvA/0LPPJwKhWVwuqe0lkQECcUbbkehsjudKCC644d+/LbMcNPjD2+dh6BdG27WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003402;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Gfm8P5rs9uvp62/zLHWZOEHDbV3IVDpyCYSg5qv2r/Q=;
	b=s7wBmtPsX5gW0N/fr26eTPFBWiPKGRJF2kapHVP8ZAokK6rtav76eEwEnpQ5BrfWqJCx
	 NzdWYmVn86CIWh0ki4Y80EGgq255mCXN3phzMv/C3t9eQBG4ayNBh0ReHsw10EziMJxhD
	 fgzlQTak2v5fk062ozPUDvUBbDPslh/AGhn9WQLm2bDWoWMUdXxkB87FM7p2wDyiG37tU
	 3HqI9uJ6GkGm/Quv2sWTrwwoRZAiEceZBSzWe8fjVPTtjJW8VGvwqWoOEqlu1UPFq0ywC
	 yJz64jtNquR9p45y/TcYgRnhG3Q+XiXWOKvRtPESVlkLp7j/isDSZGeX90Ox0U4mRqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=CRZHT9Gr;
	arc=none smtp.remote-ip=212.27.42.4
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F11606A31A
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 15:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=CRZHT9Gr
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:5381:8308:68f8:4012])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp4-g21.free.fr (Postfix) with ESMTPSA id E892319F5A7;
	Fri, 11 Dec 2026 16:36:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797003400;
	bh=Rky31v3iLDuDhMj2y4lK4xuhHJ28nAfo87cGo9MCud8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CRZHT9Gr+BaBmyMZi+/tmPtefTDN45D6whqG2CzBU1HjSKQ8ZiXHGDjIbY3pYVpdU
	 NngcVBto8nWJlThSYm5PPNu8sLxYFT27s7fkKHGIVVgKEb8jfAfxei4t3zm2GIeMA1
	 zUL4Ti2Yg8gUGsW3Vu7bLxW92IOiIK7xMK4Y5i2d+KaxTsGypn1g1LDv4uUvQYpF45
	 QL7RngF2xotZ5wMT0q8mHOrhRShemSeBiyPPC7xXlYucE2OofOUEFcogXcjsN+mwJ2
	 bVxGYS6mNMaJ3YLqtti32Bgti2AxhYHawVr1ufrguhExtHq8q+HQ8CLpJ37sokvrF+
	 J+toB0PicPMnw==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: sashiko-reviews@lists.linux.dev
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	s.grosjean@peak-system.fr
Subject: Re: [PATCH] can: peak_usb: ignore the records of a channel that is not started
Date: Fri, 11 Dec 2026 16:36:10 +0100
Message-ID: <20261211153614.102422-2-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-254537@kernel.org>
References: <20261207-peak_usb_not_started-v1-1-ba95ea384ee9@peak-system.fr> <sashiko-outbox-254537@kernel.org>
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

On 07/12/2026 18:04, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] can: peak_usb: NULL deref and race on time_ref in timestamp
>   decoders
> - [Medium] can: peak_usb: missing release/acquire ordering on
>   PCAN_USB_STATE_STARTED
> - [Medium] can: peak_usb: synchronize_rcu() under RTNL in
>   peak_usb_ndo_stop()
> - [Medium] can: peak_usb: decode TS records before
>   peak_usb_init_time_ref()

All four are right. This v1 is superseded: as Marc asked, the fix is
squashed into patch 8 of v10, which addresses them:

https://lore.kernel.org/r/20261211-canfd_check_channel_idx-v10-8-dae38e6429e4@peak-system.fr

[...]
> +		rcu_read_lock();
> +		if (dev->adapter->ctrl_count > 1 ||
> +		    test_bit(PCAN_USB_STATE_STARTED, &dev->state)) {
>  			err = dev->adapter->dev_decode_buf(dev, urb);
>
> [Severity: High]
> Can decoding multi-channel URBs before PCAN_USB_STATE_STARTED is set race
> with peak_usb_init_time_ref() and dereference a NULL time_ref->adapter?
[...]
> [Severity: Medium]
> Can timestamp records arriving on initial open also trigger a NULL pointer
> dereference before peak_usb_init_time_ref() has ever run?

Both come from the ctrl_count > 1 bypass added by this v1. v10 drops
it: as in mainline, the RX callback only decodes the URBs of a started
channel. peak_usb_init_time_ref() is only called by dev_start() when no
channel of the interface is open, and peak_usb_start() sets STARTED
after dev_start() has returned. So no URB is decoded before or while
the time reference is initialized, and a reopen with a sibling already
open doesn't reinitialize it.

The price is that the records of the siblings carried by the URBs of a
channel being opened or closed are dropped, as in mainline. To keep
that window as short as before, peak_usb_ndo_stop() now kills the RX
URBs of the channel right after clearing STARTED, instead of letting
them be dropped for a whole grace period (this v1 lost about 3 frames
of a sibling per close; v10 is at the level of the code without the
fix).

[...]
> +	synchronize_rcu();
>
> [Severity: Medium]
> Should this use synchronize_net() instead of synchronize_rcu()?

Yes, done in v10.

[...]
> +	if (!test_bit(PCAN_USB_STATE_STARTED, &dev->state))
> +		return 0;
>
> [Severity: Medium]
> Do the PCAN_USB_STATE_STARTED flag transitions need release and acquire
> ordering?

Yes. v10 adds smp_mb__before_atomic() before set_bit() in
peak_usb_start(), and the RX callback and the decoders use
test_bit_acquire(), so that a decoder that sees the channel started
also sees what dev_start() did.

v10 was tested on a PCAN-USB X6, a PCAN-USB FD and a PCAN-USB Pro FD
(sibling channel opened and closed 480 times under traffic, 150 first
opens of a device under traffic, data on all channels, rmmod with the
interfaces up): no BUG/WARN. The races themselves were not reproduced.

Thanks!

Stéphane
