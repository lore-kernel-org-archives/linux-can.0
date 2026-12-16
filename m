Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425573;
	b=VzZ4IY25XGMSx48yzyTgJzJ9s6rjebs2mhnk96+2bB+Oog8Zr4sGGgQp5eefzwitfHg+
	 PU9D3h/PRtaCDpclQ/HddzgRg9K0UggTx7GsBDPA0dl2wHyDcI6Ini9ruQwlDDLDjTsq8
	 dxYAPA4aOjJUuM2DYYTKP9u2Wbl1KimKSWHQsHPboc6b/V41TGJObMQ4OCrxZUpU6xhvt
	 Z0lHqK1ZSIOks2KpSK2Qi6HbHSQg4DfZYRSJH9NkWoAq429HHS+E8c6ULyk9xJZOuxXfd
	 +CCG4JxbdKJMWT4ZbFtu7TlQllHp7zIxBMsj7vYYNuE/VjsUAleyJ+0ZyHTKRh0bu3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425573;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0MQkntt6vQGMnBvmzYjRQ6uSoJ5C2Z3gtjT9vKYHhlg=;
	b=Fk4/FwlrOEcKbVmUyDHYeX/aeOx/lKNnpYZh00LB9L8TWZLxNLQT2zkUEZNsNwktfck6
	 Q0gDqt8irCaVv770PcGNHBDcgvP427MLPUL7dDxEQcYh4guDytGXtMh+95zjKaYb+ue62
	 s695lT4FkFpdLReQvjn1s9xMoNIV7WZATBUEHSqgbXfR3pRBiFLNzIgAdrWLlj3I256Ci
	 J48MY8Xr9QglVMmtxaDXQpudHc6SyWeSoU3Y4iMAPcMjfaDVGPdbrPzZsvd34gHe7QZ1K
	 +AQVTKo2xqvV+EoyEytPI5XfgFosGurmeGpFNNYUHq3+oEqr1Yitb7v0RLlsyH/WEQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJyHkV3f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8E8606A320
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 12:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJyHkV3f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82F191F00936;
	Wed, 16 Dec 2026 12:52:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425572;
	bh=0MQkntt6vQGMnBvmzYjRQ6uSoJ5C2Z3gtjT9vKYHhlg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DJyHkV3fgbZ0jxNx7ODt6fmpfyGR9YU1B6eTV3xR50aLoSsWl1Dippge8JvOjwdDq
	 Uy5yItfLwwDAsmD8r9nkCvrOeqyYuH23uRm8QbnC+zogDMtm7jyU1fqvmEL3S1fUaV
	 ta37bIHdhvBZ5o8WiPEOr4Y7YNUZkT/87u+8olBxfpXfwCdg/5tIufUWUJre+BfgKl
	 YwsiiwBkzIDWpSHWvTZxN3CeReZEgQW7c2grE/Ha5GvA7UrCneVD/yOgt6bLFHC2wY
	 a+xj//kZeLzJuVRlcqadBlUO1TaEJejr3mvAx9VRoF5xAmgWj6RedrJAEt3KafOop3
	 LlV5fUTrBcVaA==
Subject: Re: [PATCH can-next v3 5/8] can: gs_usb: gs_usb_get_gs_can():
 consolidate validation of struct gs_can
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, max@schneidersoft.net, wg@grandegger.com,
 kernel@pengutronix.de, linux-can@vger.kernel.org, kuba@kernel.org
Date: Wed, 16 Dec 2026 12:52:52 +0000
Message-ID: <179742557208.3133.368946257624708276@kernel.org>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-5-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-5-1844aebdb3da@pengutronix.de>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch is described as a readability refactor, but it removes
  the RX callback's gate for inactive interfaces.
- [Medium] can: gs_usb: OOB timestamp read when invalid DLC skips length
  check

--

can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can

This commit moves three checks out of gs_usb_receive_bulk_callback() and
into a new helper, gs_usb_get_gs_can(): the short read check, the channel
range check, and the netif_device_present()/netif_running() checks. The
helper is meant to return NULL on error so the caller re-submits the URB.
It also bumps rx_dropped when the interface is not present or not running.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index a2fcf040a1e17..3a873635d1995 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -669,6 +669,38 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
>  	return valid;
>  }
>  
> +static struct gs_can *
> +gs_usb_get_gs_can(const struct gs_usb *parent,
> +		  const struct gs_host_frame_header *header, u32 actual_length)
> +{

[ ... ]

> +	struct gs_can *dev = parent->canch[header->channel];
> +	struct net_device *netdev = dev->netdev;
> +
> +	if (!netif_device_present(netdev) || !netif_running(netdev))
> +		netdev->stats.rx_dropped++;
> +
> +	return dev;
> +}

[Severity: High]
Should this branch also return NULL? As written, gs_usb_get_gs_can()
increments rx_dropped and then returns dev anyway. The caller drops the
frame only when the helper returns NULL:

	dev = gs_usb_get_gs_can(parent, &hf->header, urb->actual_length);
	if (!dev)
		goto resubmit_urb;

The patch also removes the old checks from gs_usb_receive_bulk_callback():

-	if (!netif_device_present(netdev))
-		goto resubmit_urb;
-
-	if (!netif_running(netdev))
-		goto resubmit_urb;

As a result, frames for a channel that is closed, was never opened, or is
detached are now fully processed instead of dropped. The commit message
says the helper will "return a struct gs_can pointer on success, or NULL
on error" and "In case of an error re-submit the URB".

Normal use can reach this path. All channels share the RX URBs in
parent->rx_submitted, and gs_can_close() kills them only once
parent->active_channels drops to 0. On a multi-channel adapter with one
channel up, frames for a down channel end up here. The USB device also
chooses the channel value in the header.

Some of the effects:

RX data and error frames are allocated and queued through
gs_usb_rx_offload(). The target rx_offload has its NAPI disabled, either
by can_rx_offload_disable() in gs_can_close() or because it was never
enabled. In that state napi_schedule() in can_rx_offload_irq_finish() does
nothing. The skbs pile up in offload->skb_queue and are delivered stale on
the next open.

gs_update_state() can change dev->can.state and can_stats after
gs_can_close() has set CAN_STATE_STOPPED and reset the channel.

The echo path can run while gs_can_close() is blocked in gs_cmd_reset().
At that point active_tx_urbs is already 0 and the tx_context reset loop
has not run yet:

gs_can_close()
    usb_kill_anchored_urbs(&dev->tx_submitted);
    atomic_set(&dev->active_tx_urbs, 0);
    dev->can.state = CAN_STATE_STOPPED;
    gs_cmd_reset(dev);

gs_usb_receive_bulk_callback()
    txc = gs_get_tx_context(dev, hf->echo_id);  /* still valid */
    ...
    atomic_dec(&dev->active_tx_urbs);           /* goes negative */
    netif_wake_queue(netdev);

gs_can_open() does not reset active_tx_urbs. The GS_MAX_TX_URBS check in
gs_can_start_xmit() would then be off in later sessions. The callback also
calls netif_wake_queue() on a netdev that is closing.

The same echo path reads and clears dev->can.echo_skb[] through
gs_usb_get_echo_skb() without a lock. Can that race with
close_candev()->can_flush_echo_skb() freeing the same entries?

Before this patch, the callback never reached this code for a closing
netdev. __dev_close_many() clears __LINK_STATE_START and then calls
synchronize_net(), so the netif_running() check sent it to resubmit_urb.

rx_dropped is also incremented for frames that are then delivered and
counted again in rx_packets or tx_packets.

The later commit in this series, "can: gs_usb:
gs_usb_host_frame_header_valid(): drop invalid CAN error frames", still
has the same fall-through in the helper.

Would something like this match what the commit message describes?

	if (!netif_device_present(netdev) || !netif_running(netdev)) {
		netdev->stats.rx_dropped++;
		return NULL;
	}

[ ... ]

> @@ -696,35 +728,13 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
>  		return;
>  	}
>  
> -	minimum_length = sizeof(hf->header);
> -	if (urb->actual_length < minimum_length) {
> -		dev_err_ratelimited(&parent->udev->dev,
> -				    "short read (actual_length=%u, minimum_length=%u)\n",
> -				    urb->actual_length, minimum_length);
> -
> +	dev = gs_usb_get_gs_can(parent, &hf->header, urb->actual_length);
> +	if (!dev)
>  		goto resubmit_urb;
> -	}
> -
> -	/* device reports out of range channel id */
> -	if (hf->channel >= parent->channel_cnt) {
> -		dev_err_ratelimited(&parent->udev->dev,
> -				    "channel number out of range (channel=%u, channel_cnt=%u)\n",
> -				    hf->channel, parent->channel_cnt);
> -
> -		goto resubmit_urb;
> -	}
> -
> -	dev = parent->canch[hf->channel];
>  
>  	netdev = dev->netdev;
>  	stats = &netdev->stats;
>  
> -	if (!netif_device_present(netdev))
> -		goto resubmit_urb;
> -
> -	if (!netif_running(netdev))
> -		goto resubmit_urb;
> -
>  	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
>  		goto check_overflow;
>  
>

[Severity: Medium]
This isn't introduced by this patch. It came in earlier in the series
and is still present at the end of it, but this is where the RX length
checks get consolidated, so I'm raising it here.

gs_usb_get_gs_can() only guarantees that urb->actual_length covers
struct gs_host_frame_header, i.e. 12 bytes. If the device sends a frame
with echo_id == GS_HOST_FRAME_ECHO_ID_RX and can_dlc > CAN_MAX_RAW_DLC,
gs_usb_host_frame_header_valid() returns false and the callback jumps
straight to check_overflow. That skips gs_usb_get_minimum_rx_length()
and the urb->actual_length < minimum_length check.

If the same frame also has GS_CAN_FLAG_OVERFLOW set, check_overflow
allocates an error skb and calls gs_usb_rx_offload(dev, skb, hf). With
GS_CAN_FEATURE_HW_TIMESTAMP enabled, that ends up in
gs_usb_set_timestamp(), which reads hf->canfd_ts->timestamp_us when
GS_CAN_FLAG_FD is set and hf->classic_can_ts->timestamp_us otherwise.
Which one is read depends only on the flags the device sent.

On a classic CAN only adapter with hardware timestamps, gs_usb_probe()
sets parent->hf_size_rx to struct_size(hf, classic_can_ts, 1), which is
24 bytes, and gs_can_open() allocates the RX buffers with kmalloc() of
that size. A frame with GS_CAN_FLAG_FD | GS_CAN_FLAG_OVERFLOW set and an
out of range DLC makes gs_usb_set_timestamp() read bytes 76..79, past
the end of the 24 byte allocation.

Without the FD flag, or on an FD capable adapter, a short transfer still
makes gs_usb_set_timestamp() read the timestamp from beyond
urb->actual_length. Those bytes are uninitialized or left over from an
earlier transfer, and they end up in skb_hwtstamps(skb)->hwtstamp where
SO_TIMESTAMPING users can see them.

This needs a misbehaving device, but rejecting malformed frames from the
device is what this series is about. As far as I can tell, the later
patch in this series that sends short reads to check_overflow has the
same problem.

How would you like to handle this? One option is to check
urb->actual_length against the timestamped frame size before calling
gs_usb_rx_offload() on the overflow path. Another is to not take a
hardware timestamp at all from frames that failed header validation.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da%40pengutronix.de
