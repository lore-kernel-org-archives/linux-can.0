Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425572;
	b=ajAdoQaAvF1HojFbizoctd4cb0+5qW9hG5TCDz9c4Fh0Ju2vimWiISIpVo9vCqDcvltD
	 yK3kG056PqYN9T7Ri97I6JLS5F9TzRsUuV9d73O150Z2Y6qX1Dij42h7oaXnGeljjjKmF
	 R5qRBsQlzTkDYU8AG1TaY2Jol/fzr9ECoy2yX1+IhwMv1KpdySTwGn4pkMuMxQOg4t9mL
	 CzvlCoJbmNh+TnkkgCrZvaoqLQWdAMKNtPOWnKHELbJaqAKKNFOBJyj989g7Bp7meg0fq
	 8M+99TBuZm4I8asoi6nB41Y6q0/VOsUiApeNhj2pL2L9CgkrjlqT4H2Api4/Ygv+38A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425572;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OvoohEAUte/5jZ0DE/DMzj2ihJ40o7tegDsIdif2gTc=;
	b=Ri3ZKU3WXcHZQBZPiWW0Vbkh1WMm5QJm29Syv0Y4GSe+uq2Qvj7VXS1XcVk8TMRMjuqN
	 hSDWcf0U9i4PTOUsTFgyfMiZJGFsuDhCEJIzQCNf+t9lQxf3uSDZOynlRW2v+56dalWAL
	 av2zZ/meSZkqUrtLngCYOFl2zImczz7LSzhY3WdFiDLWYC9gkL3HJvqMidMGXuABXUpW4
	 GC2kmUQuYl9AbFXI+HBz8j/6vZndRtq6q4yu3+AisQ+F3XsEJyvcdxC2skI7KULTvSmqL
	 rwdMmcm5c2dVoNT+Ywe+CuYBF3FxY7udn0Qi4bg6lbeFKJgb9Jkfm6/+5iRSJm5ECAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL6Jwf85;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6F8606A321
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 12:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL6Jwf85
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841671F00936;
	Wed, 16 Dec 2026 12:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425571;
	bh=OvoohEAUte/5jZ0DE/DMzj2ihJ40o7tegDsIdif2gTc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AL6Jwf85l4QvlPHD/ywOifsnwqXoamIO/OuQuYPcEA+SkBjxGa7siit3WhGYVlT/S
	 g+xtt82e2Fgv/G0GvtHDz9ND7ZAkz8sqvKvbUN3tMQnIF7sqJCK/UqeEe7PdoPanYj
	 PI7g8ZcnY8RQAbcs0/9zbYHgrRgjeUDu40GQNqZkwSPED2VvV9uQtzPdh72iuZ7Fxo
	 QMMWS9o36+M0LnvSq67xMtBel483h/zdUJdPHkeqOdItgGjaHoph7wKLbFwzbnPBhq
	 orJ7U+XmymvR7l2vcibc9F7UZGc8+3Upb+5D1L+fo8WWbNnqvgv0p8iJ3VY/tWrR0J
	 375q4670aTWgw==
Subject: Re: [PATCH can-next v3 4/8] can: gs_usb: detach all interfaces if
 usb_submit_urb() fails with -ENODEV
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, max@schneidersoft.net, wg@grandegger.com,
 kernel@pengutronix.de, linux-can@vger.kernel.org, kuba@kernel.org
Date: Wed, 16 Dec 2026 12:52:51 +0000
Message-ID: <179742557109.3133.3814300566001202338@kernel.org>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-4-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-4-1844aebdb3da@pengutronix.de>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] can: gs_usb: slab OOB/uninit read in gs_usb_set_timestamp() on
  bad RX header

--

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -831,16 +839,12 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
>  	usb_unanchor_urb(urb);
>  
>  	/* USB failure take down all interfaces */
> -	if (rc == -ENODEV) {
> -		for (rc = 0; rc < parent->channel_cnt; rc++) {
> -			if (parent->canch[rc])
> -				netif_device_detach(parent->canch[rc]->netdev);
> -		}
> -	} else if (rc != -ESHUTDOWN) {
> +	if (rc == -ENODEV)
> +		gs_usb_netif_device_detach_all(parent);
> +	else if (rc != -ESHUTDOWN)
>  		dev_info_ratelimited(&parent->udev->dev,
>  				     "failed to re-submit IN URB: %pe\n",
>  				     ERR_PTR(rc));
> -	}
>  }
>  
>  static int gs_usb_set_bittiming(struct gs_can *dev)

[Severity: High]
This patch doesn't change it, but while looking at
gs_usb_receive_bulk_callback() it looks like the earlier patches in
this series opened up an out-of-bounds read here.

As far as I can see, the only length guarantee before the header is
used comes from gs_usb_get_gs_can(), which only ensures that
urb->actual_length covers sizeof(hf->header). If
gs_usb_host_frame_header_valid() then fails, for example on an RX
frame with can_dlc > 0xf, we jump straight to check_overflow. That
skips the check of urb->actual_length against the minimum frame
length.

If that same frame has GS_CAN_FLAG_OVERFLOW set, check_overflow
allocates an error skb and calls gs_usb_rx_offload(dev, skb, hf).
When the channel has GS_CAN_FEATURE_HW_TIMESTAMP, this ends up in
gs_usb_set_timestamp(). That function reads either
hf->canfd_ts->timestamp_us or hf->classic_can_ts->timestamp_us, and
the choice depends only on the GS_CAN_FLAG_FD bit sent by the
device.

On a classic CAN only device with hardware timestamps, gs_usb_probe()
sets parent->hf_size_rx to struct_size(hf, classic_can_ts, 1), which
is 24 bytes. gs_can_open() then kmalloc()s the RX buffers with that
size. A frame with GS_CAN_FLAG_FD | GS_CAN_FLAG_OVERFLOW and a bad
DLC makes gs_usb_set_timestamp() read canfd_ts->timestamp_us at
offset 76, well past the end of the slab object.

The FD flag isn't needed for a problem either. The RX buffer is not
zeroed, so a short transfer leaves the timestamp field holding stale
heap bytes. Those bytes end up in skb_hwtstamps(skb)->hwtstamp and
are delivered to userspace.

The data_length < 0 path after gs_usb_get_rx_data_length() jumps to
the same label, so it appears to have the same problem.

Before the series, the length check ran unconditionally and bailed
out to resubmit_urb before check_overflow was reached. Should the
invalid header and short frame paths skip the overflow handling, or
at least not take a timestamp from hf? Or would you rather validate
urb->actual_length against the timestamp layout before calling
gs_usb_rx_offload()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da%40pengutronix.de
