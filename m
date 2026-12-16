Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392009;
	b=tc+U0soZmEK9qhGL2oqO9P+233uETq35bBiyTaTSZ5xekEF5HtMZoYFxioISO1bFy6oL
	 38uqrC1zHU35hGrdvAjG2PMhMoqkE/Q8lVIGlC+L8vssvOBjsPr8WGATuogR/6+8B78yA
	 gkB7i3TSVW2okYKpilBcEbVbFLIT1KXH9Voom71hSEnpEZCVno8sWkCyuSCtlgbkq7r/E
	 In+7VWdiai2j//H67qzOVvaRpQ27P5ueHVy50D1XLNlxiqC69R5gR4sHwbgWrP6J9ecLG
	 HzAoY5FZMuJONyX1eg/3oEkw+UQzb3sVOkaNdXxUtKYEcESJ7qnv8FFP2Jci5na0O1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=83DMJt6cXgeJqWgBCLDgOwA2bO8S7QiBDdCmQVxkPuY=;
	b=VYYDexIs8kS5ZvegU4m5c+NFdxSI0fBYJOtPN69lU/qbZDKE+Nsx0t+kLS63S9J2ROs+
	 mRW0ooZjfd+5psx8qqezDirVqD4Msv9QpGW2aZcXqev0n4XD9QTry+ahQtHgMxPRCBQN0
	 hA66fsi27M3iM/8hm+SbugbO5bBPn0EbeENnVzd7CabHSwaJFnVOZJZbEmSuUpsvRot9F
	 m2uG7t8YxAPluyOL2z+VaUtdbrlkL3Uf67P1BOwPCSdNXn1RO9lhcAA3BGxvTXcDto74V
	 iSJXJywF2nFJEzt5u45Kmwt98ixU+oR86YfXpxLBQCUTb6W0QM3Qsip7KGcsTZ3a2mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LNoqu/8Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D18606A31D
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 03:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNoqu/8Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64B51F00936;
	Wed, 16 Dec 2026 03:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392008;
	bh=83DMJt6cXgeJqWgBCLDgOwA2bO8S7QiBDdCmQVxkPuY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LNoqu/8YpBwNyTPq25IaQ+D9cVeB0xmGwsgr6PLzk+lIPLPpzh04py9cLZYwySqE8
	 utSKV9nTU/V5O+rKarVE09ZiYaaAi4MPCI7xatznJlGvSvwMDBepeI0AczFTu2t0a5
	 EKOhDZXNFuZwUXQMTnvSdv5Ga/82+hpt2cS/n0nwrNZP6K3p5FvLsA6jN+505KA3Y4
	 cpyfvvs2sFu6Ehas55QTZC/7zVvNlYDITTq+t5XhIHgD61V7kqj+rUvCRpdUYWkOie
	 NelxKWJawohuzXs+NencZMRdbuNo33ssBwY7vvFQx6giAxiUff/36c5FvUp4GfpFDB
	 Q9yd1/JSTm3dQ==
Message-ID: <sashiko-outbox-271984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND net v10 08/10] can: rockchip_canfd: retry the
 outstanding TX buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunhao Lu" <1579567540@qq.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-8-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2@qq.com>
 <20261216-rockchip-canfd-restart-close-v10-8-5343c16241a2@qq.com>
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
Date: Wed, 16 Dec 2026 03:33:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] can: rockchip_canfd: unconditional 1-jiffy TX stall on every
  Erratum 6 retry
- [Low] can: rockchip_canfd: unbounded 1-jiffy polling in
  rkcanfd_tx_retry_work()
--

commit e9dff743fbf2e771ff62914fe4ae2898b63b51f7
Author: Cunhao Lu <1579567540@qq.com>

can: rockchip_canfd: retry the outstanding TX buffer

This commit switches rkcanfd_xmit_retry() from tx_head to tx_tail and
blocks new TX submissions until a delayed worker observes that both TX
request bits have cleared.  It also stops and drains the retry worker on
bus-off, restart, and device close.

> diff --git a/drivers/net/can/rockchip/rockchip_canfd-tx.c b/drivers/net/c=
an/rockchip/rockchip_canfd-tx.c
> index 7e3f478422e0e..745029c23645e 100644
> --- a/drivers/net/can/rockchip/rockchip_canfd-tx.c
> +++ b/drivers/net/can/rockchip/rockchip_canfd-tx.c

[ ... ]

> +static void rkcanfd_tx_retry_work(struct work_struct *work)
> +{
> +	struct rkcanfd_priv *priv =3D container_of(to_delayed_work(work),
> +						 struct rkcanfd_priv, tx_retry_work);
> +	const u32 tx_req =3D RKCANFD_REG_CMD_TX0_REQ | RKCANFD_REG_CMD_TX1_REQ;
> +	unsigned long flags;
> +	u32 reg_cmd;
> +
> +	spin_lock_irqsave(&priv->tx_lock, flags);
> +	if (!priv->tx_retry_enabled || !priv->tx_retry_pending)
> +		goto out_unlock;
> +
> +	reg_cmd =3D rkcanfd_read(priv, RKCANFD_REG_CMD);
> +
> +	if (reg_cmd & tx_req) {
> +		schedule_delayed_work(&priv->tx_retry_work, 1);
> +		goto out_unlock;
> +	}

[Severity: Low]
Can rkcanfd_tx_retry_work() poll every jiffy indefinitely if the bus loses
its acknowledging peer after a retry?

rkcanfd_chip_start() enables RKCANFD_REG_MODE_AUTO_RETX_MODE, so an
unacknowledged frame stays in error-passive state without entering bus-off.
While either TX request bit remains set, this worker reschedules itself eve=
ry
jiffy with no backoff or limit until the interface is stopped or restarted.

[ ... ]

> @@ -63,12 +129,19 @@ static void rkcanfd_start_xmit_write_cmd(const struc=
t rkcanfd_priv *priv,
> =20
>  void rkcanfd_xmit_retry(struct rkcanfd_priv *priv)
>  {
> -	const unsigned int tx_head =3D rkcanfd_get_tx_head(priv);
> -	const u32 reg_cmd =3D RKCANFD_REG_CMD_TX_REQ(tx_head);
> +	const unsigned int tx_tail =3D rkcanfd_get_tx_tail(priv);
> +	const u32 reg_cmd =3D RKCANFD_REG_CMD_TX_REQ(tx_tail);
> =20
>  	lockdep_assert_held(&priv->tx_lock);
> =20
> +	if (!priv->tx_retry_enabled)
> +		return;
> +
> +	priv->tx_retry_pending =3D true;
> +	netif_stop_queue(priv->ndev);
> +
>  	rkcanfd_start_xmit_write_cmd(priv, reg_cmd);
> +	schedule_delayed_work(&priv->tx_retry_work, 1);
>  }

[Severity: Low]
Does every erratum 6 retry now stall TX for at least a full jiffy?

rkcanfd_get_effective_tx_free() returns 0 whenever tx_retry_pending is set,
and rkcanfd_rxstx_filter() never clears tx_retry_pending when the retried
frame's echo arrives.  As a result, netif_subqueue_completed_wake() cannot
wake the queue in IRQ context, and TX waits for rkcanfd_tx_retry_work().

Checking RKCANFD_REG_CMD under tx_lock in rkcanfd_rxstx_filter() when
tx_retry_pending is set could clear the flag opportunistically and leave
tx_retry_work as a fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-rockchip-c=
anfd-restart-close-v10-0-5343c16241a2@qq.com?part=3D8
