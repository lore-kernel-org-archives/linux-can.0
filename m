Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862009;
	b=d/F+UmXDpyTF/6sSW57criBzZj1JzuwEMqfa8An7ccH+Bonrpi7b3H6/CKfKG/n6+axt
	 kTHh74QtNyHDSlbRUOZtpFdRrgTDozXaN390FN5+T+bB9leXEoiDWmeNp43wRCvgvWBcA
	 hC6N+afruoLWBf8T+eesRvGl6z3BY+4ONTx07I3G0A6AJZr0GAHsrny0QpB93CK5SVrfM
	 7zIWsfan2D8fpIX3YJvQmF/MPyt0TUNafv1NhHVl0yROoK6BTImbj0XHGqO2matj2sC5o
	 X6YVz9zVsDbsL0nu9uNBB6dBpWjUvGPdcUOnnuLHnJ6iRoDHMKv7S3IwWir/qhNQuOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=juIIuJncivdnMLl9nj8zJzxvyiI52ppf8X+l8kU3rxk=;
	b=J3Ep3I07SY1HE552jVgT+uFFp47fGHEpmA9OkekktQrwjsbOppbRqGpPDGxiS8u3mRRC
	 U6DR6hJ8Cv55kaXQ+hA+6ZR5hqmVCJE/qiW3ooTrilx8UktQX3xNLquN18kxEQGCezmGF
	 dpOt++E7n7Q7Ig4iBmKKTFbaM+AagZ/VhG2eKZv3ydSBep72WPRHctCfHPMIz04XKYQ/S
	 4XXsK1KFE6PqzKkg7625X9OPR2qMmtlLeZCFFdEw1XpNJU5ZnJO0MLspZKfO3yywsVkRm
	 8VNvRXt7Fhf6U1labN/wU38+A3yaMcqiltbZyjZsPR5mw9egpSXAULdzDI3ZpXTsd0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6mjh8tv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD27606A31A;
	Mon, 21 Dec 2026 14:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6mjh8tv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A16A1F000D9;
	Mon, 21 Dec 2026 14:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862008;
	bh=juIIuJncivdnMLl9nj8zJzxvyiI52ppf8X+l8kU3rxk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L6mjh8tvzNROaVDfS1bReD+1FvKjKEFHl5w+6h9Ty6wsv9jy3KaA0bswEGr5lnVXD
	 icLmVGGyPpdFEPTDmwoTAgitylzley4oOqkUZOFVEd+NXFNvKD14RrZhEh7Td3IIFI
	 BxLEr7VNNBxT9DHfaYBTuty4e8iWODUy7yoo1jd5O7bQ+skxb5NqrkcYROK0a2HuWx
	 5ZrNnQ4mz1itz94hPWi2BN8xWJ6uCb1pKa3UwzvWqsZVOh7wu4nuc6BXE5V5UfPBOQ
	 zIpy2KdO96RfCkdiPBxmpLwK8TyW7yy4Kakbb60T0uph3flI3scFs0xIp0X0hHzI/g
	 7OSSTRpPOjroA==
Message-ID: <sashiko-outbox-281772@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 5/6] can: flexcan: add FLEXCAN_QUIRK_IRQ_BERR quirk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261221-flexcan-s32-v8-5-8c9c843df9ea@pengutronix.de>
References: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de>
 <20261221-flexcan-s32-v8-5-8c9c843df9ea@pengutronix.de>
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
Date: Mon, 21 Dec 2026 14:06:47 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] can: flexcan: flexcan_irq_esr() clears ESR1 bus error bits
  before handling
- [High] can: flexcan: concurrent multi-IRQ corruption of offload
  skb_irq_queue
- [Medium] can: flexcan: error-state recovery stalls on
  FLEXCAN_QUIRK_IRQ_BERR
- [Low] can: flexcan: concurrent unsynchronized dev->stats error
  increments
- [Low] can: flexcan: flexcan_irq_esr() can skip rx-offload flush on
  state change
--

commit 761da6a41ed17a6505145e75522334d2a34472d2
Author: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

can: flexcan: add FLEXCAN_QUIRK_IRQ_BERR quirk

This commit introduces FLEXCAN_QUIRK_IRQ_BERR and the flexcan_irq_esr()
handler for FlexCAN integrations with a dedicated interrupt line for bus
errors and state changes.

> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/fle=
xcan/flexcan-core.c
> index 3716a208082ea..83db30b8c7599 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c
> @@ -1314,6 +1314,22 @@ static irqreturn_t flexcan_irq_boff(int irq, void =
*dev_id)
>  	return handled;
>  }
> =20
> +/* Combined bus error and state change IRQ handler */
> +static irqreturn_t flexcan_irq_esr(int irq, void *dev_id)
> +{
> +	struct net_device *dev =3D dev_id;
> +	struct flexcan_priv *priv =3D netdev_priv(dev);
> +	irqreturn_t handled;
> +
> +	handled =3D flexcan_do_state(dev);
> +	handled |=3D flexcan_do_berr(dev);

[Severity: High]
Does calling flexcan_do_state() before flexcan_do_berr() clear the hardware
bus error bits before they are inspected?

In FlexCAN hardware, the FLEXCAN_ESR_ERR_BUS bits in regs->esr are
read-to-clear.  flexcan_do_state() reads regs->esr first without handling
them, so the second read in flexcan_do_berr() still sees the write-1-to-cle=
ar
FLEXCAN_ESR_ERR_INT and ACKs the IRQ, but reads FLEXCAN_ESR_ERR_BUS as 0 and
skips flexcan_irq_bus_err().  This breaks CAN_CTRLMODE_BERR_REPORTING on
FLEXCAN_QUIRK_IRQ_BERR platforms, dropping all bus-error frames and error
counter updates.

Reading regs->esr once and passing it to both helpers, or calling
flexcan_do_berr() before flexcan_do_state(), would preserve those bits.

> +
> +	if (handled)
> +		can_rx_offload_irq_finish(&priv->offload);
> +
> +	return handled;
> +}

[Severity: Low]
Can gating can_rx_offload_irq_finish() on handled strand a state-change
error skb in priv->offload.skb_irq_queue?

priv->irq_err is requested with IRQF_SHARED, so flexcan_irq_esr() can run
when another device on the shared line asserts an interrupt while FlexCAN
has no ESR interrupt flags set.  Under FLEXCAN_QUIRK_BROKEN_WERR_STATE or
FLEXCAN_QUIRK_BROKEN_PERR_STATE, flexcan_do_state() still calls
flexcan_irq_state(), which can update priv->can.state and queue a
state-change skb onto skb_irq_queue while returning IRQ_NONE.

Skipping can_rx_offload_irq_finish() leaves that skb stranded until a later
handled interrupt (or dropped on close), and the state-change error frame
will not be regenerated since priv->can.state was already updated.

[ ... ]

> @@ -1902,7 +1918,8 @@ static int flexcan_open(struct net_device *dev)
> =20
>  	can_rx_offload_enable(&priv->offload);
> =20
> -	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_NR_IRQ_3)
> +	if (priv->devtype_data.quirks &
> +			(FLEXCAN_QUIRK_NR_IRQ_3 | FLEXCAN_QUIRK_IRQ_BERR))
>  		err =3D request_irq(dev->irq, flexcan_irq_mb,
>  				  IRQF_SHARED, dev->name, dev);

[Severity: Medium]
Can error-state recovery stall when dev->irq uses flexcan_irq_mb()?

Unlike flexcan_irq(), flexcan_irq_mb() never calls flexcan_do_state().
FlexCAN hardware does not raise interrupts for error-passive transitions or
when error-free traffic decrements error counters back toward active; under
FLEXCAN_QUIRK_BROKEN_PERR_STATE with CAN_CTRLMODE_BERR_REPORTING disabled,
flexcan_do_state() also disables FLEXCAN_CTRL_ERR_MSK upon entering
CAN_STATE_ERROR_PASSIVE.

After entering CAN_STATE_ERROR_WARNING or CAN_STATE_ERROR_PASSIVE, normal
RX/TX frames on dev->irq will not poll ESR state, leaving priv->can.state
stuck until bus-off or interface restart and preventing recovery error
frames from reaching userspace.

[ ... ]

> +	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_IRQ_BERR) {
> +		err =3D request_irq(priv->irq_err,
> +				  flexcan_irq_esr, IRQF_SHARED, dev->name, dev);
> +		if (err)
> +			goto out_free_irq_boff;
> +	}

[Severity: High]
Can flexcan_irq_esr() and flexcan_irq_mb() corrupt priv->offload.skb_irq_qu=
eue
when running concurrently?

Because priv->irq_err and dev->irq are separate IRQ lines, both handlers can
run simultaneously on different CPUs (or preempt each other on PREEMPT_RT).
Both enqueue onto priv->offload.skb_irq_queue locklessly via
__skb_queue_add_sort() or __skb_queue_tail(), and can_rx_offload_irq_finish=
()
only locks offload->skb_queue.lock while splicing skb_irq_queue into
skb_queue:

CPU0                            CPU1
flexcan_irq_mb()                flexcan_irq_esr()
  ...                             ...
  __skb_queue_add_sort()          can_rx_offload_irq_finish()
    walk skb_irq_queue (pos)        lock(skb_queue.lock)
                                    splice skb_irq_queue -> skb_queue
                                    unlock(skb_queue.lock)
                                    napi_schedule()
                                      ...
                                      netif_receive_skb(pos)
    access pos->cb / link pos   <-- use-after-free

Concurrent producers can also corrupt skb_irq_queue list pointers or walk
into offload->skb_queue without matching the sentinel, causing out-of-bounds
reads or crashes under simultaneous mailbox traffic and bus/state errors.

[Severity: Low]
Is there a data race on dev->stats.rx_errors and dev->stats.rx_fifo_errors
between flexcan_irq_esr() and flexcan_irq_mb()?

With both IRQ lines executing concurrently, flexcan_irq_esr() increments
dev->stats.rx_errors and dev->stats.rx_fifo_errors in flexcan_irq_bus_err()
and flexcan_irq_state(), while flexcan_irq_mb() performs unlocked increments
on the same counters in flexcan_mailbox_read() and
can_rx_offload_offload_one().  This can drop error counter increments during
simultaneous mailbox and bus/state errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-flexcan-s3=
2-v8-0-8c9c843df9ea@pengutronix.de?part=3D5
