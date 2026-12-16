Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425575;
	b=seE+MFtmX+woSu4DVEcxMtCIFd4fhTTfN+TVCIy1Qb9CiuCwvQow6qpusv9spI4NAljo
	 /2jaDN1Q6ZwOnLlZNoFEvg8E1vaE8W4qqV5GLM+MSqpCYTy4qkVFGPXOg/RzaJ16PGhs+
	 OUqnWIJ2jc6G77DN43Ttn1XbH7i/sTiELJZxeOgV294Y7308pJutklPkLx090ANie3INU
	 rG9XSzvcoDu8/jQdYv3ljW3U/mBHue3QHbq07zPq2dS0dOTjyleBS4c0GdEZcLQAwuCeK
	 d3EH1tkg7fbAdfHPZHcMS6mtr841a2n3BRdaPLzEKlmnRpv+JM+wPzoBMCEFIN+5w6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425575;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1avmn+V647qQi3U43d6MPOiLuszL41kNh9pbdJukzX8=;
	b=j+awc5DOl78sk9sNXLepa//YqhLRDnA/hp/IPFPzqDe0oxnMBUD5Y6pfFhPcx0dlqZwe
	 ZyCgBN/Gd3ku0pzPm4HyH85JIuSXaQT+ZZMhhnVshyPTRT0HY1/H3qXBLYNy6sExjJra4
	 Ss5jwt9bpuQ2uyZmtMk1/ZzwJWuQ7appHgTrJ6HVsqUpuomcDKaPjU29mz/6AzxlJ90Em
	 nD8H04GjAtsENoMF/eJbYdK/1NcaiAgzW7zDajqGXs4jPYIHatd1Z4qLqCATzOZIDWIV5
	 hZwtNIsH9pLSJ4s5eMmqAZuCwA1wDEWY74BQPDWcrwNeD5xUPOI2ukZ8rmr31WQ0ODw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agyjZbAO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DB9606A32C
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 12:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agyjZbAO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79E911F00936;
	Wed, 16 Dec 2026 12:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425574;
	bh=1avmn+V647qQi3U43d6MPOiLuszL41kNh9pbdJukzX8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=agyjZbAOv+hgeaFbkzssQrwFIjwr4Ep6xQypNtliM96NflFEvoIGm6ZxLkQ2TzoWL
	 YChuVj9bvgID4DShbXqa1xZiRwA8B+X/bc8g/R3nmfYTg9opl043u9YYn/Q4GZQ7aj
	 Hej7WZxYBptg93Ri+a8lRYAGn2BOSXX+pPe1eK8e1D0+UyW/3nG2bipPo5ZqF1YOqu
	 A+9BQJyFIPl28DOqBUZF35FQW+q2pQI7bVSn1mnDkxxTrGfvrpjReaS5JyAnsLPWvL
	 IP4njzudq33PP9iIo6aiXD3JtTjuIJJnqjr/F56Qk0FvKGE2wxacULJC39eq0NRUCj
	 +QaXb92EU9UZA==
Subject: Re: [PATCH can-next v3 7/8] can: gs_usb: gs_usb_get_rx_data_length():
 new function decode the RX'ed data length
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, max@schneidersoft.net, wg@grandegger.com,
 kernel@pengutronix.de, linux-can@vger.kernel.org, kuba@kernel.org
Date: Wed, 16 Dec 2026 12:52:54 +0000
Message-ID: <179742557408.3133.8878267263974382230@kernel.org>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-7-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-7-1844aebdb3da@pengutronix.de>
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

Critical: 0 · High: 2 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch makes gs_usb_receive_bulk_callback()
  (drivers/net/can/usb/gs_usb.c) handle a failed length check with `if…
- [High] can: gs_usb: missing return NULL in gs_usb_get_gs_can() for
  stopped netdev

--

can: gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed data length

This commit moves the RX length check from gs_usb_receive_bulk_callback()
into a new helper, gs_usb_get_rx_data_length(). The helper returns the data
length, or -EINVAL on a short read. On error, the callback now jumps to
check_overflow instead of resubmitting the URB directly.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 8614378aa5a71..6d50abfec9c88 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c

[ ... ]

> @@ -748,18 +774,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
>  	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
>  		goto check_overflow;
>  
> -	minimum_length = gs_usb_get_minimum_rx_length(dev, hf, &data_length);
> -	if (urb->actual_length < minimum_length) {
> -		stats->rx_errors++;
> -		stats->rx_length_errors++;
> -
> -		if (net_ratelimit())
> -			netdev_err(netdev,
> -				   "short read (actual_length=%u, minimum_length=%u)\n",
> -				   urb->actual_length, minimum_length);
> -
> -		goto resubmit_urb;
> -	}
> +	data_length = gs_usb_get_rx_data_length(dev, hf, urb->actual_length);
> +	if (data_length < 0)
> +		goto check_overflow;

[Severity: High]
This patch doesn't introduce it, but the new goto check_overflow
makes it worse. Does gs_usb_get_gs_can() need to return NULL when
the channel is not running?

An earlier patch in this series moved the netif_device_present()
and netif_running() checks out of gs_usb_receive_bulk_callback() and
into gs_usb_get_gs_can(). The early exit seems to have been lost
along the way:

	if (!netif_device_present(netdev) || !netif_running(netdev))
		netdev->stats.rx_dropped++;

	return dev;

The callback only jumps to resubmit_urb when dev is NULL. A frame
for a stopped or detached channel is therefore counted as dropped
and then processed anyway. Normal RX, echo completion and the
check_overflow block all run.

On a multi-channel adapter this races with gs_can_close(). While
another channel keeps parent->active_channels non-zero,
gs_can_close() does not kill the shared URBs on
parent->rx_submitted. The RX callback keeps running while
gs_can_close() does two things:

  - it resets dev->tx_context[].echo_id without holding
    dev->tx_ctx_lock
  - close_candev() calls can_flush_echo_skb(), which does
    kfree_skb() on every dev->can.echo_skb[] entry

A concurrent echo frame can still find its slot via
gs_get_tx_context() and load dev->can.echo_skb[hf->echo_id]. It then
passes that skb to gs_usb_get_echo_skb()->__can_get_echo_skb() while
can_flush_echo_skb() frees the same skb. That looks like a
use-after-free or double free. It is followed by netif_wake_queue()
on an interface that is being stopped.

Outside that race, the closed channel is still fed after
can_rx_offload_disable():

  - gs_update_state() overwrites CAN_STATE_STOPPED
  - RX and overflow error skbs are queued on dev->offload.skb_queue
    and sit there until the next open; this includes the short-read
    path that this patch now sends to check_overflow
  - can_rx_offload_irq_finish() calls napi_schedule() on a disabled
    NAPI

The rx_dropped increment is also misleading, because the frame is
delivered anyway. Patch 8 doesn't change this either.

Was the fall-through intended? If not, should gs_usb_get_gs_can()
return NULL in that branch, so the frame is skipped as it was before
the refactoring?

[Severity: High]
Can this goto check_overflow cause gs_usb_set_timestamp() to read past the
received data, and in some setups past the RX buffer?

With GS_CAN_FEATURE_HW_TIMESTAMP set, gs_usb_get_minimum_rx_length() sets
minimum_length to struct_size(hf, canfd_ts, 1) (80) or
struct_size(hf, classic_can_ts, 1) (24). Both sizes include the timestamp
field. A -EINVAL return here therefore means the timestamp was never
received.

If the truncated frame has GS_CAN_FLAG_OVERFLOW set, the check_overflow
block does:

check_overflow:
	if (hf->flags & GS_CAN_FLAG_OVERFLOW) {
		...
		gs_usb_rx_offload(dev, skb, hf);
	}

>From there, gs_usb_rx_offload()->gs_usb_set_timestamp() reads the
timestamp without any length check:

	if (hf->flags & GS_CAN_FLAG_FD)
		timestamp = le32_to_cpu(hf->canfd_ts->timestamp_us);
	else
		timestamp = le32_to_cpu(hf->classic_can_ts->timestamp_us);

The device controls the GS_CAN_FLAG_FD bit, and that bit picks the read
offset (76 or 20).

If every channel is classic CAN with HW timestamps, gs_usb_probe() sets
hf_size_rx to struct_size(hf, classic_can_ts, 1), which is 24 bytes.
gs_can_open() then allocates the RX buffer with
kmalloc(dev->parent->hf_size_rx).

A device could send a 12 to 24 byte frame with these properties:

  echo_id == GS_HOST_FRAME_ECHO_ID_RX
  a valid DLC
  flags == GS_CAN_FLAG_FD | GS_CAN_FLAG_OVERFLOW

gs_usb_host_frame_header_valid() accepts this frame, because it doesn't
check FD against the channel's capabilities. The length check then fails
because 80 > actual_length. The timestamp read then hits bytes 76..79 of a
24-byte slab object.

Mixed setups are affected too. With channel 0 classic with timestamps and
channel 1 FD without timestamps, hf_size_rx is 76, so the read is 4 bytes
past the end.

Even when the read stays inside the buffer, it returns bytes beyond
urb->actual_length. On the first URB that is uninitialized kmalloc memory;
after that it is stale data from earlier transfers.
gs_usb_skb_set_timestamp() stores the value in
skb_hwtstamps(skb)->hwtstamp, which user space can read via
SO_TIMESTAMPING. can_rx_offload_queue_timestamp() also uses it to order the
skb.

Before this patch the same short-read condition went to resubmit_urb and
never read the timestamp. Later patches in the series don't seem to change
this: the goto check_overflow on a short read and the unconditional
gs_usb_rx_offload() in the overflow block remain at the end of the series.

Should the overflow error frame skip the hardware timestamp, or skip
gs_usb_rx_offload(), when the length check has failed?

>  
>  	if (hf->echo_id == GS_HOST_FRAME_ECHO_ID_RX) { /* normal rx */
>  		if (hf->flags & GS_CAN_FLAG_FD) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da%40pengutronix.de
