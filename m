Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693629;
	b=o+xc67U3p33biiX6oMUsQtYrtoz1t/ZXfdajo9FEAcw7GMF4bztR1V9Z71kro1SkMwyn
	 wqU9Mgy18jyBahEd5gVl/RIbcibOhzKPehdSlwey1cEJ24cwIoiqyztLeyfM3ECfHNZzj
	 Cnxdt5ZIDv08IqxChUk81M3jFiqH0PWgQTmOub36SaTIgH9aymtVwoLRyOrXd2OImTu6E
	 ipyVkLxx6agmpIA0OvMmbQRxIObN8PcbW54TQQa8QxW+cDW+dKuSIC38OXB54Qh9zXp4Z
	 +4EJlQmLDuMXMLiB5lGATWs5vgCsxmy3cQvZuMZNkF6iS9WN0TdmV5/pJ90cZGIpjRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NH2/bMz4jq+JMtQKkhPkMTXnH12CuUWc2Qp3SMKpJfo=;
	b=Ij+e+aX+DeUc2l2PNczkqs6kfMp+NH7XfbDKVQI84XW9urQqmHapw4Y7herNQTL2FUSb
	 PnfT9SRtrIRbxkgXbzEhPuUIBEJFTVFT6b10d/0D7nziM3Ipbky36ROCQ4pnGTq2soYS4
	 I5fkC1BAdg3uOKz7n028V5FF0tkqm3QXApHnOnsnPdxw+PPMp2RFFWuzRCm2i8ZiEtlZY
	 wv8VHxGGI0TKSif6/2bPGJHNE/7B59f7sgnXK0F57WzyUvkWLLS9MAswV6wPIRvkmiink
	 BO1Asfyfaznxcjzl18CJtbOOWazBXUMGPngIT+hrz3Q0aIyVX3YDK46wAKSoZ4UEzHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVkya2dp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AA3606A31F
	for <linux-can@vger.kernel.org>; Thu, 31 Dec 2026 05:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVkya2dp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D5DE1F000DA;
	Thu, 31 Dec 2026 05:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798693628;
	bh=NH2/bMz4jq+JMtQKkhPkMTXnH12CuUWc2Qp3SMKpJfo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IVkya2dpS+01bTdMKWGW+lpF7l5TGpX3kRIt3M86M3hY+kk6m4s/6ro/ro6RbvENI
	 /0cGzdrFd8jCRsRFdhu65UWFerAL5woWKxcMji83fGy2m34yXl0zOXa8TPeB0hv/5X
	 LY2a9nuTXRs7yMZu5UA/qmYUrlNIPq1qMAECImCDRbfJiR4fH7hoc1ikaS2jNGcyst
	 mlpaxzl8MagLtlm7h+bShNnGMFz5pJJTxDC58Pkrp2IShN/m7IyDAVbaelY7Yr9ijC
	 3hSj65GJaKnvdYrINlarcntEEKiWLcXL9BixOybTv08VwItCQNSFI9TzJpQBCOPY/F
	 muOLstMkcvu0w==
Message-ID: <sashiko-outbox-293602@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] can: slcan: handle negative return from
 tty->ops->write()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261231045657.534878-1-congnt264@gmail.com>
References: <20261231045657.534878-1-congnt264@gmail.com>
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
Date: Thu, 31 Dec 2026 05:07:08 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] can: slcan: queued tx_work misinterprets xleft=3D0 error reset
  as TX completion
- [Medium] can: slcan: tx_bytes incremented before tty->ops->write()
  failure
- [Low] can: slcan: skb_tx_timestamp() called when slcan_encaps() write
  fails
- [Low] can: slcan: data race on dev->stats.tx_errors between TX and RX
  error paths
--

commit a5f9f3a44986d80f19c1bac38a7a48b884a7c4f1
Author: Cong Nguyen <congnt264@gmail.com>

can: slcan: handle negative return from tty->ops->write()

This patch checks for negative return values from sl->tty->ops->write() in
slcan_encaps(), slcan_transmit(), and slcan_transmit_cmd() to avoid
corrupting sl->xleft and sl->xhead on write errors.

> diff --git a/drivers/net/can/slcan/slcan-core.c b/drivers/net/can/slcan/s=
lcan-core.c
> index c9414faafe664..a0bbb7203886e 100644
> --- a/drivers/net/can/slcan/slcan-core.c
> +++ b/drivers/net/can/slcan/slcan-core.c
> @@ -547,6 +547,13 @@ static void slcan_encaps(struct slcan *sl, struct ca=
n_frame *cf)
>  	 */
>  	set_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
>  	actual =3D sl->tty->ops->write(sl->tty, sl->xbuff, pos - sl->xbuff);
> +	if (actual < 0) {
> +		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
> +		sl->xleft =3D 0;
> +		sl->dev->stats.tx_errors++;
> +		netif_wake_queue(sl->dev);
> +		return;
> +	}
>  	sl->xleft =3D (pos - sl->xbuff) - actual;
>  	sl->xhead =3D sl->xbuff + actual;
>  }

[Severity: Medium]
Should stats.tx_bytes only be updated after the write succeeds?

slcan_encaps() adds cf->len to sl->dev->stats.tx_bytes before calling
sl->tty->ops->write().  When actual < 0 here (or during a continuation write
in slcan_transmit()), the frame is counted in stats.tx_errors and not in
stats.tx_packets, yet stats.tx_bytes stays inflated.  Deferring the tx_bytes
update until TX completion in slcan_transmit() would keep the counters
consistent.

[Severity: Low]
Does slcan_netdev_xmit() still emit a software TX timestamp when
slcan_encaps() fails here?

Because slcan_encaps() returns void, slcan_netdev_xmit() always falls
through to skb_tx_timestamp(skb), delivering a spurious timestamp to sockets
that enabled TX timestamping even though the TTY write failed.  Returning
the error from slcan_encaps() and jumping to out in slcan_netdev_xmit()
would skip skb_tx_timestamp().

[Severity: Low]
Can incrementing sl->dev->stats.tx_errors here (and in slcan_transmit())
race with slcan_bump_err()?

Previously dev->stats.tx_errors was only updated in slcan_bump_err() from
the TTY receive path, which does not hold sl->lock.  Adding non-atomic
increments in TX and workqueue contexts introduces a data race and can lose
updates when RX and TX errors happen concurrently.

> @@ -585,6 +592,18 @@ static void slcan_transmit(struct work_struct *work)
>  	}
> =20
>  	actual =3D sl->tty->ops->write(sl->tty, sl->xhead, sl->xleft);
> +	if (actual < 0) {
> +		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
> +		sl->xleft =3D 0;
> +		if (unlikely(test_bit(SLF_XCMD, &sl->flags))) {
> +			spin_unlock_bh(&sl->lock);
> +			return;
> +		}
> +		sl->dev->stats.tx_errors++;
> +		spin_unlock_bh(&sl->lock);
> +		netif_wake_queue(sl->dev);
> +		return;
> +	}
>  	sl->xleft -=3D actual;
>  	sl->xhead +=3D actual;
>  	spin_unlock_bh(&sl->lock);

[Severity: Medium]
Can a queued tx_work mistake this sl->xleft =3D 0 reset for a completed
transfer?

tty_wakeup() (and tty_ldisc_hangup()) test TTY_DO_WRITE_WAKEUP without
holding sl->lock and schedule sl->tx_work.  Clearing TTY_DO_WRITE_WAKEUP on
error does not cancel a work item that was already queued:

CPU0                              CPU1
slcan_transmit()
  spin_lock_bh(&sl->lock)
  ops->write() -> -EIO
                                  tty_wakeup()
                                    test_bit(TTY_DO_WRITE_WAKEUP)
                                    schedule_work(&sl->tx_work)
  clear_bit(TTY_DO_WRITE_WAKEUP)
  sl->xleft =3D 0
  /* SLF_XCMD left set */
  spin_unlock_bh(&sl->lock)

slcan_transmit()  /* re-run */
  spin_lock_bh(&sl->lock)
  if (sl->xleft <=3D 0)
    clear_bit(SLF_XCMD)
    wake_up(&sl->xcmd_wait)  <-- slcan_transmit_cmd() returns 0

When SLF_XCMD is left set, that re-run wakes xcmd_wait and causes
slcan_transmit_cmd() to report success despite the failed write.

The same race affects normal frames in slcan_encaps() and slcan_transmit()
(as well as a failing slcan_transmit_cmd() during slcan_netdev_open()): the
queued tx_work sees sl->xleft <=3D 0 with SLF_XCMD clear, spuriously
increments stats.tx_packets, and calls netif_wake_queue() again.  Gating
slcan_transmit() on an explicit active-transfer state under sl->lock and
recording the command write error before waking xcmd_wait would avoid both
cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231045657.5348=
78-1-congnt264@gmail.com?part=3D1
