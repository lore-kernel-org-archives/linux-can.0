Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997295;
	b=U4eYvYAuOjPZSB4zxN3Q89t/sjaxaTC2vvWj/onOdhVBMbLvdA5HvVu5i8NTvAwIpAyd
	 v4NVwk6YXEzjz5c+e1GvLiR/ZmoIGb1XQ3XL7uqYo4uXLP89PqCPC+AtfoXLB1BEJv5JW
	 g8BAWV10pBECCE73cGyN0MojRe30UEy2p9GA+uqgeR3EuCN9ES5Zv1eZ0HLqhDpHihBqy
	 dA/hVSXb2TsgI5qNo0TyG20HWVg2rCsU/oy7UEEQ9AqSwgniEChDoVXqstIBecsgYv3cE
	 OGgFT+AAYSYbuqInO/6lAHEjw3cfmEQMYZ9aQiSIG96a/DD/wPwytIe6UBeyLdfPB5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997295;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Pc2qinlXvBrrj8l6jISYJmqMAn0UXcS1ChQP9yF1vP0=;
	b=2+kbXaU6OwMi5DnLNorFJrVk7nOnta3GPdyugAPhn1YCKv7+b83l6lrMOUn7lKUMgXXj
	 3ZWcTlOSe8taR+SC1bWuFoR4pKFQqliL91nEsH3MgLZCII0HIyptnrHKQmnblYS5sVYCx
	 IvsyCvOKj+fLEQc4L1jFT+XgpScTTcwOBDeDSaXViKosX7C2FOj5j+RtyOOxE6jRd6XiK
	 RjawrLQaVoPHj1seoulYgDxZtinzf4jygxvngflg1dCG/Mt02U/U4LnlefzrWI/SeuWgu
	 lQIEf8AdmCmEDEdiMLCphxgT+NJDBWd8jT0VLVo39kqbLPDEkB04z41a/SsUiswhNGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2SdAoh7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7187606A31A;
	Wed, 23 Dec 2026 03:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2SdAoh7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76B0F1F000D9;
	Wed, 23 Dec 2026 03:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997295;
	bh=Pc2qinlXvBrrj8l6jISYJmqMAn0UXcS1ChQP9yF1vP0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q2SdAoh7zcE/dmf1Sw+bntN1jY+DWp89zKUJr3sVw+eJUfAJ+RmU3tZoYgw0m9lN1
	 GUFZxOMwdyvU8ULdYn8u5dcOXLm2CjdkpnbuNGqHjyvSGkmQv2WzUNB+Iw7hiJE0F4
	 QwXIW0v2qYeCZDacMQAOyeKwNj02+4ojyvYnAhX+RvWRnrbF0NICJwAlK+xomsREW2
	 7fQk/UZhjGCtyVWo+8K47NMQgppM6G+Kp/Hc4K8kn4vEmRJBeAW5LRDOxnRz5OwR35
	 mXkZVHh1oLj4iBTdz1CyH3J556ukE/2cY0t1FRoEsuHSZlqXbTBytJWWFP6VDQaTqA
	 TbSbJhvWGRnNg==
Subject: Re: [PATCH v8 1/6] can: flexcan: use dedicated IRQ handlers for
 multi-IRQ platforms
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, pengshun2007@gmail.com, angelo@kernel-space.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 kernel@pengutronix.de, linux-can@vger.kernel.org, devicetree@vger.kernel.org,
 ciprianmarian.costea@oss.nxp.com, haibo.chen@nxp.com, eballetb@redhat.com,
 andra.ilie@nxp.com, larisa.grigore@nxp.com, conor.dooley@microchip.com,
 kuba@kernel.org
Date: Wed, 23 Dec 2026 03:41:34 +0000
Message-ID: <179799729402.3130.7962609592565151960@kernel.org>
In-Reply-To: <20261221-flexcan-s32-v8-1-8c9c843df9ea@pengutronix.de>
References: <20261221-flexcan-s32-v8-1-8c9c843df9ea@pengutronix.de>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The split handlers still run concurrently on separate IRQ lines,
  and all of them write to offload->skb_irq_queue without a lock that…
- [Medium] The combined handler flexcan_irq() now reads FlexCAN ESR1
  twice per interrupt, which loses bus-error details.
- [Medium] flexcan_irq_berr() is described as 'bus-error-only', but it
  calls flexcan_do_state() whenever FLEXCAN_QUIRK_BROKEN_PERR_STATE is…
- [Medium] On multi-IRQ platforms with FLEXCAN_QUIRK_BROKEN_PERR_STATE,
  the error state is no longer re-read on mailbox interrupts, so…

--

can: flexcan: use dedicated IRQ handlers for multi-IRQ platforms

This commit splits flexcan_irq() into three helpers: flexcan_do_mb(),
flexcan_do_state() and flexcan_do_berr(). It registers dedicated
handlers (flexcan_irq_mb(), flexcan_irq_boff() and flexcan_irq_berr())
on the separate IRQ lines of S32G2 and MCF5441X. The combined
flexcan_irq() is kept for single-IRQ platforms and now calls the three
helpers in sequence.

> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
> index ee737d8bf5c67..11045496fcdc6 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c

[ ... ]

> @@ -1142,25 +1140,57 @@ static irqreturn_t flexcan_irq(int irq, void *dev_id)
>  		netif_wake_queue(dev);
>  	}
>  
> +	return handled;
> +}
> +
> +/* Process bus error events */
> +static irqreturn_t flexcan_do_berr(struct net_device *dev)
> +{
> +	struct flexcan_priv *priv = netdev_priv(dev);
> +	struct flexcan_regs __iomem *regs = priv->regs;
> +	irqreturn_t handled = IRQ_NONE;
> +	u32 reg_esr;
> +
>  	reg_esr = priv->read(&regs->esr);
>  
> -	/* ACK all bus error, state change and wake IRQ sources */
> -	if (reg_esr & (FLEXCAN_ESR_ALL_INT | FLEXCAN_ESR_WAK_INT)) {
> +	/* ACK bus error interrupt source */
> +	if (reg_esr & FLEXCAN_ESR_ERR_INT) {
>  		handled = IRQ_HANDLED;
> -		priv->write(reg_esr & (FLEXCAN_ESR_ALL_INT | FLEXCAN_ESR_WAK_INT), &regs->esr);
> +		priv->write(FLEXCAN_ESR_ERR_INT, &regs->esr);
>  	}
>  
> -	/* state change interrupt or broken error state quirk fix is enabled */
> -	if ((reg_esr & FLEXCAN_ESR_ERR_STATE) ||
> -	    (priv->devtype_data.quirks & (FLEXCAN_QUIRK_BROKEN_WERR_STATE |
> -					   FLEXCAN_QUIRK_BROKEN_PERR_STATE)))
> -		flexcan_irq_state(dev, reg_esr);
> -
>  	/* bus error IRQ - handle if bus error reporting is activated */
>  	if ((reg_esr & FLEXCAN_ESR_ERR_BUS) &&
>  	    (priv->can.ctrlmode & CAN_CTRLMODE_BERR_REPORTING))
>  		flexcan_irq_bus_err(dev, reg_esr);
>  
> +	return handled;
> +}
> +
> +/* Process device state change events */
> +static irqreturn_t flexcan_do_state(struct net_device *dev)
> +{
> +	struct flexcan_priv *priv = netdev_priv(dev);
> +	struct flexcan_regs __iomem *regs = priv->regs;
> +	irqreturn_t handled = IRQ_NONE;
> +	u32 reg_esr;
> +	enum can_state last_state = priv->can.state;
> +
> +	reg_esr = priv->read(&regs->esr);
> +

[ ... ]

> @@ -1199,6 +1229,68 @@ static irqreturn_t flexcan_irq(int irq, void *dev_id)
>  		}
>  	}
>  
> +	return handled;
> +}
> +
> +/* Combined IRQ handler for single-IRQ platforms */
> +static irqreturn_t flexcan_irq(int irq, void *dev_id)
> +{
> +	struct net_device *dev = dev_id;
> +	struct flexcan_priv *priv = netdev_priv(dev);
> +	irqreturn_t handled;
> +
> +	handled = flexcan_do_mb(dev);
> +	handled |= flexcan_do_state(dev);
> +	handled |= flexcan_do_berr(dev);

[Severity: Medium]
Can this lose bus error details on single-IRQ platforms?

Before this patch, flexcan_irq() read ESR once and passed that value to
both flexcan_irq_state() and flexcan_irq_bus_err(). Now each helper does
its own read:

flexcan_irq()
    flexcan_do_state()
        reg_esr = priv->read(&regs->esr);   <- first read
    flexcan_do_berr()
        reg_esr = priv->read(&regs->esr);   <- second read

The FlexCAN reference manuals say a CPU read of ESR1 clears bits 15-10.
These are BIT1ERR, BIT0ERR, ACKERR, CRCERR, FRMERR and STFERR, which make
up FLEXCAN_ESR_ERR_BUS. ERRINT is write-1-to-clear, so it stays set.

If that is right, flexcan_do_state() consumes the ERR_BUS bits and then
ignores them. flexcan_do_berr() then sees FLEXCAN_ESR_ERR_INT, acks it
and returns IRQ_HANDLED, but this check is always false:

	if ((reg_esr & FLEXCAN_ESR_ERR_BUS) &&
	    (priv->can.ctrlmode & CAN_CTRLMODE_BERR_REPORTING))
		flexcan_irq_bus_err(dev, reg_esr);

With berr-reporting enabled, wouldn't the single-IRQ FlexCAN variants
stop producing CAN_ERR_BUSERROR frames? That covers i.MX25/28/35/53/6/7/8,
VF610, LS1021A, LX2160A, P1010 and K1. They would also stop updating
can_stats.bus_error and rx_errors/tx_errors.

This seems to contradict the commit message:

    The combined flexcan_irq() handler is preserved for single-IRQ
    platforms with no functional change.

The multi-IRQ platforms look affected too. flexcan_irq_boff() reads ESR
through flexcan_do_state() and drops ERR_BUS, and a single bus error often
raises ERRINT together with TWRNINT/RWRNINT.

The later patch "can: flexcan: add FLEXCAN_QUIRK_IRQ_BERR quirk" adds
flexcan_irq_esr(), which uses the same do_state then do_berr order. That
would affect S32N79 as well. The final state of the series still uses
this order in flexcan_irq().

Would it work to read ESR once per handler and pass the value to the
helpers?

> +
> +	if (handled)
> +		can_rx_offload_irq_finish(&priv->offload);
> +
> +	return handled;
> +}
> +
> +/* Mailbox IRQ handler for multi-IRQ platforms */
> +static irqreturn_t flexcan_irq_mb(int irq, void *dev_id)
> +{
> +	struct net_device *dev = dev_id;
> +	struct flexcan_priv *priv = netdev_priv(dev);
> +	irqreturn_t handled;
> +
> +	handled = flexcan_do_mb(dev);

[Severity: Medium]
Does this stop the driver from noticing recovery from an error state on
multi-IRQ platforms with FLEXCAN_QUIRK_BROKEN_PERR_STATE? That means S32G2
and MCF5441X, and S32N79 once the later patches in the series land.

Before this patch every interrupt went through flexcan_irq(). On
BROKEN_PERR_STATE cores that always called flexcan_irq_state(), so ESR and
ECR were re-read on every RX/TX mailbox interrupt:

	/* state change interrupt or broken error state quirk fix is enabled */
	if ((reg_esr & FLEXCAN_ESR_ERR_STATE) ||
	    (priv->devtype_data.quirks & (FLEXCAN_QUIRK_BROKEN_WERR_STATE |
					   FLEXCAN_QUIRK_BROKEN_PERR_STATE)))
		flexcan_irq_state(dev, reg_esr);

flexcan_irq_mb() now only calls flexcan_do_mb(), so the state is only
checked from the boff and err lines.

With berr-reporting off (the default), flexcan_chip_start() leaves
FLEXCAN_CTRL_ERR_MSK clear. flexcan_do_state() also disables it again in
ERROR_PASSIVE and BUS_OFF.

BROKEN_PERR_STATE cores have no error-passive interrupt. The reference
manual says TWRNINT/RWRNINT only fire when TX_WRN/RX_WRN go from 0 to 1.
So no interrupt fires for passive to warning or for warning to active.
While in passive, ERR_MSK is off, so bus errors don't interrupt either.

Wouldn't priv->can.state stay at ERROR_PASSIVE after the bus recovers?
The back-to-error-active notification would be missing, and ERR_MSK would
not match the controller's real state.

The single-IRQ path still checks the state on every interrupt, so only
the platforms this patch targets are affected. The final state of the
series does not add that check to flexcan_irq_mb().

> +
> +	if (handled)
> +		can_rx_offload_irq_finish(&priv->offload);
> +
> +	return handled;
> +}
> +
> +/* Bus error IRQ handler for multi-IRQ platforms */
> +static irqreturn_t flexcan_irq_berr(int irq, void *dev_id)
> +{
> +	struct net_device *dev = dev_id;
> +	struct flexcan_priv *priv = netdev_priv(dev);
> +	irqreturn_t handled;
> +
> +	handled = flexcan_do_berr(dev);
> +
> +	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_BROKEN_PERR_STATE)
> +		handled |= flexcan_do_state(dev);

[Severity: Medium]
The commit message calls flexcan_irq_berr() bus-error-only. However,
S32G2 and MCF5441X both set FLEXCAN_QUIRK_BROKEN_PERR_STATE, so on both
platforms this handler calls flexcan_do_state() every time it runs.
flexcan_irq_boff() also calls flexcan_do_state().

The boff and err lines are separate IRQs. On SMP S32G2, can they run
flexcan_do_state() at the same time on different CPUs? A bus error that
pushes the error counter past 96 raises ERRINT together with
TWRNINT/RWRNINT, so both handlers would fire:

CPU0 (irq_err)                      CPU1 (irq_boff)
flexcan_irq_berr()                  flexcan_irq_boff()
  flexcan_do_state()                  flexcan_do_state()
    last_state = priv->can.state        last_state = priv->can.state
    reg_esr = priv->read(...)           reg_esr = priv->read(...)
    flexcan_irq_state()                 flexcan_irq_state()
      queue state frame                   queue state frame
      can_change_state()                  can_change_state()
    flexcan_error_irq_*()               flexcan_error_irq_*()

Neither path takes a lock. flexcan_irq_state() also compares new_state
with priv->can.state without any synchronization.

Could this produce duplicate state change frames and double-counted
error_warning/error_passive/bus_off statistics? That is the duplicate
processing the commit sets out to remove.

If the two CTRL writes interleave, can FLEXCAN_CTRL_ERR_MSK end up set
for a stale state? It could stay enabled in passive or bus-off, or stay
disabled during the warning window that BROKEN_PERR_STATE cores rely on.

No later patch in the series seems to add locking here.

[ ... ]

> @@ -1779,25 +1871,30 @@ static int flexcan_open(struct net_device *dev)
>  
>  	can_rx_offload_enable(&priv->offload);
>  
> -	err = request_irq(dev->irq, flexcan_irq, IRQF_SHARED, dev->name, dev);
> +	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_NR_IRQ_3)
> +		err = request_irq(dev->irq, flexcan_irq_mb,
> +				  IRQF_SHARED, dev->name, dev);
> +	else
> +		err = request_irq(dev->irq, flexcan_irq,
> +				  IRQF_SHARED, dev->name, dev);
>  	if (err)
>  		goto out_can_rx_offload_disable;
>  
>  	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_NR_IRQ_3) {
>  		err = request_irq(priv->irq_boff,
> -				  flexcan_irq, IRQF_SHARED, dev->name, dev);
> +				  flexcan_irq_boff, IRQF_SHARED, dev->name, dev);
>  		if (err)
>  			goto out_free_irq;
>  
>  		err = request_irq(priv->irq_err,
> -				  flexcan_irq, IRQF_SHARED, dev->name, dev);
> +				  flexcan_irq_berr, IRQF_SHARED, dev->name, dev);
>  		if (err)
>  			goto out_free_irq_boff;
>  	}
>  
>  	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_SECONDARY_MB_IRQ) {
>  		err = request_irq(priv->irq_secondary_mb,
> -				  flexcan_irq, IRQF_SHARED, dev->name, dev);
> +				  flexcan_irq_mb, IRQF_SHARED, dev->name, dev);
>  		if (err)
>  			goto out_free_irq_err;
>  	}

[Severity: High]
These handlers are registered on separate IRQ lines. On SMP S32G2, can
they run at the same time on different CPUs while sharing
priv->offload.skb_irq_queue?

Producers add to skb_irq_queue without a lock, for example:

drivers/net/can/dev/rx-offload.c:can_rx_offload_queue_timestamp() {
    ...
	__skb_queue_add_sort(&offload->skb_irq_queue, skb,
			     can_rx_offload_compare);
    ...
}

This code is reached from several places:

- RX mailbox offload and the echo skbs in flexcan_do_mb()
- flexcan_irq_bus_err()
- the state frames from flexcan_irq_state()

The FIFO path uses __skb_queue_tail() on the same list.

Each handler then calls can_rx_offload_irq_finish(). That function
splices and reinitializes skb_irq_queue while holding only the lock of
the destination queue:

	spin_lock_irqsave(&offload->skb_queue.lock, flags);
	skb_queue_splice_tail_init(&offload->skb_irq_queue, &offload->skb_queue);
	spin_unlock_irqrestore(&offload->skb_queue.lock, flags);

rx-offload appears to assume a single IRQ-context producer per offload.
Consider this case:

- CPU0 is in flexcan_irq_berr()->flexcan_irq_bus_err()->
  can_rx_offload_queue_timestamp() and is linking an skb.
- CPU1 is in flexcan_irq_mb(), inserting RX skbs or running
  skb_queue_splice_tail_init() on the same head.

Could next/prev/qlen get corrupted here? That could lead to lost skbs, or
to list corruption and use-after-free once NAPI dequeues from skb_queue.

This race already existed before the patch, when every line ran
flexcan_irq(), and the split doesn't widen it. It also doesn't fix the
concurrent dispatch that the commit message names as the root cause.

The later commit "can: flexcan: split rx/tx masks per mailbox IRQ line"
gives mb-0 and mb-1 separate mailboxes, but both still add to
skb_irq_queue at the same time. flexcan_irq_esr(), added later in the
series for S32N79, is another producer.

Separately, two CPUs reading the C/S word and the free running timer of
different mailboxes could release each other's hardware mailbox lock.

Would a per-device spinlock around the handler bodies, or a queue that
is safe for multiple producers, be needed here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-flexcan-s32-v8-0-8c9c843df9ea%40pengutronix.de
