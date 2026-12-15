Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371202;
	b=3POVmsk4uluxqs0rv4PiC5tLu2DNa47lQAhPmrz0Q4zL76//JHuYoqbf2nWIp0SHHMVm
	 YAcrYjoWcJrpsjdEIqVsbsn8SUEqCan7ZzOMxPZfQDtibQU1sAn6LDY4z61O8VJtetXP0
	 JfGWD2xQ+XePm2hjEdUZzR8sTAGb8poe/C9alXl6EUka52VN5TfYoXf0AdkNM3pZKQaWq
	 Je01T6F1MjR/91NO2duwWPHdT5sa7qUwnuQNsfjMT6aFCjdrbrDv4Qmd8BGtYc5LbqGlV
	 q03M41eIH+euo1vDaDEhkxlkXGrhf6tkb1UpStmpA3i944KVuapy2aVyftS28g9aLbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371202;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lAVS+9Ycj92u3RcxnX/X0nJ+L0odGAxu0/rXTSyvBpo=;
	b=Ckvzz80nZy0Xs+/8sAL/MtwbWfpoqYW2I6jXcb1Oy4ccbULQz005Ixw5fiI6GPkDuVWx
	 DL7WLnTn5GJLNdAz9Lh0mD+UyBaZuAgiNPHsV3ne06em9V73N/ey5slU8Sa5rnkOYTHjB
	 DTU5RN2thSqyCMZmoH7KUDPfMTjOT7Rv8fV9QeExeTl4hyZFoD4PvhN+Iv5QbaGTCwNgA
	 iYlGkfLURiqKstAEmIk94tD9RjDoyanzRDh9JG5CirvjuB4wT4Tx+KOg3vyUDq1DOBicE
	 /BOraG7CUHTrgu/bzORTt/y8+voBMYgHC2ANWDHKbBFZIszmP3M3Aq/fbJZ9VcHyBXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cdq37Anx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97508606A31D;
	Tue, 15 Dec 2026 21:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cdq37Anx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 061301F00936;
	Tue, 15 Dec 2026 21:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797371202;
	bh=lAVS+9Ycj92u3RcxnX/X0nJ+L0odGAxu0/rXTSyvBpo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Cdq37Anx5ZCbduuRBr56BqNxZclgBQpvhobrcIftomJUw9m/bz8kdttPLW1YHnggc
	 LCajiRBk9fOPPtXaSgyhxahSTvPgj+ItAkMkDBqwp4gDdp5oFoq8HDXoJCHtddogzF
	 sTEnb+x22kNSa7r6EyM4NzgNyjd4gLMRlDNuryyRhBonHi6leneubBtKHc6rD6zOsh
	 Mv9rPGAzN+ezdWJ8nOY2E3RV9uegMfZSAaZF2I9+1BJAhd3a+smzUM7BH+c1/L82De
	 oNCQLcX+KqfV8FRxs4XdX3fLGpnbow947fdLfGd1xTSsZY1Uiw4GAfVxMM05XyCzJ3
	 3NDwbyfr5cvEg==
Subject:
 Re: [PATCH v2] can: kvaser_usb: reject TX acknowledges for idle contexts
From: netdev-bot+sashiko@kernel.org
To: zhugl3@xiaopeng.com
Cc: mkl@pengutronix.de, mailhol@kernel.org, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, kuba@kernel.org
Date: Tue, 15 Dec 2026 21:46:41 +0000
Message-ID: <179737120153.3133.8648909115612879187@kernel.org>
In-Reply-To: <20261214082231.52693-1-zhugl3@xiaopeng.com>
References: <20261214082231.52693-1-zhugl3@xiaopeng.com>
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

Critical: 0 · High: 0 (2) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch does more than add an idle-context check.
- [Low] Removing the CMD_EXTENDED block from the top of
  kvaser_usb_hydra_tx_acknowledge() leaves the blank lines from before…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the new idle-
  context check relies on echo_index and echo_skb[] being serialized by…
- [High] This problem wasn't introduced by this patch, but the line the
  patch hardens against device-supplied ids, 'context =…

--

can: kvaser_usb: reject TX acknowledges for idle contexts

This patch makes the hydra and leaf TX acknowledge handlers drop
acknowledges whose context is idle (echo_index == max_tx_urbs). This
prevents an out of bounds read of echo_skb[]. It also moves the hydra one
shot failure handling and the leaf bus-off restart handling after the echo
handling, so spurious acknowledges skip them.

> diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c b/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> index 687911d764ded..a62a9aae5c801 100644
> --- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> +++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> @@ -1195,24 +1195,20 @@ static void kvaser_usb_hydra_tx_acknowledge(const struct kvaser_usb *dev,
>  	if (!netif_device_present(priv->netdev))
>  		return;
>  
> -	if (cmd->header.cmd_no == CMD_EXTENDED) {

[ ... ]

> -	}
>  

[Severity: Low]
This isn't a bug, but removing the CMD_EXTENDED block leaves two blank
lines in a row before the context assignment. checkpatch flags this as
"Please don't use multiple blank lines".

>  	context = &priv->tx_contexts[transid % dev->max_tx_urbs];

[Severity: High]
This isn't a bug introduced by this patch, but can this modulo divide by
zero?

dev->max_tx_urbs comes straight from the device. In
kvaser_usb_leaf_get_software_info_leaf() it is:

	dev->max_tx_urbs = le16_to_cpu(softinfo->max_outstanding_tx);

The USBcan path does the same. In kvaser_usb_hydra_get_software_info() it
is only clamped from above:

	dev->max_tx_urbs = min_t(unsigned int, KVASER_USB_MAX_TX_URBS,
				 le16_to_cpu(cmd.sw_info.max_outstanding_tx));

Nothing in kvaser_usb_probe() or kvaser_usb_init_one() rejects 0.
alloc_candev(struct_size(priv, tx_contexts, 0), 0) succeeds, so the netdev
gets registered. Once a bitrate is configured, kvaser_usb_setup_rx_urbs()
starts RX processing.

Suppose a device reports max_outstanding_tx = 0 and then sends a TX
acknowledge for a valid channel. The handler would evaluate transid % 0
here, or tid % 0 in kvaser_usb_leaf_tx_acknowledge(), in URB completion
context. The new echo_index check runs after the modulo, so it can't catch
this.

Would rejecting max_tx_urbs == 0 at probe time close this?

>  
>  	spin_lock_irqsave(&priv->tx_contexts_lock, irq_flags);
>  
> +	/* An idle context acknowledges nothing that was sent */
> +	if (context->echo_index == dev->max_tx_urbs) {
> +		spin_unlock_irqrestore(&priv->tx_contexts_lock, irq_flags);
> +		dev_err_ratelimited(&dev->intf->dev,
> +				    "Spurious TX acknowledge (transid %u)\n",
> +				    transid);
> +		return;
> +	}
> +
>  	skb = priv->can.echo_skb[context->echo_index];
>  	if (skb)
>  		skb_hwtstamps(skb)->hwtstamp = kvaser_usb_hydra_ktime_from_cmd(dev->cfg, cmd);

[Severity: High]
This is a pre-existing issue, but this check relies on tx_contexts_lock
serializing echo_index and echo_skb[]. Are there writers that bypass that
lock while this handler can still run?

kvaser_usb_close() does:

	/* reset tx contexts */
	kvaser_usb_unlink_tx_urbs(priv);

	priv->can.state = CAN_STATE_STOPPED;
	close_candev(priv->netdev);

kvaser_usb_reset_tx_urb_contexts() then writes, without tx_contexts_lock:

	priv->active_tx_contexts = 0;
	for (i = 0; i < max_tx_urbs; i++)
		priv->tx_contexts[i].echo_index = max_tx_urbs;

After that, close_candev()->can_flush_echo_skb() frees every echo_skb[i],
also without the lock. kvaser_usb_leaf_set_mode(CAN_MODE_START) and
can_restart() follow the same unlocked reset and flush pattern.

The RX URBs belong to the device and are only killed in
kvaser_usb_unlink_all_urbs() on disconnect. The ack handlers only check
netif_device_present(). So an ack can still be processed during close or
restart, for example a late ack after dev_stop_chip() times out, or an ack
from a misbehaving device:

CPU1 (URB completion)
kvaser_usb_hydra_tx_acknowledge()
  spin_lock_irqsave(&priv->tx_contexts_lock, irq_flags);
  context->echo_index == i, so the new check passes
  skb = priv->can.echo_skb[i];

CPU0
kvaser_usb_close()
  close_candev()
    can_flush_echo_skb()
      kfree_skb(echo_skb[i])

CPU1
  skb_hwtstamps(skb)->hwtstamp = ...

Can this write to a freed skb? Can it double free the skb if both
__can_get_echo_skb() and the flush pick up the same pointer?

There is a second problem. If the reset sets active_tx_contexts to 0
between the check and --priv->active_tx_contexts, the counter ends up at
-1. Nothing resets it on open, so the max_tx_urbs check in
kvaser_usb_start_xmit() would be off by one from then on. xmit could then
fall through to NETDEV_TX_BUSY.

> @@ -1223,6 +1219,20 @@ static void kvaser_usb_hydra_tx_acknowledge(const struct kvaser_usb *dev,
>  
>  	spin_unlock_irqrestore(&priv->tx_contexts_lock, irq_flags);
>  
> +	if (cmd->header.cmd_no == CMD_EXTENDED) {
> +		struct kvaser_cmd_ext *cmd_ext = (struct kvaser_cmd_ext *)cmd;
> +		u32 flags = le32_to_cpu(cmd_ext->tx_ack.flags);
> +
> +		if (flags & (KVASER_USB_HYDRA_CF_FLAG_OSM_NACK |
> +			     KVASER_USB_HYDRA_CF_FLAG_ABL)) {
> +			kvaser_usb_hydra_one_shot_fail(priv, cmd_ext);
> +			one_shot_fail = true;
> +		}

[Severity: Medium]
Does moving this block change the order of frames for legitimate
acknowledges, not only spurious ones?

Take an extended TX ack with KVASER_USB_HYDRA_CF_FLAG_OSM_NACK or
KVASER_USB_HYDRA_CF_FLAG_ABL set. Before this patch,
kvaser_usb_hydra_one_shot_fail() queued the CAN_ERR_BUSERROR error frame
with netif_rx() and bumped tx_errors before can_get_echo_skb() delivered
the echo. Now the echo is delivered, the context released and the queue
woken first. The error frame describing the failure arrives afterwards.

kvaser_usb_leaf_tx_acknowledge() reorders its bus-off restart block the
same way:

	if (priv->can.restart_ms && priv->can.state == CAN_STATE_BUS_OFF) {
		...
		cf->can_id |= CAN_ERR_RESTARTED;
		...
		netif_carrier_on(priv->netdev);

		priv->can.state = CAN_STATE_ERROR_ACTIVE;
	}

That block now runs after the echo has been delivered and
netif_wake_queue() has been called. At that point the state is still
CAN_STATE_BUS_OFF and the carrier is still off. The CAN_ERR_RESTARTED frame
now arrives after the echoed frame instead of before it.

Could the idle-context check be done first under tx_contexts_lock, with the
one shot and restart handling kept ahead of the echo handling as before?

The commit message says:

    The check comes before anything else the handlers do for an acknowledge

It doesn't mention that valid acknowledges now report error and restart
events in a different order. Since this is tagged for stable, should that
change be called out in the commit message, or avoided?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214082231.52693-1-zhugl3%40xiaopeng.com
