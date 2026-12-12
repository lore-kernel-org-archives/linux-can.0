Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095439;
	b=WYSS6yTnqbBykxtMhYoZMjFFUaO09ZQeVrHJAffLl4x0IiAWjJzoFNQEEWx46STurWng
	 vr+mAIyIINH1+HSxkmHRt7o4y4NmvWqojb8dPNcTfZZ7W5o0XK9QwGeNHeyffiaPsWTx+
	 eCbNEb3ZYJKjf4UHLONcFAEf8pcQUvDX7g5KyrSpzeQYg1N9CGH++Cpi5l7+n5vryohzg
	 YsP5ctwPWg+EvfdizLv1/xkr5IeVD65VXmfwy5EPszVMkSzwvQbk/5zszhyAA/re3Tgsf
	 41mnaZZ27SPxETQU9xz9Ekr0TMuUjpKbWgN15jPMDP2w9XKx79mlP/Ch5K+5sFFLUYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EwLhs9mWCKbzNRCr8gJ4aldwpGejtKWWz8d+lRtiR5s=;
	b=wo2YFs1BKFU8hs3tbzBiGh8wNpn5qH6Jv/Zig5Z8MHk7bflqHCRUxxdLhfj2GXNbnYqM
	 6OhVrN/gCE5Ya6L60Rz29di3mP6Pv44LUNG3hMsKaXVE6AwNOo1iB46NOQ2zcpFEOBHS0
	 eG3Kcs38HmaFeAjkmwDgvdAZIbDgUIxW2+7tdPQyu/XcmXR48RrKRrzSFVwESeCKCifM6
	 FZx7WikylaB9s8+PfEhQ61jnsK0iatvLtraU8fYmPvKRibpayt6sGVnXKT0ncTFlsaUbM
	 gTKg+t9zRz06fjAsir5LN0nH0oFJRWBxH9BbPtmLzmc6YJI6SQ9tcwdFtNWsYbs2I2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jk8350iX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17519606A31A
	for <linux-can@vger.kernel.org>; Sat, 12 Dec 2026 17:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jk8350iX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 743741F00936;
	Sat, 12 Dec 2026 17:10:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797095438;
	bh=EwLhs9mWCKbzNRCr8gJ4aldwpGejtKWWz8d+lRtiR5s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jk8350iXGwO++SZipSSfZ/p0FeLd1ixbaVyVlkevU5hL8GJkTmvOAyLp6Az+1c0SL
	 dDfwUeOTAehTlEH6xAuPOzVMRONWvMiU4hgr7/YlQpZRKeC2i+TIPjvkiVqPS84Bxi
	 fXkbbq47VXPH9KvaLUZGzI2toYKMh3Gz+Ik4qqvF9MeTihODVZX3Io+o8D8IPD3gPh
	 +ynCufzb647gRApO73PpYjlZNLyLRrhDTTEC7wlM2nSgvaOaOpOkkHeFtErW26P8ED
	 YURliWBBXIxRFv6M2VBf2fr/do9Ae4rCZU1S9dS750Z+VPH0kXLNeT0Eb/NPEaLJdu
	 In17tG8G6IAhQ==
Message-ID: <sashiko-outbox-265816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [can-next v2] can: bcm: add TX_TIMER_FORWARD for phase stable
 cyclic transmissions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Hartkopp" <socketcan@hartkopp.net>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261212165633.74382-1-socketcan@hartkopp.net>
References: <20261212165633.74382-1-socketcan@hartkopp.net>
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
Date: Sat, 12 Dec 2026 17:10:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: bcm: unmarked op->flags |=3D TX_ANNOUNCE races with
  bcm_proc_show()
--

commit c432567e1357b3bef661b9c650728c29efaeda00
Author: Oliver Hartkopp <socketcan@hartkopp.net>

can: bcm: add TX_TIMER_FORWARD for phase stable cyclic transmissions

This commit adds the TX_TIMER_FORWARD flag for BCM TX_SETUP operations so
cyclic transmission timers advance from the previous expiry with
hrtimer_forward_now() instead of the current time, and marks those
operations with "fwd" in /proc/net/can-bcm/.

> diff --git a/net/can/bcm.c b/net/can/bcm.c
> index f3d93a203071d..39a767839d51d 100644
> --- a/net/can/bcm.c
> +++ b/net/can/bcm.c

[ ... ]

> @@ -1141,7 +1166,8 @@ static int bcm_tx_setup(struct bcm_msg_head *msg_he=
ad, struct msghdr *msg,
>  		/* update CAN frames content */
>  		memcpy(op->frames, new_frames, msg_head->nframes * op->cfsiz);
> =20
> -		op->flags =3D msg_head->flags;
> +		/* lockless reader in bcm_proc_show() */
> +		WRITE_ONCE(op->flags, msg_head->flags);
> =20
>  		if (op->nframes !=3D msg_head->nframes ||
>  		    op->flags & TX_RESET_MULTI_IDX) {

[Severity: Low]
Does the later op->flags |=3D TX_ANNOUNCE in bcm_tx_setup() also need
WRITE_ONCE()?

When updating an already-published tx_op with STARTTIMER set,
bcm_tx_setup() modifies op->flags again outside bcm_tx_lock:

net/can/bcm.c:bcm_tx_setup() {
    ...
	if (op->flags & STARTTIMER) {
		hrtimer_cancel(&op->timer);
		/* spec: send CAN frame when starting timer */
		op->flags |=3D TX_ANNOUNCE;
	}
    ...
}

Because hrtimer_cancel() does not exclude concurrent procfs readers, this
plain compound write races with READ_ONCE(op->flags) in bcm_proc_show()
and can trigger a KCSAN data race warning.  Using WRITE_ONCE(op->flags,
op->flags | TX_ANNOUNCE) there would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212165633.7438=
2-1-socketcan@hartkopp.net?part=3D1
