Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997301;
	b=5rB/x95hCjifT+0VFC8Omdmsah5pyUVgA+ip9VXmyGm4olZ9gxO8h/YXDnURBDqVYf9r
	 z+IpTTnBnigU3ZO3AIKfSUZev8t6AzUjrwgbUu3NWYea4L+w0xV3Wym7ZNLltUGugP+Dv
	 Cuq3cHxHA71Onyxah35DqfYNlDTGZ1fdqphmjYp4Zy0kvpnn/y9OlpTuOixz6EACZ+Pll
	 iNInnngoHYjykPPj8PQI4NPQ/8LqQ5ONLR4CWUAzXdjqzvmWDJyE5kfEeJsbHcfRmCudp
	 WsUUwktJbi0+WTnxweCPp7unUVGpFOtcOrKuRUBzX5gkbZ72RcdabDEAIlooXulquQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997301;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Px7DrwwYYV1bUrNkmL62hGl9QCUa5CyNQbtW5I+LMZg=;
	b=JUesl7Hb+8fgClk1YZCjO0g23oQewXqDBMNGN7KDlhWI2Ep7KqRLNtOp9SKr93rUe3Rt
	 cKf4KekgroY7Xc5M2Mmm2wB3pUqHSfiFL4xbD8lx/YvLpKrAO3FDdMn/dLLzbM4CJe7Fx
	 60V9nzs9/X7OA803fNAEnjh7nI/8olbv3PqstBW8BE9xRUfu8qGC26AM3YgA8voJCzVWT
	 8YbkSKY0RZuTdl/D2wVkkqhcSwr4dU5WTUoSm5E1+HV+1bZYOAimcjtxlcSLPRq3RHHx2
	 oM+dFOWrKlaEYTL6f/KVFfAyR8zHk1oak0tmux3v5enclbkGW4kFlsj8G95liUmdQFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmgYNNXL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817C6606A68C;
	Wed, 23 Dec 2026 03:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmgYNNXL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 558661F000D9;
	Wed, 23 Dec 2026 03:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997301;
	bh=Px7DrwwYYV1bUrNkmL62hGl9QCUa5CyNQbtW5I+LMZg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bmgYNNXLnQN0FhOuYnIlKWjEfgDSEqCU+VR+WN7imGIlFeFoxBMDfFNEw6yM71KR2
	 zLD/1BgrNYDQEp9+M9XuOr/f2rzwbnWbD9cZjOzmPVyCFY7Rrv8fpy7fVB4w2oh9xq
	 LuN3lmyBFewv5eCL4hT3b6malkXUvWk6bV6H3FdVeMkXvEvXjHcR98BSUewQtLTNHF
	 KqGQVt2SWNIx2egcNbui/j2QxNw5feKNYiLSyFrF7M/c8pfqD3jysgIVNQLVq23lby
	 Ff8p3GKtlGkh0WOfju8FRp5CZ01EthOyYZBA4jcN7ee+Wfx4+O6N8ANUhAKdJK4KjS
	 gt31CZ0q3v6hw==
Subject: Re: [PATCH v8 6/6] can: flexcan: add NXP S32N79 SoC support
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, pengshun2007@gmail.com, angelo@kernel-space.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 kernel@pengutronix.de, linux-can@vger.kernel.org, devicetree@vger.kernel.org,
 ciprianmarian.costea@oss.nxp.com, haibo.chen@nxp.com, eballetb@redhat.com,
 andra.ilie@nxp.com, larisa.grigore@nxp.com, conor.dooley@microchip.com,
 kuba@kernel.org
Date: Wed, 23 Dec 2026 03:41:39 +0000
Message-ID: <179799729993.3130.17808258252986913335@kernel.org>
In-Reply-To: <20261221-flexcan-s32-v8-6-8c9c843df9ea@pengutronix.de>
References: <20261221-flexcan-s32-v8-6-8c9c843df9ea@pengutronix.de>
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

Critical: 0 · High: 2 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] can: flexcan: ESR1 double read in flexcan_irq_esr() breaks bus
  error reporting
- [High] can: flexcan: unsynchronized skb_irq_queue access across multi-
  IRQ handlers
- [Medium] can: flexcan: flexcan_irq_mb() skips error-state recovery
  polling
- [Medium] can: flexcan: concurrent regs->timer read unlocks active RX
  mailbox

Pre-existing issues:
- [High] This patch sets FLEXCAN_QUIRK_IRQ_BERR in nxp_s32n_devtype_data.

--

can: flexcan: add NXP S32N79 SoC support

This commit adds device data and an "nxp,s32n79-flexcan" compatible for
the NXP S32N79 SoC. On this SoC, FlexCAN uses two interrupts: one for
mailboxes 0-127 and one for bus errors and state changes. The new
devtype data selects FLEXCAN_QUIRK_IRQ_BERR to wire up that layout.

> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
> index 83db30b8c7599..282480290fda7 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c
> @@ -406,6 +406,15 @@ static const struct flexcan_devtype_data nxp_s32g2_devtype_data = {
>  		FLEXCAN_QUIRK_SECONDARY_MB_IRQ,
>  };
>  
> +static const struct flexcan_devtype_data nxp_s32n_devtype_data = {
> +	.quirks = FLEXCAN_QUIRK_DISABLE_RXFG | FLEXCAN_QUIRK_ENABLE_EACEN_RRS |
> +		FLEXCAN_QUIRK_DISABLE_MECR | FLEXCAN_QUIRK_USE_RX_MAILBOX |
> +		FLEXCAN_QUIRK_BROKEN_PERR_STATE | FLEXCAN_QUIRK_SUPPORT_FD |
> +		FLEXCAN_QUIRK_SUPPORT_ECC | FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX |
> +		FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX_RTR |
> +		FLEXCAN_QUIRK_IRQ_BERR,

[Severity: Medium]
flexcan_irq_state() and flexcan_irq_bus_err(), both reached from
flexcan_irq_esr(), timestamp their error frames by reading regs->timer.

On FlexCAN, reading the free running timer releases the lock on the
currently locked RX mailbox. flexcan_mailbox_read() depends on that:
reading mb->can_ctrl locks the mailbox, mb->can_id and mb->data[] are
read next, and only then is regs->timer read to unlock it. The comment
there describes this.

With FLEXCAN_QUIRK_IRQ_BERR, flexcan_irq_mb() and flexcan_irq_esr() sit
on separate IRQ lines and can run in parallel on different CPUs.
Suppose CPU 1 reads regs->timer in flexcan_irq_esr() while CPU 0 is
between the mb->can_ctrl read and the last mb->data[] read in
flexcan_mailbox_read(). Doesn't that unlock the mailbox underneath
CPU 0? That window also covers alloc_can_skb() or alloc_canfd_skb()
and up to 16 payload reads.

A new incoming frame could then be moved into that mailbox while CPU 0
is still reading it. CPU 0 would deliver a frame whose header, DLC and
timestamp come from one message and whose ID or payload come from
another. Nothing crashes, but the corrupted frame reaches userspace
silently.

The same hazard already exists on S32G2, where several IRQ lines run in
parallel, but this commit enables it for S32N79. Would a lock shared by
flexcan_irq_mb() and flexcan_irq_esr() be the right way to keep the
error path away from regs->timer while a mailbox read is in progress?
That could also cover the skb_irq_queue race between the two handlers.

[Severity: Medium]
With FLEXCAN_QUIRK_IRQ_BERR, flexcan_open() installs flexcan_irq_mb()
on dev->irq instead of flexcan_irq(). flexcan_irq_mb() only calls
flexcan_do_mb() and never calls flexcan_do_state().

S32N79 also sets FLEXCAN_QUIRK_BROKEN_PERR_STATE. As far as I can tell,
FlexCAN only raises TWRN_INT/RWRN_INT on the upward transition to
warning, and BOFF_INT on bus-off. There is no interrupt for entering
error-passive, nor for going back from passive to warning or from
warning to active.

Before this series, flexcan_irq() polled the state on every interrupt,
including the RX and TX mailbox interrupts. Successful traffic after a
fault was therefore enough to notice TEC/REC going down again.

Say flexcan_do_state() moves the device to CAN_STATE_ERROR_PASSIVE
and, without CAN_CTRLMODE_BERR_REPORTING, calls
flexcan_error_irq_disable(). What runs flexcan_do_state() again when
the bus recovers? The mailbox interrupts keep firing, but they go to
flexcan_irq_mb(), and flexcan_irq_esr() only gets an interrupt on
bus-off or a new upward warning transition.

It looks like priv->can.state would then stay at error-passive or
error-warning indefinitely. Userspace never sees the recovery error
frames, and after recovering from warning FLEXCAN_CTRL_ERR_MSK stays
enabled in regs->ctrl.

Should flexcan_irq_mb() also poll the state when
FLEXCAN_QUIRK_BROKEN_PERR_STATE is set, or does S32N79 have some other
way to report downward transitions? If the state is polled from the
mailbox handler, that path would also have to deal with the ESR1
clear-on-read bus error bits and with flexcan_irq_esr() running
concurrently on another CPU.

[Severity: High]
flexcan_irq_mb() on dev->irq and flexcan_irq_esr() on priv->irq_err
are separate IRQ lines, so nothing in the IRQ core keeps them from
running at the same time on two CPUs. Both of them insert into
priv->offload.skb_irq_queue through __skb_queue_add_sort() without a
lock, and both then call can_rx_offload_irq_finish().

can_rx_offload_irq_finish() only takes offload->skb_queue.lock, which
none of the insert paths take. It then splices skb_irq_queue onto
skb_queue and reinitializes it.

Consider CPU 0 in flexcan_irq_mb(), inside __skb_queue_add_sort(),
after it has picked an existing skb as the insert position. Meanwhile
CPU 1 in flexcan_irq_esr() queues an error frame and calls
can_rx_offload_irq_finish(). That splices the whole skb_irq_queue,
including that skb, onto skb_queue and schedules NAPI.

can_rx_offload_napi_poll() can then dequeue that skb and pass it to
netif_receive_skb(), after which it may be freed. When CPU 0 resumes
and calls __skb_queue_after() with its stale position, doesn't it write
into a freed sk_buff and link the new skb into the wrong list?

Even without the splice, two CPUs inserting at the same time can
corrupt the next/prev pointers and qlen of skb_irq_queue. That can
later crash in can_rx_offload_napi_poll() or skb_queue_purge().

The same unsynchronized layout exists on S32G2, but this commit makes
it reachable on S32N79 as well. Should the rx-offload IRQ side be
serialized across both handlers? For example, a driver spinlock could
be held around the mailbox and error processing and the
can_rx_offload_irq_finish() call in both flexcan_irq_mb() and
flexcan_irq_esr().

[Severity: High]
With FLEXCAN_QUIRK_IRQ_BERR set, flexcan_open() registers
flexcan_irq_esr() on priv->irq_err. That handler calls
flexcan_do_state() and then flexcan_do_berr(), and each of those
helpers does its own priv->read(&regs->esr).

Doesn't that lose the bus error bits? On FlexCAN, the ESR1 error flags
covered by FLEXCAN_ESR_ERR_BUS (BIT1_ERR, BIT0_ERR, ACK_ERR, CRC_ERR,
FRM_ERR, STF_ERR) are cleared when ESR1 is read. FLEXCAN_ESR_ERR_INT,
by contrast, is write-1-to-clear.

flexcan_do_state() reads ESR1 first and only looks at the state and
warning bits. When flexcan_do_berr() reads ESR1 a second time, the
FLEXCAN_ESR_ERR_BUS bits are already gone. flexcan_do_berr() still sees
FLEXCAN_ESR_ERR_INT and acks it, but its FLEXCAN_ESR_ERR_BUS test is
false, so flexcan_irq_bus_err() is never called.

With CAN_CTRLMODE_BERR_REPORTING enabled, no bus error frames reach
userspace, and can_stats.bus_error, rx_errors and tx_errors are not
updated for bus errors.

Before this series, flexcan_irq() read regs->esr once and passed the
same value to both flexcan_irq_state() and flexcan_irq_bus_err(). The
split into flexcan_do_state() and flexcan_do_berr() earlier in this
series changed that. flexcan_irq() on single-IRQ SoCs now uses the same
order, so this is not limited to S32N79.

Would it work to read ESR1 once in each handler and pass the value to
both helpers, as the old code did?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. The
patch does make S32N79 one of the affected platforms, though.

With FLEXCAN_QUIRK_IRQ_BERR set, flexcan_open() registers two handlers on
two different IRQ numbers:

    request_irq(dev->irq, flexcan_irq_mb, IRQF_SHARED, dev->name, dev);
    ...
    request_irq(priv->irq_err, flexcan_irq_esr, IRQF_SHARED, dev->name, dev);

Since these are separate IRQ lines, can the two handlers run at the same
time on different CPUs? Both of them write to priv->offload.skb_irq_queue
without holding a lock.

The mailbox handler path is:

    flexcan_irq_mb()->flexcan_do_mb()
        ->can_rx_offload_irq_offload_timestamp()
            ->__skb_queue_add_sort(&offload->skb_irq_queue, ...)
        ->can_rx_offload_get_echo_skb_queue_timestamp()
            ->can_rx_offload_queue_timestamp()
                ->__skb_queue_add_sort(&offload->skb_irq_queue, ...)

The error/state handler reaches the same unlocked insert:

    flexcan_irq_esr()->flexcan_do_state()->flexcan_irq_state()
        ->can_rx_offload_queue_timestamp()
    flexcan_irq_esr()->flexcan_do_berr()->flexcan_irq_bus_err()
        ->can_rx_offload_queue_timestamp()

Afterwards, both handlers call can_rx_offload_irq_finish():

drivers/net/can/dev/rx-offload.c:can_rx_offload_irq_finish() {
    if (skb_queue_empty_lockless(&offload->skb_irq_queue))
        return;

    spin_lock_irqsave(&offload->skb_queue.lock, flags);
    skb_queue_splice_tail_init(&offload->skb_irq_queue, &offload->skb_queue);
    spin_unlock_irqrestore(&offload->skb_queue.lock, flags);
    ...
}

The insert paths never take skb_queue.lock. skb_irq_queue is set up with
__skb_queue_head_init(), and flexcan-core.c has no other locking around
it.

Could two CPUs relink the same next/prev pointers and update qlen at the
same time? Could one CPU splice and reinitialize the queue head while the
other is still in __skb_queue_add_sort()?

Either case could leave a corrupted sk_buff list, with lost or leaked
skbs. It could also crash later in can_rx_offload_napi_poll() or
skb_queue_purge().

The plain dev->stats counters (rx_errors, tx_errors, rx_fifo_errors,
tx_bytes, tx_packets) are also updated from both handlers without
synchronization. Could some of those counts be lost?

The same design was already reachable on S32G2 and MCF5441X before this
series. There, flexcan_irq() was registered on several IRQ lines.

The earlier commit in this series, "can: flexcan: use dedicated IRQ
handlers for multi-IRQ platforms", notes that these lines "can be
dispatched concurrently on different CPUs". It fixes the duplicate
register processing but not the shared skb_irq_queue.

Would it make sense to serialize access to skb_irq_queue across the two
handlers before S32N79 uses this layout?

> +};
> +
>  static const struct flexcan_devtype_data spacemit_k1_devtype_data = {
>  	.quirks = FLEXCAN_QUIRK_DISABLE_RXFG | FLEXCAN_QUIRK_ENABLE_EACEN_RRS |
>  		FLEXCAN_QUIRK_DISABLE_MECR | FLEXCAN_QUIRK_BROKEN_PERR_STATE |

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-flexcan-s32-v8-0-8c9c843df9ea%40pengutronix.de
