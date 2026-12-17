Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518130;
	b=XRBHgfJnvxhZSXMe/atzPa2QXeGjzebNScFdO5ztquIaGpryPgpOtQlvkAEXzhicMQV3
	 +LVzzsD+bIOd4qcznqNI3XK9NRyBHzp2hj3Noc/eeTTS1PNb+TLeXuGxGsB0AqFYzu/cr
	 +u6c2/RuY+Of8Oa/gtBUNaN7/HTeBXEnrS/FuQ6dao67Mr2gzmnVKDGekJWqGuAvN28CD
	 jwTAiF2OIWlEyMwXjIlBMHWAAwFdjpcCcFYI3lK8OBAQZ8wzn3+2xcTgF3dfQc6u9ut6M
	 WmKAhydSqatoKEpfTS83J/+5VnIczHUVs3xKll19EjseGB7ciDr1LT+xOZ9eNIJpG3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518130;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YKFWBlYvO5zOzSJqY/7swpngftHlBYYMu03GGmgnAlo=;
	b=l5BzSwM3jEb5keH3uqYSGtIPLFd7/urQirKIhTBBsuzbA3q85VcaEe5yZV2Q1IFgN+wx
	 3vhPMMXWHhYBDZUnbiz0hwu4WimS9zZ5lAbiuA5htv6sPlC8DDDwK6YCD6/kA7N3OpFJP
	 SjZ9+/g2dl6TpfHOXlGdvhTF6zTd7t5ZzLoVYYbITpUsVmCzXrfl1XhUOju89CU1zqFU+
	 00IUAx8oF8WqX4JqKbfhkWCXBTIhgu2thL35V8MqK1jbisr/WYITF+622RA45h/xdl45h
	 t+FH0vGM2rDdyJWlDkK1pLK1lurV0gFrmXKwo6abuQ66KtBuc2NPnD4GYUQNlFou+fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=RsWx+232;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB77606A32C
	for <linux-can@vger.kernel.org>; Thu, 17 Dec 2026 14:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB77606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=RsWx+232
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:4eab:56c7:78de:7f5e])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 508EF60128;
	Thu, 17 Dec 2026 15:35:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797518128;
	bh=YKFWBlYvO5zOzSJqY/7swpngftHlBYYMu03GGmgnAlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RsWx+2321zGm5u/4jB0fb5QxaK3eENX3aBt56lvZphmb+z8f5zpEkMp9Bm2z49PXq
	 TXlAbk7U9Y7E5zjcWOQfo/xuoy6Z6OVFrz3ml+kn8UGC8tldqC3q64RyrJTEisjzSo
	 fpRaUtszsjzEn2B4dPsYR9qV/gljfZox8sAA/d4cYmygTVPsAJ3zZuMMrmXO3AD/6l
	 Kv3KUyg+EZ8H+S7tMlxZ5x5Mq8LYZ9zOAndT7n7Zd9U4bOExnvxjlA5zTB0xYKWgna
	 +dpwEDV7I1/E9gquxQ9VmSaiDOQdogI2XWGOxM6yiMtZv74ar6qdPTXbKjLJ4wGI70
	 4TGsFszRSq/1Q==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: sashiko-reviews@lists.linux.dev
Cc: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH v11 08/15] can: peak_usb: register the netdevs only once all channels are set up
Date: Thu, 17 Dec 2026 15:35:00 +0100
Message-ID: <20261217143506.80808-2-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-270978@kernel.org>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr> <20261215-canfd_check_channel_idx-v11-8-f90986b7ff65@peak-system.fr> <sashiko-outbox-270978@kernel.org>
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

On 15/12/2026 16:35, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does deferring PCAN_USB_STATE_STARTED past dev_set_bus(dev, 1) widen the
> window where already-submitted RX URBs silently drop sibling channel
> packets?
[...]
> Submitting the RX URBs only after dev_set_bus(dev, 1) succeeds would avoid
> pulling sibling packets off the shared endpoint while unstarted.

Yes, it widens it by the duration of dev_set_bus(dev, 1), i.e. one
command. The window itself is not new: before this series, the RX URBs
of a channel being opened already dropped what they received until the
end of dev_start(). Moving set_bit() after dev_set_bus(dev, 1) is what
fixes the issue reported on v10 (a channel whose open fails must never
have its records decoded), and on hardware the cost is small: with a
PCAN-USB Pro FD channel 1 opened and closed 30 times while channel 0
receives 3000 frames, none was lost; in the v11 tests, over 120
open/close cycles of the channels 1 of a PCAN-USB X6 and a PCAN-USB Pro
FD, their channels 0 lost 3 frames with v10 and 7 with v11.

On the single-channel PCAN-USB, only the channel's own frames received
before its open returns are concerned, like the ones received before
the open.

I agree that submitting the RX URBs once the bus is on would close
both windows. But it reorders peak_usb_start() and its error unwinding,
so I'd rather do it in a separate linux-can-next patch than in this
series of fixes. v12 is unchanged on this point:

https://lore.kernel.org/r/20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr

> [Severity: Low]
> Should synchronize_net() be skipped when no connected, started sibling
> channel exists?
[...]
> Gating synchronize_net() on a sibling having both PCAN_USB_STATE_CONNECTED
> and PCAN_USB_STATE_STARTED set would avoid these redundant expedited grace
> periods.

Such a test would be correct, since every sibling opens and closes
under RTNL too, but closing a CAN interface is a slow path: the
slowest close measured was 16 ms (the expedited grace period
included). I prefer to keep synchronize_net() unconditional rather than
add a sibling scan to it. Not changed in v12.

Thanks,
Stéphane
