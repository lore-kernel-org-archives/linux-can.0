Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376088;
	b=wA0XQ99D4Rb6TOOOQBcDfr8mQJqw01nHQv8t+udQfnR1IymIc6caYyzOosGyAE2vwh/h
	 rz9S7/WBCPTmlI+hjPYS/pft8BrcjHJvXObgtnzyURhiHCXu4xgElW3fRm2YrZLlC8rta
	 chBQJVeHKCZyyVxMuDGbxWOzZDN3ckl/f7UfA5cnmCGRDoJPlvBdWx7gsWngbMeSKtqAl
	 VzrQLjMecPWshBoweOf5qlCKpmKB68siI562dAwWSm3QxcNXMWCvisHTqEq/Bk/s5gU1b
	 iKorGAyUDiRdmQ5/OdkbqqkQBAsd+57PYqek1HiVjY8h443nPdsIUmFWcWBUaWOpnGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376088;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xl1giyIVic9WD4wsKYWPCFSoYzqTeRtyun9DXwTd6kk=;
	b=Nb6I5PyGZIquXljmvyDIx7lG8o/2a/ltVMVzdDvr5RMHIIgOiFJBrVYWqhX7HZlmI8MZ
	 nv7mDyl31/g3Xxc07M1CDDAocDO+yVpD17Lq/EJToMigdDybmDoU2rhQ2CjwUV/+S/3G9
	 wzWSgYIOK4U6mvl3eeCmzinPRrpIG36dg89gkvvX2U5gM2PTKxXHNbWCqSuxYKiUqfUe/
	 mRh2u9oCd3Er5HduELu2gj/CR8XPqDk7KTvb8eG2oUmSDYlQItsxw7FyN2dCTtmKSUgsr
	 yZu0dJFT/6xPVJKwAMjwG7aZI/QFolFd2+1D9UfFvstVXWRLe+Ly74zEaAYkaR2rD3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=ldYCyQmf;
	arc=none smtp.remote-ip=212.27.42.4
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D4C606A684;
	Fri,  4 Dec 2026 09:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D4C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=ldYCyQmf
Received: from stf-laptop (unknown [IPv6:2a02:8424:8fef:6e01:4ccb:e0e2:59f2:f2f0])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp4-g21.free.fr (Postfix) with ESMTPSA id 867EB19F5B2;
	Fri,  4 Dec 2026 10:21:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796376085;
	bh=xl1giyIVic9WD4wsKYWPCFSoYzqTeRtyun9DXwTd6kk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ldYCyQmfnpLg46aC3u+4Ctd7yIzeyypJV76ArmHCz1fR6muGU6eWy50KhTpNXO5rl
	 kRF/pzsFfvDlCZnacPd5cuufk2IrqywbwluIVYxBGERMZ3d7e/mCotuzVBxF+VhOjh
	 LbXrEs2JhwQGjRlL/QCh+bApupOB6EvhqJQHzmM+heexWIIePd0cLwYmBEx8rWjQFu
	 7J4V35yYAixvU8G3EUR84W3aJyNUKTooij2JO0KA8uYplRDXGE3FAvBXFTx+74byxA
	 IsUhkjXp55REJypYEoctzGuBvJY99Nb2w8HzKefOnFG7P1yM9Ut1LOzJiSY0hjDZA9
	 t4+x5aF/f1qSg==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: netdev-bot+sashiko@kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	s.grosjean@peak-system.fr
Subject: Re: [PATCH net-next 15/23] can: peak_usb: reject records for unset channels in PCAN-USB Pro
Date: Fri,  4 Dec 2026 10:20:53 +0100
Message-ID: <20261204092058.21192-2-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179633953785.3146.2072007949033451924@kernel.org>
References: <20261202230853.2665144-16-mkl@pengutronix.de> <179633953785.3146.2072007949033451924@kernel.org>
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
> [Severity: Medium]
> Should a well-formed record for a channel that is not set up yet really
> return -EINVAL?
[...]
> Would it be better to skip the record and return 0 here?
>
> This replaces a NULL dereference, so it is still an improvement. Later in
> this series, "can: peak_usb: register the netdevs only once all channels
> are set up" appears to close the window where a slot can be NULL while RX
> URBs run. "can: peak_usb: dump undecodable URBs once and rate limit
> decode errors" removes the double dump.

I'd rather keep -EINVAL. Once "register the netdevs only once all
channels are set up" is applied, the netdevs are registered (and so
can be opened, which submits the RX URBs) only after every channel has
been set up, and peak_usb_disconnect() poisons the RX URBs of all the
channels before dev_free() clears any slot. So a record for an empty
slot can no longer come from that window: it can only come from a
misbehaving device, and dropping the rest of such a buffer is what the
decoders already do for any other invalid record. The PCAN-USB FD
decoders handle an empty slot the same way since "harden channel
handling in PCAN-USB FD". The window only exists between these two
patches of the series.

> [Severity: Low]
> This is a pre-existing issue and was not introduced by this patch. While
> looking at pcan_usb_pro_decode_buf(), though, can it read one byte past
> the URB buffer?
[...]
> This looks to be fixed later in the series by "can: peak_usb: don't read
> past the message in PCAN-USB Pro decoders".

Yes, fixed by that patch.

> [Severity: High]
> This isn't a bug introduced by this patch. Still, should the decoders
> also reject records for a channel that is set up but not started?
[...]
> This needs a device that sends such a record for a bus-inactive channel,
> for example a malicious USB device. It appears to still be present at the
> end of the series. Would it fix this to check PCAN_USB_STATE_STARTED on
> the target dev in the decoders, or to cancel restart_work before freeing?

Right, and it is still there at the end of the series. The PCAN-USB FD
decoders have the same issue (Sashiko already reported it on [1]). I'll
send a separate fix to linux-can that makes the PCAN-USB Pro and FD
decoders ignore the records of a channel that is not started.

[1] https://lore.kernel.org/r/20261110-pcan-usb-fd-nodev-v1-1-fc11effbfafa@gmail.com

> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch.
> pdev->usb_if is only set here, but peak_usb_create_dev() has already
> called register_candev() before dev_init():
[...]
> This appears to be fixed later in this series by "can: peak_usb: register
> the netdevs only once all channels are set up".

> [Severity: Low]
> This isn't a bug introduced by this patch, but the comment above
> pcan_usb_pro_free() still says "called when PCAN-USB Pro adapter is
> unplugged".
[...]
> Should this comment say the same?

Yes, it should. I'll fix it in a follow-up patch.

> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. On the
> channel 0 probe error path, can this kfree() leave pcan_usb_pro_stop()
> using a freed usb_if?
[...]
> This appears to be fixed later in the series by "can: peak_usb: register
> the netdevs only once all channels are set up".

Both are fixed by that patch, as noted.

Thanks!

Stéphane
