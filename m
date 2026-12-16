Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425574;
	b=W6CkSvzhWh3SbrCxonF+/W53tLN8axQCU6oCBz56Rdc2WYYaLS0Hy7A5KeAlr9csrBg6
	 Lz+zrQGHmWQsVxjcUGBn50WI8PEMb7T42A3dNect3SkGxxfnXX+R3D9o7XIOsxssKgUzU
	 1vOJdIPxdxKwLxMThd0qn1udTFYT44wHzPcX/cz3J2cbfnsMfhKoVX7jAxgxZ+0qrUEGC
	 +vhqJ7+P8h3r/x7NL1Dqb4GJDqbOhof3ULjkVLpVE+dGslABVIyW1h7LO9/MDJIRI2eGs
	 JK1BQ5JDNAjfV2FIQY/vcxWWSAykMiUPV1EQP14DMfk9+tU8P6VW2oiSRckxdm5mcfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425574;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8NUjQEj5jQfllixBZKYq03vll7CNM7bONvWGAo8vw9w=;
	b=B78q93fdTQDjP4eLlkLhat3Ebct1VaP4U4vXKUkvoxYFlZK7JRBqPiMBmhc6PtUuVKX8
	 3kHSsG9MWaf+5VJhsnjLJL7L1ANPVmSZIxMvccvjRSZgBWWIpis5aMXzhWJukzQHMH8U0
	 IOZsWMsvWkvp7qlniUjUNLsWVoG147MrmAA5pdYN+POce1yMX7Yui3EkvTmbUrFbmaDh3
	 BelqnH8try1yq+L3YHe6XDQItixkayXdU5E5+npUR0V0FwvIqvjj1qxZxz2NX3SonqWC6
	 mLNJsJZDaoUEh0Lu4MWhRUdvhho1YWxnsy3S5xCEs4JZTgABgV73GdI4D8QlfmJNKxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQQOihcO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29266606A324
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 12:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQQOihcO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83CE31F00936;
	Wed, 16 Dec 2026 12:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425573;
	bh=8NUjQEj5jQfllixBZKYq03vll7CNM7bONvWGAo8vw9w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FQQOihcOq1nf7LDVzn3DR4KD2lkb2nTHKTHdmiIa3y0yMiCujqyhoWqS2ys05cMu2
	 1ewqfM4bitJLUQ1ppIknpwWsDZKTxje7Nuzomt3/CNgnlNEDkuFQDj6HQV2zmsAw67
	 wpnRWG7pQ/TSHg+1XBzjpKk8V5qYOxHOCqVV50qJUV17THRKDt0LhgIZRI8X/OgxFg
	 q7TbwwkZZXpb2JHv9TECjjs6f9wfGF2lD35knam+arVtZivwQY1wxYwyHcOoyYPoFJ
	 fRlzt7HTUVsPyTVZ7VMgHi7WBCsqJW/O0s5wcqn8SM92YBzBt5CaLXX3yg1upDtJRU
	 xP8oh85ujMBsg==
Subject: Re: [PATCH can-next v3 6/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): new function to validate the host frame
 header
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, max@schneidersoft.net, wg@grandegger.com,
 kernel@pengutronix.de, linux-can@vger.kernel.org, kuba@kernel.org
Date: Wed, 16 Dec 2026 12:52:53 +0000
Message-ID: <179742557309.3133.391169670932290846@kernel.org>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-6-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-6-1844aebdb3da@pengutronix.de>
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

Critical: 0 · High: 3 · Medium: 0 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] A frame with an out-of-range Echo ID now reaches the
  check_overflow block before the length check, which can lead to an…
- [High] gs_usb_get_gs_can() no longer drops frames for a channel whose
  netdev is detached or not running.
- [High] can: gs_usb: missing return NULL in gs_usb_get_gs_can() on
  stopped netdev
- [Low] The subject line and first paragraph are inaccurate.

Pre-existing issues:
- [Medium] tx_ctx_lock does not make the TX context lookup and its use
  atomic.

--

can: gs_usb: gs_usb_host_frame_header_valid(): new function to validate the host frame header

This patch moves the out of range Echo ID check from
gs_usb_receive_bulk_callback() into gs_usb_host_frame_header_valid(). The
Echo ID is now checked before the frame length. It also rate limits the
unused Echo ID message, and frames with invalid or unused Echo IDs now go
to the RX overflow check instead of having the URB resubmitted directly.

> can: gs_usb: gs_usb_host_frame_header_valid(): new function to validate the host frame header
>
> Add a new function gs_usb_host_frame_header_valid() to validate the header
> of the struct gs_host_frame of the received URB.
>
> Move the check for struct gs_host_frame_header::echo_id into the new
> function.

[Severity: Low]
Is the subject accurate? gs_usb_host_frame_header_valid() already exists
in the parent commit. It was added by "can: gs_usb:
gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC", which
uses the same "Add a new function" sentence. The hunk header in this diff
also shows the function is already there:

  @@ -644,6 +644,16 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,

This patch only adds the Echo ID range check to it.

The changelog says the echo_id check is moved, but two checks are removed.
One is the hf->echo_id >= GS_MAX_TX_URBS test in
gs_usb_receive_bulk_callback(). The other is the id < GS_MAX_TX_URBS guard
inside gs_get_tx_context(). That helper now indexes dev->tx_context[id]
unconditionally, and the new caller contract appears only in a code
comment.

This is safe today. The only caller reaches gs_get_tx_context() after
gs_usb_host_frame_header_valid() has already rejected out of range values.

Could the subject and changelog say that the existing function is being
extended, and mention that the bounds check in gs_get_tx_context() is
dropped?

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 3a873635d1995..8614378aa5a71 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -384,20 +384,20 @@ static void gs_free_tx_context(struct gs_tx_context *txc)
>  }
>  
>  /* Get a tx context by id.
> + * Caller has to ensure that @id is < GS_MAX_TX_URBS.
>   */
>  static struct gs_tx_context *gs_get_tx_context(struct gs_can *dev,
>  					       unsigned int id)
>  {
>  	unsigned long flags;
>  
> -	if (id < GS_MAX_TX_URBS) {
> -		spin_lock_irqsave(&dev->tx_ctx_lock, flags);
> -		if (dev->tx_context[id].echo_id == id) {
> -			spin_unlock_irqrestore(&dev->tx_ctx_lock, flags);
> -			return &dev->tx_context[id];
> -		}
> +	spin_lock_irqsave(&dev->tx_ctx_lock, flags);
> +	if (dev->tx_context[id].echo_id == id) {
>  		spin_unlock_irqrestore(&dev->tx_ctx_lock, flags);
> +		return &dev->tx_context[id];
>  	}
> +	spin_unlock_irqrestore(&dev->tx_ctx_lock, flags);
> +
>  	return NULL;
>  }

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch.
tx_ctx_lock in gs_get_tx_context() covers only the check. The returned
context is used and freed after the lock is dropped.

In gs_usb_receive_bulk_callback(), the echo path runs without the lock:

	skb = dev->can.echo_skb[hf->echo_id];
	stats->tx_packets++;
	stats->tx_bytes += gs_usb_get_echo_skb(dev, skb, hf);
	gs_free_tx_context(txc);

	atomic_dec(&dev->active_tx_urbs);

gs_free_tx_context() is a plain unlocked store:

	txc->echo_id = GS_MAX_TX_URBS;

gs_alloc_tx_context() reads and writes the same field under tx_ctx_lock.

Suppose a buggy device sends an echo for a slot after gs_can_start_xmit()
has claimed it with gs_alloc_tx_context(), but before can_put_echo_skb()
and atomic_inc() run. Can the slot be freed early in that case?

If so, active_tx_urbs would briefly go negative. The slot could also be
reallocated while the first URB is still in flight. That would give
"echo_skb occupied" errors and wrong TX accounting.

[ ... ]

> @@ -644,6 +644,16 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
>  	struct net_device_stats *stats = &netdev->stats;
>  	bool valid = true;
>  
> +	if (header->echo_id >= GS_MAX_TX_URBS &&
> +	    header->echo_id < GS_HOST_FRAME_ECHO_ID_RX) {
> +		if (net_ratelimit())
> +			netdev_err(netdev,
> +				   "out of range Echo ID (echo_id=%u (0x%08x), max_echo_id=%u)\n",
> +				   header->echo_id, header->echo_id, GS_MAX_TX_URBS - 1);
> +
> +		return false;
> +	}

[Severity: High]
Can this false return lead to an out-of-bounds read of the hardware
timestamp?

In gs_usb_receive_bulk_callback(), a false return jumps to check_overflow
before the length is validated:

	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
		goto check_overflow;

	data_length = gs_usb_get_rx_data_length(dev, hf, urb->actual_length);

At this point gs_usb_get_gs_can() has only checked that actual_length is
at least sizeof(*header), which is 12 bytes.

hf->flags comes from the device. If GS_CAN_FLAG_OVERFLOW is set, the
check_overflow block calls gs_usb_rx_offload(dev, skb, hf). With
GS_CAN_FEATURE_HW_TIMESTAMP, that ends up in gs_usb_set_timestamp():

	if (hf->flags & GS_CAN_FLAG_FD)
		timestamp = le32_to_cpu(hf->canfd_ts->timestamp_us);
	else
		timestamp = le32_to_cpu(hf->classic_can_ts->timestamp_us);

Neither read is checked against actual_length or the buffer size.

When every channel on a device is non-FD with HW timestamps, gs_usb_probe()
sizes the RX buffer as:

	hf_size_rx = struct_size(hf, classic_can_ts, 1);

That is 24 bytes. A 12-byte frame with echo_id=10 and flags set to
GS_CAN_FLAG_OVERFLOW | GS_CAN_FLAG_FD would then read 4 bytes at offset 76
of a 24-byte kmalloc buffer.

Even when the read stays inside the buffer, the bytes past actual_length
are stale data from earlier transfers. On the first completion they are
uninitialized heap memory, because gs_can_open() allocates the buffer with
kmalloc() without zeroing it. The value is stored in skb_hwtstamps() and
can reach userspace through SO_TIMESTAMPING.

The DLC check added by "can: gs_usb: gs_usb_host_frame_header_valid():
drop CAN frames with invalid DLC" already made this path reachable. This
patch adds the out of range Echo ID as a second trigger. The later "can:
gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed data
length" adds short reads as a third. The issue is still present at the end
of the series.

In the baseline, every frame that reached check_overflow had already
passed the minimum_length check, which covers the timestamp field.

Should the check_overflow path avoid reading the timestamp for frames that
failed validation?

[ ... ]

> @@ -788,21 +798,16 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
>  
>  		gs_usb_rx_offload(dev, skb, hf);
>  	} else { /* echo_id == hf->echo_id */
> -		if (hf->echo_id >= GS_MAX_TX_URBS) {
> -			netdev_err(netdev,
> -				   "Unexpected out of range echo id %u\n",
> -				   hf->echo_id);
> -			goto resubmit_urb;
> -		}
> -
>  		txc = gs_get_tx_context(dev, hf->echo_id);
>  
>  		/* bad devices send bad echo_ids. */
>  		if (!txc) {
> -			netdev_err(netdev,
> -				   "Unexpected unused echo id %u\n",
> -				   hf->echo_id);
> -			goto resubmit_urb;
> +			if (net_ratelimit())
> +				netdev_err(netdev,
> +					   "unexpected unused Echo ID (echo_id=%u (0x%08x))\n",
> +					   hf->echo_id, hf->echo_id);
> +
> +			goto check_overflow;
>  		}

[Severity: High]
The root cause is not in this patch. In the earlier commit "can:
gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can",
the netif checks in gs_usb_get_gs_can() lost their bail-out:

	if (!netif_device_present(netdev) || !netif_running(netdev))
		netdev->stats.rx_dropped++;

	return dev;

There is no return NULL, so gs_usb_receive_bulk_callback() carries on
for a channel that is down or detached, after the frame has already
been counted in rx_dropped.

The RX URBs on parent->rx_submitted are shared by all channels and stay
submitted while parent->active_channels is non-zero. On a multi-channel
adapter this is hit whenever one channel is down and another is up, and
also during close and USB detach.

>From there, gs_update_state() can move dev->can.state away from
CAN_STATE_STOPPED. RX and overflow skbs are queued into dev->offload
after can_rx_offload_disable(), or before NAPI was ever enabled. Nothing
drains that queue, so up to skb_queue_len_max + 1 skbs stay pinned and
get delivered as stale frames on the next open.

For echo frames, netif_wake_queue() is called on a stopped interface,
and the echo handling races with gs_can_close(), which resets
dev->tx_context[] without tx_ctx_lock and then flushes
dev->can.echo_skb[] in close_candev(). Could the echo skb be freed
twice, or used after close_candev() has freed it?

This patch widens that window. An unused Echo ID no longer resubmits
the URB directly but goes to check_overflow. Every echo for a channel
whose tx_context[] was already reset now reaches
can_rx_offload_irq_finish(&dev->offload), and gs_usb_rx_offload() too
when GS_CAN_FLAG_OVERFLOW is set.

Neither of the later patches in this series changes gs_usb_get_gs_can().
Should the if statement get braces and a return NULL, as the message of
that commit ("In case of an error re-submit the URB") describes?

[Severity: High]
Are frames for a closed channel still processed here? The earlier commit
"can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct
gs_can" in this series changed gs_usb_get_gs_can() to:

	if (!netif_device_present(netdev) || !netif_running(netdev))
		netdev->stats.rx_dropped++;

	return dev;

The baseline used goto resubmit_urb for both conditions. That commit's
message says "In case of an error re-submit the URB", but there is no
return NULL here.

This patch widens what runs for a closed channel. After gs_can_close() has
reset tx_context, every echo for that channel is "unused". Those echoes
now go through check_overflow, gs_usb_rx_offload() and
can_rx_offload_irq_finish(&dev->offload), instead of the URB being
resubmitted directly.

On a multi-channel device, the RX URBs stay active while another channel
is open, because gs_can_close() only kills them when the last channel
closes:

	parent->active_channels--;
	if (!parent->active_channels) {
		usb_kill_anchored_urbs(&parent->rx_submitted);

Can this race with ndo_stop? Take channel A open and channel B with TX
frames in flight, then run "ip link set canB down":

CPU0 (gs_can_close(canB))         CPU1 (RX completion for canB)
  gs_cmd_reset()
                                    gs_usb_get_gs_can() returns dev
                                    gs_get_tx_context() returns txc
  reset tx_context[]
  close_candev()
    can_flush_echo_skb()            gs_usb_get_echo_skb()
      kfree_skb(echo_skb[i])          __can_get_echo_skb()
      echo_skb[i] = NULL                takes echo_skb[idx]

No lock covers priv->echo_skb[]. Could this cause a use-after-free or a
double free of the echo skb? In the baseline, the netif_running() bail-out
kept RX processing out of this window.

Separately, normal RX and overflow frames for a closed or never-opened
channel get queued into dev->offload after can_rx_offload_disable(). They
can pile up and be delivered as stale frames on the next open.
gs_update_state() can also change can.state on a stopped device.

This is still unfixed at the end of the series. Should gs_usb_get_gs_can()
return NULL in this case, as that earlier commit message describes?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da%40pengutronix.de
