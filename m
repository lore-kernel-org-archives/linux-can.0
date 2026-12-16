Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425576;
	b=eNxWHNHdd3xD6uwYr3QXqNSiJaguoAtSUuRj7KtIF1E86ZOHUkoE03VN5H7QjPu34BFe
	 QnYUrAhiF3vJJYdr5dS5Yh3KzYEwCnFQnZliVKLlAimX0a4Eg3w3IEVrZ3HK9AjF2JCIF
	 utRMmI4QZ56QbDRGZ9+rvDqoxOscLf1xVMsfPL8jS6RYqU68ULMLAxOvp174b5SFdt8lb
	 DMAEbfGKFlA3T/Dyvruvr1l89NlRj/4IYfWNbP2V64HZ5YtC07Dtp5LmePP8OwOFZSMNQ
	 1IbespgnI1XxIyUNki8E9Bpt5mbIVvQ/CN0oSUss5ZY/JET6ExtHj09vpUcSGwWcTaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425576;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vI4OdOoyEEgpkMATxbc5OqFtfHICPLgXrpBWxhSWYQw=;
	b=IkGAsRZlu8Dgts8Nu/Tis7kPLgcep8O8jr5a6I+lB0LUB8S+Lq6t4MS0i1Xpfa6FWDED
	 r6YTtWDZkQQ9/ujLBcWbkgtJhRvCnU44J2sW9bYaPaCy+XJHWuNYh7ey7g2LwzWn9BSIg
	 3uyOYNX/571qNrud7IphqE1hPxNwP/uRWXHqkVC8G3isZcFvrMRZmLq+1PDyFAgzMW8wR
	 jvi/8cBMizG3zi+hWIVYQD9Rxm7KIycc41nH7hOVzrHTbeU+hU4kWT3JNFPAUmudmRAoY
	 xmtE07UP/dCGz0q0qgPIVE0+mRYbSQ+2XPFVPl4FcGfRSG4hGA8k4oMkzyGGZy2SO9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAq5qlMG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17EE606A32C
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 12:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAq5qlMG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6629B1F01565;
	Wed, 16 Dec 2026 12:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425575;
	bh=vI4OdOoyEEgpkMATxbc5OqFtfHICPLgXrpBWxhSWYQw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AAq5qlMGyoS7YLYCNRSGB2s5zkOL4s6d/UP/ctYhCJPXV8a2PrLMOWjf2boQqU4dd
	 3Z8DHT6DmHhEJ0TxweV+6e6lQS6BikYP64I+obb573t+/8kr9lkRn+cngH7e17k3Cw
	 b56rZqnzvM83WFMkzIVqghHPNOQfUNVM728Fm6e4sdQ/VFBKkZ+qvrCcoABSQg4173
	 ZMlIALDpUD0DLMN58wt22tW9x/ss9UBgsL7HwNEBB5Fc2XIqo3NZ/c43NhL6YEJCfu
	 MNZjbbk6tZNVTD1JehBvQPu+/pEoXYnS4ztUPQcOqRr00bR3f4x0vL7r8+1qhnbfjh
	 u+C8f0PxKGgig==
Subject: Re: [PATCH can-next v3 8/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop invalid CAN error frames
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, max@schneidersoft.net, wg@grandegger.com,
 kernel@pengutronix.de, linux-can@vger.kernel.org, kuba@kernel.org
Date: Wed, 16 Dec 2026 12:52:55 +0000
Message-ID: <179742557500.3133.1146319992785027725@kernel.org>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-8-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-8-1844aebdb3da@pengutronix.de>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Heap out-of-bounds read in gs_usb_set_timestamp() on the
  check_overflow path for frames that were rejected as invalid.
- [High] can: gs_usb: missing return NULL in gs_usb_get_gs_can() causes
  close UAF race
- [High] can: gs_usb: OOB and uninitialized read in
  gs_usb_set_timestamp() on overflow

--

can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames

This commit makes gs_usb_host_frame_header_valid() reject received CAN
error frames that have the RTR flag or the CAN-FD flag set. Rejected
frames do not resubmit the URB directly. They go to the check_overflow
path, so the RX overflow flag in the host frame is still evaluated.

Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 6d50abfec9c88..eddc3b90a8cdb 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -697,6 +697,22 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
>  				   header->can_dlc, CAN_MAX_RAW_DLC);
>  
>  		valid = false;
> +	} else if (header->can_id & cpu_to_le32(CAN_ERR_FLAG)) {

[Severity: High]
This isn't added by this patch, but it is still there at the end of
the series and the new error frame checks sit behind it.

Does gs_usb_get_gs_can() still return NULL for a channel that is down
or detached?

Earlier in the series the netif_device_present() and netif_running()
checks moved from gs_usb_receive_bulk_callback() into
gs_usb_get_gs_can(), but the branch now only bumps the counter and
falls through:

drivers/net/can/usb/gs_usb.c:gs_usb_get_gs_can() {
    ...
	if (!netif_device_present(netdev) || !netif_running(netdev))
		netdev->stats.rx_dropped++;

	return dev;
}

In the baseline tree both conditions jumped to resubmit_urb. Now
gs_usb_receive_bulk_callback() gets a valid dev back and continues
with gs_usb_host_frame_header_valid(), gs_update_state(),
gs_usb_rx_offload() and the echo handling for a channel that is not
running.

On a multi-channel device where another channel stays open,
gs_can_close() leaves parent->rx_submitted alone because
parent->active_channels is still non-zero, so RX completions for the
channel being closed keep arriving while it is torn down. An echo
frame can then race with the close path:

CPU0 (RX completion)                CPU1 (ip link set canX down)
gs_usb_receive_bulk_callback()
  gs_usb_get_gs_can() returns dev
  skb = dev->can.echo_skb[id]
                                    gs_can_close()
                                      atomic_set(active_tx_urbs, 0)
                                      close_candev()
                                        can_flush_echo_skb()
                                          kfree_skb()
  gs_usb_get_echo_skb(dev, skb, hf)
  atomic_dec(&dev->active_tx_urbs)
  netif_wake_queue(netdev)

gs_usb_get_echo_skb() then stores the hardware timestamp into an skb
that can_flush_echo_skb() already freed, and __can_get_echo_skb()
races with the flush on the same echo_skb slot, so this is a
use-after-free or a double free. atomic_dec() after the atomic_set()
leaves dev->active_tx_urbs negative, and netif_wake_queue() restarts
the queue of a stopped interface. gs_can_close() also resets
dev->tx_context[] without dev->tx_ctx_lock while gs_free_tx_context()
may run on the other CPU.

Even without an echo frame, gs_update_state() can move dev->can.state
away from CAN_STATE_STOPPED, and gs_usb_rx_offload() queues skbs and
calls can_rx_offload_irq_finish() on an offload that
can_rx_offload_disable() has already shut down. In-flight URBs after
gs_usb_netif_device_detach_all() on -ENODEV take the same path.

Was a return NULL meant to be in that branch? That would match the
baseline behaviour of resubmitting the URB without touching the
channel.

[ ... ]

> +		if (header->flags & GS_CAN_FLAG_FD) {
> +			if (net_ratelimit())
> +				netdev_err(netdev,
> +					   "invalid CAN-FD flag in CAN error frame\n");
> +
> +			valid = false;
> +		}

[Severity: High]
Can a rejected error frame make gs_usb_set_timestamp() read past the
RX buffer?

When gs_usb_host_frame_header_valid() returns false,
gs_usb_receive_bulk_callback() jumps to check_overflow and
gs_usb_get_rx_data_length() is never called. The only check on
urb->actual_length done by then is the sizeof(*header) check in
gs_usb_get_gs_can().

If the frame also has GS_CAN_FLAG_OVERFLOW set, check_overflow
allocates an error skb and calls gs_usb_rx_offload(dev, skb, hf). With
GS_CAN_FEATURE_HW_TIMESTAMP that reaches gs_usb_set_timestamp(), which
picks the timestamp offset from the same flags field:

drivers/net/can/usb/gs_usb.c:gs_usb_set_timestamp() {
    ...
	if (hf->flags & GS_CAN_FLAG_FD)
		timestamp = le32_to_cpu(hf->canfd_ts->timestamp_us);
	else
		timestamp = le32_to_cpu(hf->classic_can_ts->timestamp_us);
    ...
}

A CAN error frame with GS_CAN_FLAG_FD | GS_CAN_FLAG_OVERFLOW is
exactly what the new check rejects, and GS_CAN_FLAG_FD is still set
when gs_usb_set_timestamp() looks at it. On a CAN-CC only device with
hardware timestamps, gs_usb_probe() sets parent->hf_size_rx to
struct_size(hf, classic_can_ts, 1), which is 24 bytes, and
gs_can_open() allocates each RX buffer with
kmalloc(dev->parent->hf_size_rx). Reading canfd_ts->timestamp_us at
offset 76 lands about 52 bytes past the end of that allocation. A
mixed device, for example a CAN-FD channel without timestamps (76
bytes) next to a CAN-CC channel with timestamps, reads 4 bytes past
the end.

The RTR case is related. A short URB of 12 to 19 bytes carrying
CAN_ERR_FLAG | CAN_RTR_FLAG and GS_CAN_FLAG_OVERFLOW is rejected
here, and the classic_can_ts->timestamp_us read at offset 20 is
beyond urb->actual_length. The RX buffer comes from kmalloc() and is
not cleared, so the timestamp is uninitialized or stale heap data
from an earlier transfer. That value is used to order the skb in
can_rx_offload_queue_timestamp() and is copied into skb_hwtstamps(),
so it reaches SO_TIMESTAMPING users. The data_length < 0 path from
gs_usb_get_rx_data_length() goes to check_overflow the same way.

In the baseline tree check_overflow was only reached once
urb->actual_length had been checked against the minimum length for
the frame layout, so neither read was possible before this series.

Would it be better to queue the overflow error skb without the device
timestamp when the frame failed validation, or to only take the
timestamp once actual_length is known to cover it and to fit within
parent->hf_size_rx?

[Severity: High]
Can this lead to a heap out-of-bounds read in gs_usb_set_timestamp()?

When this check returns false, gs_usb_receive_bulk_callback() jumps to
check_overflow. That jump skips gs_usb_get_rx_data_length(), so the only
check done on urb->actual_length is against sizeof(header):

drivers/net/can/usb/gs_usb.c:gs_usb_receive_bulk_callback() {
    ...
	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
		goto check_overflow;
    ...
check_overflow:
	if (hf->flags & GS_CAN_FLAG_OVERFLOW) {
		...
		gs_usb_rx_offload(dev, skb, hf);
	}
    ...
}

If the device also sets GS_CAN_FLAG_OVERFLOW and the channel has
GS_CAN_FEATURE_HW_TIMESTAMP, the call chain is
gs_usb_rx_offload()->gs_usb_set_timestamp(). That function picks the
layout from the same GS_CAN_FLAG_FD bit that was just rejected:

drivers/net/can/usb/gs_usb.c:gs_usb_set_timestamp() {
    ...
	if (hf->flags & GS_CAN_FLAG_FD)
		timestamp = le32_to_cpu(hf->canfd_ts->timestamp_us);
	else
		timestamp = le32_to_cpu(hf->classic_can_ts->timestamp_us);
    ...
}

On a device whose channels are all CAN-CC with HW timestamps,
gs_usb_probe() sets the RX buffer size like this:

	if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
		hf_size_rx = struct_size(hf, classic_can_ts, 1);

That is 24 bytes, and gs_can_open() allocates the buffer with
kmalloc(dev->parent->hf_size_rx). The canfd_ts->timestamp_us read is at
offset 76, about 52 bytes past the end of that slab object.

A mixed device can hit the same problem. One example is a CAN-FD channel
without timestamps (76 byte buffer) next to a CAN-CC channel with
timestamps.

The value that is read becomes the skb hardware timestamp, so it can reach
user space. When the buffer is large enough, the read still goes past
urb->actual_length, so the timestamp is stale data.

In the baseline tree, invalid frames went to resubmit_urb. check_overflow
was only reached after gs_usb_get_minimum_rx_length() had checked
actual_length against struct_size(hf, canfd_ts, 1) for FD-flagged frames.

Earlier patches in this series also route invalid frames to
check_overflow: invalid DLC, invalid echo ID, and a short length from
gs_usb_get_rx_data_length(). This patch adds one more case, and the
problem is still there at the end of the series.

Would it make sense to queue the overflow error skb without the device
timestamp on this path? Other options are to bound the canfd_ts and
classic_can_ts reads by parent->hf_size_rx and urb->actual_length in
gs_usb_set_timestamp(), or to ignore GS_CAN_FLAG_FD on channels that are
not FD-capable.

>  	}
>  
>  	if (!valid)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da%40pengutronix.de
