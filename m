Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516805;
	b=Ow5cyulSypF2MX0KQG9r4hDqF48AuzkPhQsGRjDXxB4qMU4hK38lCrX6mZJN3USwO4Nw
	 uozoh3BtHoMoR7ZwNnsZ8D1wQ5F+EYScCP2G7mMHPWAle1TcvFp3D9bV0b6WLek5L/MUC
	 acjSSKKhHJP0P5vrm60wEHxzieVpJyLtZRCK1PUxiiFKEgEaW1dJcJbRmzw6QrM0lN8XW
	 zd7jP1jrufLCa5CotouMLpPqSj2PtkmvPclSok5lXYKVuA+Hf/7yODGv08FjBmCVb0qFJ
	 OXAuohngDW6t5hvUcpMwgFA1ffGTRY31+9+ElpRIxVuq/4oTMoEPPmXxgkmy8JL25BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N7M/XAXZW8AZrW8aEw43Zkfo05Jp0wkngir6boTUIc4=;
	b=sWFgN+1uP5uRevIERh3GbaSNSzXe8o3pjAq0WAVaCkiM6YF0JdzvdoUvjJGsoHEx8Mrg
	 r9UDQUo54CyraDzpv+YTbLVW+5F8t7dv+oSrD2mMcj1AKNJw+mWYDdPq+AW+8EV/Uedp+
	 Vohq7xxFMu1DKqzPg2xfXQVneTRc4uLQN7JOD3PnZw2rBiq9WtwEl0x/rAdVV5DrzGqge
	 WD5GBPgIuD0C8FOE7GhVuD1vVc+hORQRV1+xvWSDv0G3ZQEbubiD6OvttTKDF47KBm3Tj
	 bPK26QrZZy216wOWyXLJ2FqOn2/xCAZNnfXMpXGDKM6jwS3576eH2OlgRrbo0TV6uSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a8OcmQA/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6E1606A31D
	for <linux-can@vger.kernel.org>; Thu, 17 Dec 2026 14:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8OcmQA/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA59D1F00936;
	Thu, 17 Dec 2026 14:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516804;
	bh=N7M/XAXZW8AZrW8aEw43Zkfo05Jp0wkngir6boTUIc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a8OcmQA/688HOR/qN/GO7iSH0g47BfmVDw2WZMPc5PMQZ6MY3wilmv3jZQvjWeixY
	 6wUoO8v0MgRk2mjlEw2SDg6mUJLR9o8ZpCxl22QnwQEiDkIbJtWiTtqsfTN1MZL3Ip
	 loXMlOXeaA9XKrx0J9of+Z2xHqFVDEoc9lmGHJW90ooOJoSLHXqI519+y4GkmONkyp
	 HWUTCsDIJwgT8IDJvFs0bYfPmcWxXFFe9HxvWzEMgzKP9qyXKBB6QrV3VoyxMpR+GU
	 lk3QMcjb9ltCN9ywkROuAFPjYehPc2Cii8cLNHyBGDqqPY3243oq/iJpVkfH/JLF8A
	 2wyI8RmEBJtnQ==
Message-ID: <sashiko-outbox-275456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 07/15] can: peak_usb: reject records for unset
 channels in PCAN-USB Pro
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3TDqXBoYW5lIEdyb3NqZWFu?= <s.grosjean@peak-system.fr>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261217-canfd_check_channel_idx-v12-7-adc1da3ca7b8@peak-system.fr>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr>
 <20261217-canfd_check_channel_idx-v12-7-adc1da3ca7b8@peak-system.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:13:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: peak_usb: commit message misstates series ordering of prior
  fix
--

commit 4ebcdea1d13a5156e380de422dafc82141469600
Author: St=C3=A9phane Grosjean <s.grosjean@peak-system.fr>

can: peak_usb: reject records for unset channels in PCAN-USB Pro

This commit rejects incoming PCAN-USB Pro CAN and error records whose
channel slot in usb_if->dev[] is NULL, publishes channel slots with
smp_store_release(), reads them with READ_ONCE(), and clears the slot in
pcan_usb_pro_free().

Link: https://lore.kernel.org/r/179713761751.3133.331873182762176585@kernel=
.org
Link: https://lore.kernel.org/r/179748354507.3144.3195060162573549284@kerne=
l.org

> them back from a kernel thread. "harden channel handling in PCAN-USB
> FD", later in this series, closes it by stopping the RX URBs of all the
> channels before dev_free().
>
> "register the netdevs only once all channels are set up", later in this
> series, closes the probe window itself: the netdevs are then registered
> (and so can be opened) only after every channel has been set up, and
> peak_usb_disconnect() poisons the RX URBs of all the channels before
> dev_free() clears any slot. A record for an empty slot can then only
> come from a misbehaving device, and dropping the rest of such a buffer
> is what the decoders already do for any other invalid record. The
> PCAN-USB FD decoders handle an empty slot the same way since "harden
> channel handling in PCAN-USB FD".

[Severity: Low]
Should these two paragraphs reflect that commit "can: peak_usb: harden
channel handling in PCAN-USB FD" was applied earlier in this series
rather than later?

That earlier commit already calls peak_usb_stop_rx() before dev_free() in
both peak_usb_create_dev() and peak_usb_disconnect().  This contradicts
both "later in this series" in the first paragraph and attributing the
disconnect RX poisoning to the later netdev registration patch.

Since this commit carries Cc: stable@vger.kernel.org and discusses
backport dependencies, updating the wording would clarify which companion
commit is a prerequisite rather than a follow-up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-canfd_chec=
k_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr?part=3D7
