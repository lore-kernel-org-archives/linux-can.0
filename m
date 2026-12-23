Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997300;
	b=fuwmuUEaGZreCzEn3ge/tOaLSSllNbKgoT9hEKGeazIMDsCeJKGP5q/qqxvnlM/NeVVV
	 u5G/lbs/84KuQT05ltg+wUPjzjGmPHrTxPmb51MfaUk1Rlfs2/58qXQf16Qzc8+k6B2LF
	 KU/lDWiwUAoWBV1MNEPH2PFc6Qxvhldp+SYriaoETHqYffqY1p9OJGFDgR4iYsqCRxbEU
	 69H2xI+jpsR1hOiwauABR5xW+IkkhT6Qk3xdsMoGFD5XHQztf7zAbPFJNs2uGl0bVnaMQ
	 d5Gf7I8OeuPAbnzmx7RrPOciLgIte9hajOcJpUZJmPEONITLpcsfqp8uWSFsYVhNsyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997300;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cZPzoTGG8MDbEWbUtdUYVj57dUcArBmRi7kDT8RDWPI=;
	b=yTJsV5RFP3XgmmycOl9lhKV30EBmZfwH6/FgptxPvxAe13714Y8ufOO33CebGIWQ8Y9c
	 6Qn37lCtHfBBHILl7Xj/zfmjVq3EQjB8vuUpWsdgQpmgpkGxQWm63otgeQt7mzFoslx5/
	 eRY5dpA3vnlR3lypYnShSCHUc13DoKM91UYbqoNBBlJItXKMXcQQOXyGcP/uiuyc3Xa4a
	 Fk00FoIIJbxU9ygiAk2NoUpKLhH3vgqBEpMmULv9p7F575GfXwDHn+/wbMFVZIh1mTL32
	 +lcLcwE5YZF5XgPux48Q4/rS/D5fEakKF+L4MSvs4SoeFHZyPhYVgFKjtaNMIR4Fxww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h3K1COkA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7BF606A31A;
	Wed, 23 Dec 2026 03:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h3K1COkA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D09881F000DB;
	Wed, 23 Dec 2026 03:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997299;
	bh=cZPzoTGG8MDbEWbUtdUYVj57dUcArBmRi7kDT8RDWPI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=h3K1COkAtfuYkhVSxP8SwR1n3GMmv0Vboa17vSEImVV8v3rGMnFJbwn1v2uCxlrn9
	 rBZ6wEiawfOBiG52LaJhzN7uAdk5lt9MVsKJg3s3fWxXeP6qFkBR1bwEpZfGQeieHv
	 VLOw8xHCzlDPXkQjagKXK8g4l6KUOGZB/XkCz2k3jpYtL8Nz1Gqy+O6M6RfoFAa59m
	 LKGpBojF5rc/ErhMpdeBER5QvarMcrD7P7Z1VdKrfT1Qz753AbKWARevPsFjj4+fCL
	 m4+or+y4vJ436rhaSE5dZsvOOkZNEr+NK2k/iX0gyJQPagFcJX7C7KiYBvrQPpHSjp
	 J5pjxFJdYHRIw==
Subject: Re: [PATCH v8 5/6] can: flexcan: add FLEXCAN_QUIRK_IRQ_BERR quirk
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, pengshun2007@gmail.com, angelo@kernel-space.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 kernel@pengutronix.de, linux-can@vger.kernel.org, devicetree@vger.kernel.org,
 ciprianmarian.costea@oss.nxp.com, haibo.chen@nxp.com, eballetb@redhat.com,
 andra.ilie@nxp.com, larisa.grigore@nxp.com, conor.dooley@microchip.com,
 kuba@kernel.org
Date: Wed, 23 Dec 2026 03:41:38 +0000
Message-ID: <179799729839.3130.11671445589743972034@kernel.org>
In-Reply-To: <20261221-flexcan-s32-v8-5-8c9c843df9ea@pengutronix.de>
References: <20261221-flexcan-s32-v8-5-8c9c843df9ea@pengutronix.de>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] With FLEXCAN_QUIRK_IRQ_BERR, `flexcan_open()` registers
  `flexcan_irq_mb` on `dev->irq` (line ~1930) and the new…
- [High] can: flexcan: concurrent multi-IRQ corruption of offload
  skb_irq_queue
- [Medium] The `flexcan_irq_esr()` handler that this patch adds
  (drivers/net/can/flexcan/flexcan-core.c:1318-1331) calls…
- [Medium] can: flexcan: error-state recovery stalls on
  FLEXCAN_QUIRK_IRQ_BERR
- [Low] FLEXCAN_QUIRK_IRQ_BERR and FLEXCAN_QUIRK_NR_IRQ_3 both use
  `priv->irq_err`.

--

can: flexcan: add FLEXCAN_QUIRK_IRQ_BERR quirk

This adds a FLEXCAN_QUIRK_IRQ_BERR quirk for platforms that have a
dedicated interrupt line for bus errors and state changes. It adds a new
flexcan_irq_esr() handler that calls flexcan_do_state() and
flexcan_do_berr(), and wires the new "berr" IRQ into probe, open, close
and flexcan_chip_interrupts_enable(). S32N79 support needs this.

> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
> index 3716a208082ea..83db30b8c7599 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c
> @@ -1314,6 +1314,22 @@ static irqreturn_t flexcan_irq_boff(int irq, void *dev_id)
>  	return handled;
>  }
>  
> +/* Combined bus error and state change IRQ handler */
> +static irqreturn_t flexcan_irq_esr(int irq, void *dev_id)
> +{
> +	struct net_device *dev = dev_id;
> +	struct flexcan_priv *priv = netdev_priv(dev);
> +	irqreturn_t handled;
> +
> +	handled = flexcan_do_state(dev);
> +	handled |= flexcan_do_berr(dev);

[Severity: Medium]
With FLEXCAN_QUIRK_IRQ_BERR, dev->irq is now bound to flexcan_irq_mb()
instead of flexcan_irq(). flexcan_irq_mb() only calls flexcan_do_mb()
and never reads ESR. Does that leave the controller unable to report
recovery from error warning or error passive?

As far as I can tell, the FlexCAN warning and bus-off interrupt sources
only fire when the error counters go up. Nothing fires when successful
traffic brings the TX/RX error counters back below the warning or
passive thresholds.

The single-IRQ flexcan_irq() handles this by calling flexcan_do_state()
on every interrupt, mailbox ones included. With
FLEXCAN_QUIRK_BROKEN_PERR_STATE, that runs flexcan_irq_state()
unconditionally, so the counters get polled on every interrupt.

S32N79 sets FLEXCAN_QUIRK_BROKEN_PERR_STATE together with
FLEXCAN_QUIRK_IRQ_BERR in the next patch. There, flexcan_do_state() is
only reached from flexcan_irq_esr() on priv->irq_err, and error-free
RX/TX frames only raise dev->irq.

With CAN_CTRLMODE_BERR_REPORTING off it gets worse. Entering
CAN_STATE_ERROR_PASSIVE makes flexcan_do_state() call
flexcan_error_irq_disable(), so priv->irq_err stays quiet until
bus-off.

So once the interface reaches error warning or error passive,
priv->can.state seems to stay there until bus-off or an interface
restart. Userspace never gets the CAN_ERR_CRTL_ACTIVE recovery frame.
The BROKEN_PERR_STATE logic also never re-enables FLEXCAN_CTRL_ERR_MSK
when the state drops back to warning.

How is recovery meant to be detected on this platform? One option is
for flexcan_irq_mb() to poll state when FLEXCAN_QUIRK_BROKEN_PERR_STATE
is set. That would mean another handler updating priv->can.state at the
same time as flexcan_irq_esr(), so it would need some serialization.

[Severity: Medium]
Can this ordering lose bus error reports?

flexcan_do_state() and flexcan_do_berr() each read ESR on their own. In
FlexCAN ESR1, bits 15..10 (BIT1_ERR, BIT0_ERR, ACK_ERR, CRC_ERR, FRM_ERR,
STF_ERR) are cleared when the CPU reads the register. Those are the bits
in FLEXCAN_ESR_ERR_BUS.

flexcan_do_state() reads first and only uses the ERR_STATE, WAK_INT and
status bits. flexcan_do_berr() then reads ESR again:

flexcan_do_berr() {
    reg_esr = priv->read(&regs->esr);
    ...
    if ((reg_esr & FLEXCAN_ESR_ERR_BUS) &&
        (priv->can.ctrlmode & CAN_CTRLMODE_BERR_REPORTING))
        flexcan_irq_bus_err(dev, reg_esr);
}

ERR_INT is write-1-to-clear, so it is still acked and IRQ_HANDLED is
returned. By the second read, though, wouldn't FLEXCAN_ESR_ERR_BUS
already be zero, so flexcan_irq_bus_err() is never called?

With berr-reporting on and FLEXCAN_QUIRK_IRQ_BERR set, that would mean no
CAN_ERR_PROT/CAN_ERR_ACK error frames. It would also mean
can_stats.bus_error, rx_errors and tx_errors are never incremented.

The existing flexcan_irq_berr() used for NR_IRQ_3 calls flexcan_do_berr()
first. The baseline flexcan_irq() read ESR once and passed the same value
to both flexcan_irq_state() and flexcan_irq_bus_err().

The single-IRQ flexcan_irq() has had the same state-then-berr double read
since the earlier "can: flexcan: use dedicated IRQ handlers for multi-IRQ
platforms" patch in this series, and this handler copies that pattern.

Would reading ESR once and passing it to both helpers fix this? Calling
flexcan_do_berr() before flexcan_do_state() should also work.

> +
> +	if (handled)
> +		can_rx_offload_irq_finish(&priv->offload);

[Severity: High]
With FLEXCAN_QUIRK_IRQ_BERR, flexcan_open() registers flexcan_irq_mb()
on dev->irq and flexcan_irq_esr() on priv->irq_err. These are separate
hardirq lines, so the two handlers can run at the same time on different
CPUs. Can they corrupt offload->skb_irq_queue?

CPU1 (dev->irq)
flexcan_irq_mb()->flexcan_do_mb()
  ->can_rx_offload_irq_offload_timestamp()
    ->__skb_queue_add_sort(&offload->skb_irq_queue, ...)

CPU2 (irq_err)
flexcan_irq_esr()->flexcan_do_berr()->flexcan_irq_bus_err()
  ->can_rx_offload_queue_timestamp()
    ->__skb_queue_add_sort(&offload->skb_irq_queue, ...)

skb_irq_queue is set up with __skb_queue_head_init(), and no producer
takes a lock. Both handlers then call can_rx_offload_irq_finish(), which
holds only skb_queue.lock while it splices:

can_rx_offload_irq_finish() {
    if (skb_queue_empty_lockless(&offload->skb_irq_queue))
        return;

    spin_lock_irqsave(&offload->skb_queue.lock, flags);
    skb_queue_splice_tail_init(&offload->skb_irq_queue, &offload->skb_queue);
    spin_unlock_irqrestore(&offload->skb_queue.lock, flags);
    ...
}

Could an add on one CPU that races with an add or splice on the other
corrupt the list links or qlen? That could crash later in
can_rx_offload_napi_poll() or skb_dequeue().

Both handlers also update the plain dev->stats counters (rx_errors,
rx_fifo_errors) without any serialization.

For this to happen, the mb-0 and berr IRQs must be routed to different
CPUs, for example by irqbalance or a write to /proc/irq/*/smp_affinity.

S32G2 (NR_IRQ_3 plus SECONDARY_MB_IRQ) already has the same problem.
This patch adds another concurrent producer for S32N79 without
serializing the handlers or the queue.

> +
> +	return handled;
> +}
> +

[ ... ]

> @@ -2374,6 +2401,14 @@ static int flexcan_probe(struct platform_device *pdev)
>  	if (transceiver)
>  		priv->can.bitrate_max = transceiver->attrs.max_link_rate;
>  
> +	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_IRQ_BERR) {
> +		priv->irq_err = platform_get_irq_byname(pdev, "berr");
> +		if (priv->irq_err < 0) {
> +			err = priv->irq_err;
> +			goto failed_platform_get_irq;
> +		}
> +	}
> +
>  	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_NR_IRQ_3) {
>  		priv->irq_boff = platform_get_irq(pdev, 1);
>  		if (priv->irq_boff < 0) {

[Severity: High]
With FLEXCAN_QUIRK_IRQ_BERR, flexcan_open() now registers
flexcan_irq_mb() on dev->irq and flexcan_irq_esr() on priv->irq_err.
These are two separate IRQ numbers, so the IRQ core does not serialize
them. They can run in hardirq context on different CPUs at the same
time. Is the rx-offload state safe against that?

Both handlers feed priv->offload.skb_irq_queue:

CPU0 (dev->irq)
flexcan_irq_mb()->flexcan_do_mb()
  ->can_rx_offload_irq_offload_timestamp()
    ->__skb_queue_add_sort(&offload->skb_irq_queue, ...)

CPU1 (irq_err)
flexcan_irq_esr()->flexcan_do_state()->flexcan_irq_state()
  ->can_rx_offload_queue_timestamp()
    ->__skb_queue_add_sort(&offload->skb_irq_queue, ...)

can_rx_offload_init_queue() sets up skb_irq_queue with
__skb_queue_head_init(). The queue is lockless on purpose, on the
assumption that only one ISR ever touches it. can_rx_offload_irq_finish()
takes only skb_queue.lock around skb_queue_splice_tail_init(). That
gives no exclusion against an __skb_queue_add_sort() running on the
other CPU.

Suppose CPU0 is inside skb_queue_reverse_walk() in
__skb_queue_add_sort() when CPU1 splices skb_irq_queue onto skb_queue.
CPU0 can then walk into skb_queue without ever meeting its own
sentinel. It would treat the struct sk_buff_head as an sk_buff, and it
could insert next to an skb that can_rx_offload_napi_poll() has already
dequeued and freed. Two concurrent adds can also corrupt the next/prev
links and qlen on their own. Wouldn't that end in list corruption, a
use-after-free, or a crash in hardirq context?

This does not need berr-reporting. A state transition is enough,
because flexcan_irq_esr() calls flexcan_do_state() unconditionally. It
also only needs the two lines to be serviced on different CPUs, which
irqbalance or a write to smp_affinity can arrange.

The NR_IRQ_3 and SECONDARY_MB_IRQ paths rely on the same single-ISR
assumption, but this patch adds a new concurrent producer for S32N79.
Should the handlers be serialized with a driver lock, or should
rx-offload get proper locking for multi-IRQ users?

[Severity: Low]
This isn't a bug today, but are FLEXCAN_QUIRK_IRQ_BERR and
FLEXCAN_QUIRK_NR_IRQ_3 meant to be mutually exclusive?

Both quirks use priv->irq_err. If a devtype set both bits, the NR_IRQ_3
block here would overwrite the "berr" IRQ with platform_get_irq(pdev, 2).

flexcan_open() would then request priv->irq_err twice, once with
flexcan_irq_berr() and once with flexcan_irq_esr(). flexcan_close() and
the open error path call free_irq(priv->irq_err, dev) only once. One
irqaction would leak, still holding dev as dev_id after free_candev().

No devtype in the series sets both bits (S32G2 uses NR_IRQ_3, S32N79 uses
IRQ_BERR), so this path can't be reached right now. Would a check in
flexcan_probe() or a comment in flexcan.h saying the two quirks are
exclusive be worth adding?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-flexcan-s32-v8-0-8c9c843df9ea%40pengutronix.de
