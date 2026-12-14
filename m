Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284862;
	b=Bw0AfCDMZuL4iAC4rx9Pqn2aO6Z8C3N7ukly/14aMJod21UqMNR+QyrkkaA+SQ95swQB
	 yntG8G8rCQux0fIiRNbNlaV6udPs4k8uFr7kqGKCkAyVloNAYJMIhjk+G3Zi2Vw5Ur5RY
	 oa1qP5k3tUasiki0wopRk0gbGfd5zl/2/HmXHs5NRsGCejngxoTO9Uwoe6f6BXr2hDke6
	 ZHNSv9Muvvvo5s4uKCXyBt6JPiJfAGWQ9HFc35R+wbXtdxklHmOzXDVX0w6dldDqLDc5o
	 r/LO5CgN0XhES99s6SOPBFu3/yZ8P6DH8H9tlRXLcWlFP11/6QrXwkMHLloOOWUWIIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284862;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k0nWIbLTc1Iyz5SHx5RmUou/aAdrfGa9cplQI5837TA=;
	b=ToiGAks1KkXyoTLlrziiasHbqvJjjQVY7WQN4s9Z5hvtYGOaHivpDBdJOv/PLU4fMRew
	 Ud/8wxn9mDq+7E4HWs0MatFdOPo7I3j5n+DIkboH2pQwQpni70E3Y1qsR0ZVeDQaNJtFU
	 LrfbR86E/goA20Ey8t9MJlUtd7ioVKjx1Qoq20yvSb1xvLXlkdjhGSmUGUySg/D58BXnb
	 81KdPt3wsRnnH0Yc79cibrT5wb7iVT1RPzjYtFSDqLg0lmfiusdRJ+wxLEQDc4/yRrGgd
	 /Hb3TtMHihhPeAguA07EmhD8T5U1es5eGbDXOrXi4e/aojKqwu97/pN+06F1G8UvK6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OoHe7ZQc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F4D606A31D
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OoHe7ZQc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C8661F00936;
	Mon, 14 Dec 2026 21:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284861;
	bh=k0nWIbLTc1Iyz5SHx5RmUou/aAdrfGa9cplQI5837TA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OoHe7ZQc8M3Lg0Hif8LgnGgbvi6f3+q1c9Zd0mIiOtBbprIJckPKxbIXQd69HXDZS
	 zq7cG8j1p4N2kiu7Pd9aKZre5OxnhTn5pk5+6qW9+dndDyurxXt+aTeoVGYVXhqAzH
	 hkYTYkJ0sQWG6tJ//lVozopXHqo+hI1F9r5A4UrA2ZwCojDG7JAdO/LiXhlSprPH6a
	 IMrYhX5P8vbQqdjKIPzyhOJXQt5yQwfwKfNAwUxVnj/Eg72Mb4fidIl7a6qkfpr7W1
	 CIr7/CQTxpytyoDyddii2P7PP17DaRKzmK8WULFLS8OLhTRkE5KiTNebtt1ip8LOwx
	 CVjXOa2fDgMjA==
Message-ID: <sashiko-outbox-269512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v3 7/8] can: gs_usb:
 gs_usb_get_rx_data_length(): new function decode the RX'ed data length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-7-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
 <20261214-b4-gs_usb-fixes-part2-v3-7-1844aebdb3da@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 21:47:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] can: gs_usb: OOB/uninit timestamp read via check_overflow on
  short RX URBs
- [High] can: gs_usb: missing return NULL in gs_usb_get_gs_can() for
  stopped netdev
--

commit 9c61a629e7072c91ec0a6dc1bc452ebd865bf61c
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed dat=
a length

This patch moves the RX frame minimum length check into a new
gs_usb_get_rx_data_length() helper, converts data_length to a signed int
for error returns, and jumps to check_overflow instead of resubmit_urb on
short reads.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 8614378aa5a71..6d50abfec9c88 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c

[ ... ]

> @@ -748,18 +774,9 @@ static void gs_usb_receive_bulk_callback(struct urb =
*urb)
>  	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
>  		goto check_overflow;
> =20
> -	minimum_length =3D gs_usb_get_minimum_rx_length(dev, hf, &data_length);
> -	if (urb->actual_length < minimum_length) {
> -		stats->rx_errors++;
> -		stats->rx_length_errors++;
> -
> -		if (net_ratelimit())
> -			netdev_err(netdev,
> -				   "short read (actual_length=3D%u, minimum_length=3D%u)\n",
> -				   urb->actual_length, minimum_length);
> -
> -		goto resubmit_urb;
> -	}
> +	data_length =3D gs_usb_get_rx_data_length(dev, hf, urb->actual_length);
> +	if (data_length < 0)
> +		goto check_overflow;

[Severity: High]
Can jumping to check_overflow on a short read cause gs_usb_set_timestamp()
to read past the RX URB buffer?

When GS_CAN_FLAG_OVERFLOW and GS_CAN_FEATURE_HW_TIMESTAMP are set,
check_overflow calls gs_usb_rx_offload() -> gs_usb_set_timestamp():

drivers/net/can/usb/gs_usb.c:gs_usb_set_timestamp() {
    ...
	if (hf->flags & GS_CAN_FLAG_FD)
		timestamp =3D le32_to_cpu(hf->canfd_ts->timestamp_us);
	else
		timestamp =3D le32_to_cpu(hf->classic_can_ts->timestamp_us);
    ...
}

On a classic-CAN-only device with hardware timestamps, gs_can_open()
allocates 24-byte RX buffers via kmalloc().  If a short URB arrives with
GS_CAN_FLAG_FD | GS_CAN_FLAG_OVERFLOW, check_overflow reads
hf->canfd_ts->timestamp_us past the 24-byte slab allocation.

The gs_usb_host_frame_header_valid() failure branch also jumps to
check_overflow before verifying the length.  Even when the buffer is large
enough, reading timestamp_us past urb->actual_length pulls uninitialized or
stale heap memory into the error skb timestamp.

[Severity: High]
Does gs_usb_get_gs_can(), introduced earlier in this series by commit
"can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can",
miss a return NULL when the channel is stopped or detached?

drivers/net/can/usb/gs_usb.c:gs_usb_get_gs_can() {
    ...
	if (!netif_device_present(netdev) || !netif_running(netdev))
		netdev->stats.rx_dropped++;

	return dev;
}

Because dev is returned anyway, gs_usb_receive_bulk_callback() continues
processing RX, echo, and overflow frames on a closing or stopped channel.
On a multi-channel device where another channel keeps shared RX URBs
running, this races with gs_can_close():

CPU0                              CPU1
gs_can_close()
                                  gs_usb_receive_bulk_callback()
                                    gs_usb_get_gs_can() -> returns dev
                                    gs_get_tx_context()
                                    skb =3D dev->can.echo_skb[...]
  close_candev()
    can_flush_echo_skb()
      kfree_skb(echo_skb[i])
                                    gs_usb_get_echo_skb(..., skb, hf)
                                      <-- use-after-free

The callback can also call netif_wake_queue() on the stopped netdev and
enqueue RX or overflow SKBs onto the disabled NAPI offload queue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-gs_usb-=
fixes-part2-v3-0-1844aebdb3da@pengutronix.de?part=3D7
