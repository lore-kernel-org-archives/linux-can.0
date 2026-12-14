Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284650;
	b=xJJ6WUxqQojsa5mK6hzWru9V29bXHOocNJJCrzoSSAEQD+3UevufJ58Uf6O4rFZncWSx
	 AM2xWkBwhCLtdEmD7fAeph8Ozctoct0ETzUd9pDjeY/zhovL70UvLWp5rdqHr+yGtIYpn
	 MUc6R9+U0wh7JhD0mTjYuG77y6bYFYIksbq+QLbwI2R66UhSGjDl+xRptsHTauvgo+QIa
	 OYodGnegiQ4T4WP6rY+osfkhzXNX3Blb6YIHRxpZk9AdiLiDSg4u6owmhQHpOLanBSCJK
	 mtJ7hVuQBd5OgD65NhK500Ko/bukctDcg1V8k8K2ZAs3+s9MzynhL1peNPeAcrcBVKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FK5qeb3WeMbLsiYNwoZD7YFmTbmJLWLF/8afN/ciyYo=;
	b=4pK3CqOnHohhHGwCGZTJPbHoH1y9x6HpnEzX1RjFOGPjz9RXIOrJo2ebkQ9+O0fyIfgp
	 ZmMDc+GEFYBz4OVMTH1EgHdONV6dhCeE++sl1RihkAkVXTSTM1tToVu1wT5zPaGDC5gDo
	 87ORbtiAUTIqGdUG14B3Yw7WxhXWSqRHXyE6kx8F6oVlJ5MoLpsfkGRfbHrZOPPMRFSdy
	 4NM6v27EDzT712Oelz7DOaKYeOQ6c55nDqsUALc38L2W3qQY+oP5GwY8gKzq3l+jRjSCF
	 9XRQqCKHDL4s7iAoXCHCJ3pBx1vzCwjqhJMBNr5bkp08oPCf9o8GOLIz/Xl5Ral9deA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPv8FIxe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE644606A33B
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPv8FIxe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A2261F00936;
	Mon, 14 Dec 2026 21:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284650;
	bh=FK5qeb3WeMbLsiYNwoZD7YFmTbmJLWLF/8afN/ciyYo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fPv8FIxeoDmJjd/ffaNsB1s3jMbQ21RRvdMXg+6p5Kg3BA82Ax0hGmWLw5eWZ4Yuz
	 Ysl1uGnW7dr8dyb/0vkeUFlbVcnRdP1QvVe8Qj69NkBKsntW9exq+ptp87tOHe4XEK
	 oz/bcHI4T/491XRZZNF3klfCfHSQQLMtKUsA6mw/f8FDwHqa4eekWUFDp2loQ1tUWD
	 6HsEycVDhR/bljhH3f7IVhbVZqY759R2Pfd3Oj3RD4qr+Nojn2fTi4FBb4dU3fJQVh
	 Q6fyJmASdY23u9DsFAqiR95OWgXgkPXZiSHS9x4DkB4wAabhV1IYioQD9BDGvQUD2I
	 j32LqiZmde38w==
Message-ID: <sashiko-outbox-269508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v3 5/8] can: gs_usb: gs_usb_get_gs_can():
 consolidate validation of struct gs_can
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-5-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
 <20261214-b4-gs_usb-fixes-part2-v3-5-1844aebdb3da@pengutronix.de>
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
Date: Mon, 14 Dec 2026 21:44:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] can: gs_usb: missing return NULL in gs_usb_get_gs_can() for
  stopped netdev
- [Medium] can: gs_usb: OOB timestamp read when invalid DLC skips length
  check
--

commit 783d5ae579ef985f0be434577e4c56af64a95fb9
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can

This commit moves the header length, channel range, and interface state
checks from gs_usb_receive_bulk_callback() into a new gs_usb_get_gs_can()
helper and increments rx_dropped when the interface is not present or not
running.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index a2fcf040a1e17..3a873635d1995 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -669,6 +669,38 @@ static bool gs_usb_host_frame_header_valid(const str=
uct gs_can *dev,
>  	return valid;
>  }
> =20
> +static struct gs_can *
> +gs_usb_get_gs_can(const struct gs_usb *parent,
> +		  const struct gs_host_frame_header *header, u32 actual_length)
> +{

[ ... ]

> +	struct gs_can *dev =3D parent->canch[header->channel];
> +	struct net_device *netdev =3D dev->netdev;
> +
> +	if (!netif_device_present(netdev) || !netif_running(netdev))
> +		netdev->stats.rx_dropped++;
> +
> +	return dev;
> +}

[Severity: High]
Is a return NULL missing inside this if block?

Without returning NULL, gs_usb_receive_bulk_callback() keeps processing
frames on a stopped or closing channel.

On a multi-channel device where another channel keeps parent->rx_submitted
active, TX echo handling can race with gs_can_close() -> close_candev() ->
can_flush_echo_skb(), causing a use-after-free or double free of echo_skb.

[ ... ]

> @@ -696,35 +728,13 @@ static void gs_usb_receive_bulk_callback(struct urb=
 *urb)
>  		return;
>  	}

[ ... ]

> +	dev =3D gs_usb_get_gs_can(parent, &hf->header, urb->actual_length);
> +	if (!dev)
>  		goto resubmit_urb;
> -	}
> -
> -	dev =3D parent->canch[hf->channel];
> =20
>  	netdev =3D dev->netdev;
>  	stats =3D &netdev->stats;
> =20
> -	if (!netif_device_present(netdev))
> -		goto resubmit_urb;
> -
> -	if (!netif_running(netdev))
> -		goto resubmit_urb;
> -
>  	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
>  		goto check_overflow;

[Severity: Medium]
Can jumping to check_overflow here read out of bounds in
gs_usb_set_timestamp()?

At this point gs_usb_get_gs_can() has only validated sizeof(hf->header), so
skipping the gs_usb_get_minimum_rx_length() check lets check_overflow call
gs_usb_rx_offload() -> gs_usb_set_timestamp() without verifying the payload
or timestamp length.

On a classic-CAN-only device with GS_CAN_FEATURE_HW_TIMESTAMP enabled, the
RX URB buffer is sized for classic_can_ts (24 bytes).  A malformed frame
with can_dlc > CAN_MAX_RAW_DLC and GS_CAN_FLAG_OVERFLOW | GS_CAN_FLAG_FD
then performs a 4-byte slab out-of-bounds read at hf->canfd_ts->timestamp_u=
s,
and a short transfer without GS_CAN_FLAG_FD reads past urb->actual_length.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-gs_usb-=
fixes-part2-v3-0-1844aebdb3da@pengutronix.de?part=3D5
