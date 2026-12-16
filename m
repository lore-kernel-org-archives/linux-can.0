Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425571;
	b=liRf/pMT7qyg+xvyNLTs6OjjExB1g+I0PWgZ8Eb2IRkuqi0w1QTuaPXIxChcmB6SRNRI
	 YK8mxEuJMQudC5falWRpNdnH7HDjrMLXOJ6+2vBdvvaE//DlPpe5tMUAsyvg7HvpRtLzH
	 9PpXBQVMugq9dzuCKfHvrKT1wJlJ6/uWmJwC9R4jg6+PyXZVMbBfdijwUh/LJAz/8/Djd
	 q+Cy4zSGtP7t/R7tiP+yOpXegOslY8G70t7Hl738e9SErHygmn68tgIS+XIZkx3qrckX7
	 Zka4PCDUg8QwoiNKuxXCo99D8K3uJ4yK3NFPvqWSIGSa4NAhP/6VXSyxxTJd3r+h31A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425571;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LOkU6xze0HUofxxOwneaaW/GIE4VqwusJLbjX72W0ao=;
	b=S4XOs59nPrSn6WG1r6Axx1BHo8Vo7mNzSjRLlOzGEwin+HLiwgGnBXxWlV2g7Qp3k39I
	 IZwZk8+e7ZT+8pcWmrWROyKcs6Jks0J34e2482xgKNnxBtSYBIBOG3766dyyPT0KWSg2p
	 BhPBpe7H696C/FY7OnN+aHp5M1gbPq0Fh77h2HyyJBXUhn5fSW69/p0e/iwUn7eec23F8
	 ke9s8GALCpvHVIYYHi/ivRjvb9U5FRG9cheHr4N7J3jmyfia8b1aGwswQqBdIIZQUmEDb
	 Q/YfIempTB0sjhOewKJ3R8Pi5qxrQQ5l2G9PmEYwvVoE7IxY6ILNaF9U5yqqpad8/pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOnAcx1k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117BA606A331
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 12:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOnAcx1k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC721F01567;
	Wed, 16 Dec 2026 12:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425570;
	bh=LOkU6xze0HUofxxOwneaaW/GIE4VqwusJLbjX72W0ao=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SOnAcx1k4uyc7YuW5LUOhia7/oDjBSJ4Zl/mrGe16a7WWlYtGm+/r7TjPJN3EhQNh
	 1ircop0RDJ7QDcXFbWuR81NVj7ZgKnsBq7VA2Kx+qcsTIMSvMUgwo/y/s5em88/uup
	 8Yje2GQ4B+mMhGHNxWV/iBtHGrZ5YXcCiDXyx9sRWfX5ZFl3IJPw17i246WnP5urr1
	 GMoWIbrZLvsQ2TNTplTXpXRzjd5Psm+jpHrYpY8gOH5AOKu8si4a3ZWv7Ew/bJ8UhK
	 rsDnFux/ZVq/TIrLBmHeOlxk8ykssBS7aJTSsGMG+mn2vUNx1PpVFO7ezP8mK6zM1l
	 4vXCNIICz0uIw==
Subject: Re: [PATCH can-next v3 3/8] can: gs_usb: gs_can_start_xmit(): mask
 invalid parts of CAN ID before sending
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, max@schneidersoft.net, wg@grandegger.com,
 kernel@pengutronix.de, linux-can@vger.kernel.org, kuba@kernel.org
Date: Wed, 16 Dec 2026 12:52:50 +0000
Message-ID: <179742557016.3133.9624941383612119668@kernel.org>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-3-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-3-1844aebdb3da@pengutronix.de>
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

- [High] can: gs_usb: overflow path bypasses RX length check causing slab
  OOB read

--

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -950,8 +950,14 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
>  
>  	if (can_is_canfd_skb(skb)) {
>  		cfd = (struct canfd_frame *)skb->data;
> +		canid_t can_id = cfd->can_id;
>  
> -		hf->can_id = cpu_to_le32(cfd->can_id);
> +		if (can_id & CAN_EFF_FLAG)
> +			can_id &= CAN_EFF_MASK | CAN_EFF_FLAG;
> +		else
> +			can_id &= CAN_SFF_MASK;
> +
> +		hf->can_id = cpu_to_le32(can_id);
>  		hf->can_dlc = can_fd_len2dlc(cfd->len);
>  		hf->flags |= GS_CAN_FLAG_FD;
>  		if (cfd->flags & CANFD_BRS)

[Severity: High]
This isn't caused by this hunk, but I noticed it while looking at the
series. The RX validation added in patch 2/8 (commit 69e0162ad444d)
appears to open an out-of-bounds read in
gs_usb_receive_bulk_callback().

The callback only checks that urb->actual_length >= sizeof(hf->header).
When gs_usb_host_frame_header_valid() fails, for example on an RX frame
with can_dlc > CAN_MAX_RAW_DLC, it jumps straight to check_overflow.
That skips the gs_usb_get_minimum_rx_length() / urb->actual_length
check.

If the device also sets GS_CAN_FLAG_OVERFLOW, we allocate an error skb
and call gs_usb_rx_offload(dev, skb, hf). With
GS_CAN_FEATURE_HW_TIMESTAMP enabled, that ends up in
gs_usb_set_timestamp(). It reads hf->canfd_ts->timestamp_us when
GS_CAN_FLAG_FD is set and hf->classic_can_ts->timestamp_us otherwise.

On a classic CAN only device with HW timestamps, gs_usb_probe() sizes
parent->hf_size_rx to struct_size(hf, classic_can_ts, 1), which is 24
bytes. gs_can_open() then kmalloc()s the RX buffers with that size.
A short transfer with GS_CAN_FLAG_FD | GS_CAN_FLAG_OVERFLOW and a bogus
DLC reads timestamp_us at offset 76, well past the end of the buffer.

Even when the flags match the buffer size, a transfer shorter than the
timestamp offset reads uninitialized kmalloc() memory. That value ends
up in the hardware timestamp of the error skb.

Patch 7/8 seems to make this wider. A negative return from
gs_usb_get_rx_data_length() also jumps to check_overflow.

A misbehaving or malicious adapter is enough to trigger this, and no
race is needed. Should the overflow handling only run once the length
has been validated? Or should the invalid header path report the
overflow without touching the timestamp? Either way, I think this
needs fixing in patch 2 rather than on top.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da%40pengutronix.de
