Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391594;
	b=mRolH+zU6nZuSx0z6bfkUNka1ZbtQWZheE44pelopOVJpaD0ztmVhthsqKsELYJrYNFD
	 phvaWWlAH9z3Y6jKKvJ0EmRn9WHJc3NyJ3bctROcO4GEHKpoJZ84hZp1IUos1jsS0mfQ9
	 mUbmWfUBYEwbrK3RnzKCu4wZ9i0Y2LQ03wq6FYCNTkOsS28YclatYyNGd6+HYX0gqCzj+
	 tcMhPFwm6A47jzaGa+flBLjJHvZUvFzkCabFnrYDeH5LjJuRqR8+SxZWOTnbN4IfrDSQr
	 FRN5/P+OivMQjl7DLK3LssJ62WYzm7bbhpCNSyA1HxKBYQ62O4DSD+Y7ULRDDGe7X0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PO3FJUN4t2XhmzLrrpe1GuwzTl+eXVFxpneHfTwGooA=;
	b=XPXxCzff6GibBGRmilT3zhK3EezduC2AhcHh5eSCc/qrv2Wpsck09YQYA+A25JIREgfA
	 FpB/NZdXjVDdXqK6T/kyW1zLf2FZlPeq3MUCgRyMGZSINEhX+tjs4tDAezSUo8fwfVV/q
	 nTw3yyL2eJizoB4JDVuqIhs55x8rfh0kC/ZXGRsHF72Hsxn3eOVJ694HJEjp69bOz9Xtz
	 uMp/phiLcZ0O8xhJePtRzm6Q1cG0DSh9nvryCMMDJx+Up9UUsBlACeZzjIFjaOalrLfsf
	 87LpeeX+kDLJWS3a1k1zdC0a5Yu8/dEBwzeoufi+5MLUzdCay5iWUp7hynKZ4jtbptA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0oW8OgM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21D7606A31D
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 03:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0oW8OgM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827221F00936;
	Wed, 16 Dec 2026 03:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391593;
	bh=PO3FJUN4t2XhmzLrrpe1GuwzTl+eXVFxpneHfTwGooA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i0oW8OgM8CEASgZxyrjff1cW5/aFUUXFKUAM4gGINxb9cqOEQRl96jz3qtQ9uArm4
	 m9Y8In9Cl/YcT7u4bV4k5oI1vqJpegEsnKx5tlxI6GflZe/XMWXqQFAqAjadvqpUEb
	 FVG0Gtd6ZaJbJOjMao6+/xeHjp0dIYuEPhkE31E3bxgk2elrD/5i3UlC0lookFOxkW
	 ix3IHA4y4eOzWmmXVTBde1ZK1cpYSvSInRdTsfiF08qdTebvWnRO+D7xR8TfygOhSC
	 VZp4Z8hhg74K/JCVuEvpozmzWjwje2HkZqycq4GtWe1RgEsz3ZJ7dVNaW1csQ7xj6J
	 5kSCz2dihrjTw==
Message-ID: <sashiko-outbox-271973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND net v10 10/10] can: rockchip_canfd: serialize
 timecounter timestamp conversion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunhao Lu" <1579567540@qq.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-10-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2@qq.com>
 <20261216-rockchip-canfd-restart-close-v10-10-5343c16241a2@qq.com>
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
Date: Wed, 16 Dec 2026 03:26:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: rockchip_canfd: per-frame spinlock in
  rkcanfd_skb_set_timestamp()
--

commit 23e0a4228c2773849ba0d8eaf4eac596de12e231
Author: Cunhao Lu <1579567540@qq.com>

can: rockchip_canfd: serialize timecounter timestamp conversion

This patch acquires priv->timestamp_lock around timecounter_cyc2time()
in rkcanfd_skb_set_timestamp() to serialize hardware timestamp
conversion against concurrent timecounter updates.

> diff --git a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c b/driver=
s/net/can/rockchip/rockchip_canfd-timestamp.c
> index 7c7b95343aa8b..76d522ee972e7 100644
> --- a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
> +++ b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
> @@ -15,13 +15,16 @@ static u64 rkcanfd_timestamp_read(struct cyclecounter=
 *cc)
>  	return rkcanfd_get_timestamp(priv);
>  }
> =20
> -void rkcanfd_skb_set_timestamp(const struct rkcanfd_priv *priv,
> +void rkcanfd_skb_set_timestamp(struct rkcanfd_priv *priv,
>  			       struct sk_buff *skb, const u32 timestamp)
>  {
>  	struct skb_shared_hwtstamps *hwtstamps =3D skb_hwtstamps(skb);
> +	unsigned long flags;
>  	u64 ns;
> =20
> +	spin_lock_irqsave(&priv->timestamp_lock, flags);
>  	ns =3D timecounter_cyc2time(&priv->tc, timestamp);
> +	spin_unlock_irqrestore(&priv->timestamp_lock, flags);
> =20
>  	hwtstamps->hwtstamp =3D ns_to_ktime(ns);
>  }

[Severity: Medium]
Does taking priv->timestamp_lock here add avoidable per-frame overhead
on the hardirq hot path?

rkcanfd_skb_set_timestamp() runs for every received frame in
rkcanfd_handle_rx_int_one() and every TX completion in
rkcanfd_handle_tx_done_one(), while priv->tc is only updated by
rkcanfd_timestamp_work() and start/stop.

In struct rkcanfd_priv, timestamp_lock shares a cacheline with tx_lock,
regs, tx_head, and tx_tail, so dirtying it on every RX frame bounces the
TX cacheline against concurrent rkcanfd_start_xmit() CPUs.

In addition, rkcanfd_timestamp_work() holds timestamp_lock across
timecounter_read(), which reads RKCANFD_REG_TIMESTAMP and extends
hardirq and tx_lock hold time when rkcanfd_handle_tx_done_one() nests
timestamp_lock inside tx_lock.

Converting timestamp_lock to a seqlock_t with a lockless
read_seqbegin()/read_seqretry() loop in rkcanfd_skb_set_timestamp()
would provide the same tear-free snapshot without per-frame atomic
writes, cacheline bouncing, or tx_lock nesting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-rockchip-c=
anfd-restart-close-v10-0-5343c16241a2@qq.com?part=3D10
