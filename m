Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376104;
	b=D/awSJx0IDuAeqLf470EWxKpEpzALxLUvCYMFAT1NPm52CtLgok0hTsZLlkYkrrAUMMe
	 EK8iiq9Zy9bGH+Y107+obX1UooMqQPXg9FyeYSL1DWv2PgQM+SoQ1zW0rFEPY2agGc21w
	 3micLRMKmfWYfa7SRhr97+rpWKYxsxO/bcLGURtuMXOjBVOA/jE5jaBuqWHCXWJ1eKgVu
	 yBUvhmNI+A4kPXvLKkB53LyqwgXDaLzHSFjXxoMAtaheXdIKsyyXzykbDJTKY9Nk89rEr
	 NFGF1scBnXZeAO2RzXJ0Us/sTFBmKAh5KsMiHPWfjEZpDnizjw4pux9aUS9bP97qPhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376104;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IrOBCgW1A2PixS0j3uA6D+QIJ3G6UherYVrAJwYHOus=;
	b=ijP3aQYjcX91pcGNtCbELveU1XZ6DtpT0ZhV2mA91MkQcTG3/RMiDVRPBISJz0AyAaqT
	 EZlnEDtbpqVFErV3MpeHF1slrhryjJD4F4Nm5DEX877uZfFQo6UrXMp5errzucQd0o8nv
	 3x5Ox7kTfuCguMPxP2h2tdeG/A/gApKayDgUUUScDFkjL6MzGlnRyaBANIY2NZ48pHABK
	 GdR/MQNrt5TaszBEZl7+a1TBC43P2IzEBA2ucGThZGMfVchNug+x8cHHSl2/RtbdCRlpq
	 RIkCLeyrIjWowwTteBslwiiXRpop5jYxYRLZ0GQ31X7rfPcmdrrF2lXy8cvrgeMPEoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=qBnsq5yY;
	arc=none smtp.remote-ip=212.27.42.4
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36322606A322;
	Fri,  4 Dec 2026 09:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36322606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=qBnsq5yY
Received: from stf-laptop (unknown [IPv6:2a02:8424:8fef:6e01:4ccb:e0e2:59f2:f2f0])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp4-g21.free.fr (Postfix) with ESMTPSA id 85BFD19F738;
	Fri,  4 Dec 2026 10:21:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796376102;
	bh=IrOBCgW1A2PixS0j3uA6D+QIJ3G6UherYVrAJwYHOus=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qBnsq5yYToZm7QTtvUbw5dU8IS0V0UpkMHQ3/UBGka24/OL9GRQ1K0uF71uAj/e9a
	 sXSugDWYwqxpjASxEQThqppYn/Nzm61d5WhpvXkrH9B9aNMcYt5YNIj6D0NexbyiDC
	 +PwCmCaWsfSOlnxLCswoHBAFx7N8jNd5gCciCxEkgoSlx1cOLaJOFbUs7MvCO292rG
	 4jSy9fXy7LKPZtW4vat1YT1yt2Ic8g/X+PP4zSf7pWa1rz1ThLr+yruCC8f5hhQukb
	 g9o0Js0X8WjsITUu2U/OXPihLBSzVaFX1TG70JAV2m/R7M7KBASd3mh5fMuEOjE6ch
	 s6OwlZVX6ik7g==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: netdev-bot+sashiko@kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	s.grosjean@peak-system.fr
Subject: Re: [PATCH net-next 20/23] can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID
Date: Fri,  4 Dec 2026 10:20:55 +0100
Message-ID: <20261204092058.21192-4-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179633953988.3146.5292238485083319887@kernel.org>
References: <20261202230853.2665144-21-mkl@pengutronix.de> <179633953988.3146.5292238485083319887@kernel.org>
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
> With args[] zeroed, pcan_usb_get_can_channel_id() now reports success with
> *can_ch_id = 0 whenever pcan_usb_wait_rsp() skips the USB exchange:
[...]
> Would returning -ENODEV for a disconnected device be cleaner here than
> reporting a successful read of ID 0?

It would, but all the command helpers of the driver return 0 when the
device is gone, and changing that for all the adapters is not a fix
for stable. This patch only stops returning uninitialized stack bytes.
Returning -ENODEV could be part of a later linux-can-next cleanup of
these helpers.

> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch. Does
> PCAN-USB Pro have the same disconnect-window leak in
> pcan_usb_pro_get_can_channel_id() in pcan_usb_pro.c?
[...]
> A later commit in the series fixes it: "can: peak_usb: pass the
> dev_num argument of PCAN-USB Pro GETDEVID" changes the call to pass 0 as
> dev_num.

> [Severity: Medium]
> This isn't a bug introduced by this patch, but pcan_usb_set_can_channel_id()
> and pcan_usb_set_bittiming() in the same file still declare args[] without
> an initializer:
[...]
> A later commit in the series fixes this: "can: peak_usb: don't send
> uninitialized stack bytes to PCAN-USB devices" changes both declarations
> to = {}.

Both are fixed later in this series, as noted.

Thanks!

Stéphane
