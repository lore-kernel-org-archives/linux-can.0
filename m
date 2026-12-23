Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997298;
	b=sm2DIcKMzR7AXlat1f2eZqBlijZb9aVkVCXjw/lAMFQFA09FolRa8dD79c3Co6n/6fu7
	 +1HNARZNDR6DN1S506Wke1huQBW7Te1mYyTB0pLeY5VoYuCdsDLxTwxQnfyij24xOyGyE
	 HlkFi0+wKwN8XBtGtWSMXetMxGbtZcIl+Tyw+Agx8xdYrAhky4XJFs9POmMJ3wouPZ4Fq
	 vAunlGa3zGVn21SWdw1JZ2HztNMF/FGjbMtV6DZzDBHlEBRskII5hiw4F4KNm/a9/a9J8
	 8Loge/LKqaEqSdzrE6Pg3RPvidKGu8Mn/SIvb8C6looqxrE/VFgCTznv+4TP7tj7DaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997298;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lAbA7hZl8oIwOIy5BiFfQjaxShbNxc9CKktt76yG8KY=;
	b=OYRntFH21hBk6nmi6LNS1ckLnDEYPTp6bZ7vKG2b9tg2y35NxI40JaG3r/nRpvB/SSF1
	 NmJhktZ8Pb746UlEVvDvdjIihPSIRa8UJfgzf4aV/nlOkXtnECqIit38EV5rigD05PxWF
	 t3UbJF3fSxoHr7gx7Zu0dMBfneWIYMWXtbI0Mqy0RkDQpal6MSd9kUtRHL6no8rqF2mZy
	 +ADN/MxjLpX0iKfX2o18PyeZiTNoziFxxPJ43aSwIgfnQ/iVHiAfFgoqwJ6HI3/7Rb8T1
	 pzfFPSHj6T934V5RdhQSAESn7vPhNqO0sLhX+/TaNn9c8kynX2DrYr+CCek4vVFyiBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4MgYRnG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF347606A336;
	Wed, 23 Dec 2026 03:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4MgYRnG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605F11F000DA;
	Wed, 23 Dec 2026 03:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997298;
	bh=lAbA7hZl8oIwOIy5BiFfQjaxShbNxc9CKktt76yG8KY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=d4MgYRnGdYGeF9I4Vwtbpd03KKZdOHAGsvDMLDjs1RPV/+sgeH8SiRs3Ua3w5zwDI
	 02LPMLlNPAPVYMYS38gObyWU3mBKezpAVKn1hQ35fhru5coe9AOvlVgTuKJibSTIAt
	 gTKCIKfSg8I7jW39ucgRO3dZ/6cLOA/1LB9NDXrMMD0zlznTUzNDU2rvxHZcUqEQqA
	 3BwAtBq847ojYQEAM7018j/oMUN4SIIM6FrIi0lhYafOXK1MGeXXqTJOcBq8xnF3bQ
	 CqKMnONPn8jg3PxOHPXD9uLE7how0Y41Sen/RkGKQNkmQYFnaHXr3h9+lIzlXbtNOG
	 AH/hjGe96tlgA==
Subject:
 Re: [PATCH v8 3/6] can: flexcan: split rx/tx masks per mailbox IRQ line
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, pengshun2007@gmail.com, angelo@kernel-space.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 kernel@pengutronix.de, linux-can@vger.kernel.org, devicetree@vger.kernel.org,
 ciprianmarian.costea@oss.nxp.com, haibo.chen@nxp.com, eballetb@redhat.com,
 andra.ilie@nxp.com, larisa.grigore@nxp.com, conor.dooley@microchip.com,
 kuba@kernel.org
Date: Wed, 23 Dec 2026 03:41:36 +0000
Message-ID: <179799729696.3130.10177549069857758114@kernel.org>
In-Reply-To: <20261221-flexcan-s32-v8-3-8c9c843df9ea@pengutronix.de>
References: <20261221-flexcan-s32-v8-3-8c9c843df9ea@pengutronix.de>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] flexcan_irq_mb() in drivers/net/can/flexcan/flexcan-core.c now
  gives each S32G2 mailbox IRQ line its own RX mask: mb-0 gets MB 1-7…
- [Low] This patch fixes a real bug, but its commit message understates
  it and it has no Fixes: tag.

Pre-existing issues:
- [High] On S32G2/S32G3 (nxp_s32g2_devtype_data: FLEXCAN_QUIRK_NR_IRQ_3 |
  FLEXCAN_QUIRK_SECONDARY_MB_IRQ), four handlers run on four separate…

--

can: flexcan: split rx/tx masks per mailbox IRQ line

On S32G2 this patch gives each of the two mailbox IRQ lines its own
subset of the RX/TX mailbox masks. flexcan_do_mb() gets a new mb_mask
parameter. flexcan_irq_mb() picks MB0_MASK or MB1_MASK depending on
which IRQ fired, and single-IRQ platforms pass ~0ULL.

> On S32G2, which has two mailbox IRQ lines (mb-0 for MBs 0-7, mb-1
> for MBs 8-63), both handlers currently process the full rx_mask/tx_mask
> range.

[Severity: Low]
Should this commit message describe the user-visible effect and carry a
Fixes: tag?

Since commit 8c652cf030a7 ("can: flexcan: Add quirk to handle separate
interrupt lines for mailboxes"), the mb-0 and mb-1 lines have run the
same handler over the full priv->rx_mask and priv->tx_mask. When both
run at the same time, they can read the same RX mailboxes and both
handle the TX mailbox. That gives:

- duplicate or racing frame reads
- tx_packets counted twice
- IRQ_NONE on whichever line finds nothing left

The sibling patch "can: flexcan: use dedicated IRQ handlers for
multi-IRQ platforms" describes this duplicate processing and carries
Fixes: d9cead75b1c6. It still leaves both MB lines on the full mask,
so this patch is the one that actually fixes it for mb-0/mb-1.

This patch has no Fixes: 8c652cf030a7 tag and no note that it depends
on the sibling patch. Could a stable backport that takes only the
tagged sibling patch leave the S32G2 mailbox duplication unfixed?

> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
> index 1d1aff644e1b3..3716a208082ea 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c

[ ... ]

> @@ -1255,8 +1266,14 @@ static irqreturn_t flexcan_irq_mb(int irq, void *dev_id)
>  	struct net_device *dev = dev_id;
>  	struct flexcan_priv *priv = netdev_priv(dev);
>  	irqreturn_t handled;
> +	u64 mb_mask = ~0ULL;
> +
> +	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_SECONDARY_MB_IRQ)
> +		mb_mask = (irq == priv->irq_secondary_mb) ?
> +			  FLEXCAN_SECONDARY_MB_IRQ_MB1_MASK :
> +			  FLEXCAN_SECONDARY_MB_IRQ_MB0_MASK;

[Severity: Medium]
Can this split reorder received CAN frames on S32G2/S32G3?

After this change, mb-0 only handles RX MB1-7 and mb-1 handles RX MB8
and up. Each handler sorts its own batch in
can_rx_offload_irq_offload_timestamp(). can_rx_offload_irq_finish()
then appends each batch separately to the tail of offload->skb_queue,
without merging by timestamp:

	spin_lock_irqsave(&offload->skb_queue.lock, flags);
	skb_queue_splice_tail_init(&offload->skb_irq_queue, &offload->skb_queue);

Before this patch, the while loop in flexcan_do_mb() re-read the full
priv->rx_mask on every pass and sorted everything pending together.
Anything left for a later batch had arrived after the final empty
read, so it was newer than the whole batch.

Now the final empty read in the mb-0 handler only checks bits 1-7. A
frame waiting in MB8 or above can be older than frames mb-0 has
already committed. For example:

1. A burst fills MB1-7 with t1..t7, and t8 lands in MB8, which
   raises mb-1.
2. The mb-0 handler drains MB1-7. flexcan_mailbox_read() clears each
   IFLAG and reads the timer, which frees the mailboxes.
3. t9 arrives and is stored in the now-free MB1.
4. The mb-0 loop re-reads bits 1-7 and picks up t9.
   can_rx_offload_irq_finish() then splices {t1..t7, t9} into
   skb_queue.
5. The mb-1 handler runs afterwards, or on another CPU, and appends
   t8.
6. NAPI delivers t9 before t8.

The TX echo skb from the TX mailbox is always handled by mb-1, so it
is also no longer sorted together with RX frames from MB1-7.

The last patch in this series ("can: flexcan: add NXP S32N79 SoC
support") keeps the same split in flexcan_irq_mb(), so nothing later
in the series fixes this.

Would it be better to serialize both MB handlers and drain the full
mask, rather than splitting the mask per line?

>  
> -	handled = flexcan_do_mb(dev);
> +	handled = flexcan_do_mb(dev, mb_mask);
>  
>  	if (handled)
>  		can_rx_offload_irq_finish(&priv->offload);

[Severity: High]
This isn't a bug introduced by this patch, but is offload->skb_irq_queue
protected against concurrent writers on S32G2/S32G3?

With FLEXCAN_QUIRK_NR_IRQ_3 | FLEXCAN_QUIRK_SECONDARY_MB_IRQ, four
handlers run on separate SPIs:

- flexcan_irq_mb() on mb-0
- flexcan_irq_mb() on mb-1
- flexcan_irq_boff() on state
- flexcan_irq_berr() on berr

genirq only serializes each handler against its own irq_desc.

All of these handlers add skbs to the same skb_irq_queue using the
unlocked helpers:

  flexcan_do_mb()
    ->can_rx_offload_irq_offload_timestamp()
      ->__skb_queue_add_sort()

  flexcan_do_mb()
    ->can_rx_offload_get_echo_skb_queue_timestamp()
      ->can_rx_offload_queue_timestamp()
        ->__skb_queue_add_sort()

  flexcan_irq_state() / flexcan_irq_bus_err()
    ->can_rx_offload_queue_timestamp()

Each handler then calls can_rx_offload_irq_finish(). That function only
takes skb_queue.lock, which does not protect skb_irq_queue, before
doing:

	skb_queue_splice_tail_init(&offload->skb_irq_queue, &offload->skb_queue);

The IRQs can be routed to different CPUs, for example by irqbalance
or through /proc/irq/*/smp_affinity. In that case, mb-0 on one CPU
could be linking an skb in __skb_queue_add_sort() while mb-1 on
another CPU splices and reinitializes the same list head.

Could that corrupt the sk_buff list, losing or duplicating skbs, and
lead to a use-after-free or double free when NAPI processes them?

The plain dev->stats updates in these handlers (tx_bytes, tx_packets,
rx_over_errors, rx_errors, rx_dropped, rx_fifo_errors) could also lose
increments.

The sibling patch "can: flexcan: use dedicated IRQ handlers for
multi-IRQ platforms" says these lines "can be dispatched concurrently
on different CPUs". This patch separates the hardware mailboxes each MB
handler reads. The shared software queue still has no lock at the end
of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-flexcan-s32-v8-0-8c9c843df9ea%40pengutronix.de
