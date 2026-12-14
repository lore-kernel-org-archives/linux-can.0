Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284744;
	b=Yc2at9rcpN0DUYO5RD0gwdaX890RgHts/r19WVF3j2+SJh396xUUks+VIrDgRk0Tzh9O
	 9ZLZ+ilDDX0wzw4czqaW5lTMK56s8hjd5emIOhRY7TdBq1KTA4o1DP6jhOt4fvLv4zahF
	 maXEnUEMqGe/DhIdFEfeX+QH8zsoFSKJWNnmhs2sr40PNxKnXLCkuihYFd+hn5WpR9QYk
	 jbhg/RCc6KQLvJGu99lZa9ea7Cga93iQWb2YEDV+MdLJtgfpt3KBxVQk3XACA1bSEFOtv
	 CazdL9LZn6vn5S5mOufAeHXRJHkiijrx6vW0CWxYw95ODNjDJxpwN6+Lx7wtihVxBmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+sOklpm2JtXIih/UNp53MrvAUy8p0MPy0ReWCzaG9zI=;
	b=dtlsJs6hyXBUIm2FFiNPR7GBmFVcIAhXCKgQfeqghaE4FBNvAYu5NCaV2g+mAK2sUiq4
	 kcBkHTATsguUaalmAso4pvIuyB14wxRiJoZDqYR+tS1iMxgDl5EjPKAzTF7rkJ8P/fuUB
	 dyOgCWHAEIl3bzwnkkcKnIh2HupwPnZfP9I5eu8E3pHhz1uYgCU2bUVpjsWjfPfII4QLm
	 ankPSyFwVZa/O+P68bvuTGF7Ep7uaZ7fdWX4Nylj6zNhzAJOgahqb91X6Nz30KNqBgH4K
	 4yNmI9PtQ2hg/dODfatVm0q2DSaSzos+jR3F5b/SvBaiNS+8RlrH9RVsVhK5anNY69A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YjFgIozm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D5D606A31D
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YjFgIozm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6167B1F00936;
	Mon, 14 Dec 2026 21:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284743;
	bh=+sOklpm2JtXIih/UNp53MrvAUy8p0MPy0ReWCzaG9zI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YjFgIozmZ3hoR0OtQqEFnvvinElXBQNjry9NNxWliajuALykXWv+R1UKU+3APO2Oo
	 VkwOq2fitI7Yq+QV8c7aQ5NQdBSBVMI/dXvtMayAuyQqMfUIwmGNUf8i+SOx89R0Xd
	 QVCfcFJFnaZqTYms0qWkuqMWw0MLxLqHLD1Z7g/GEZ6eoris0qPczDC6Ug/97YTweP
	 7IYnIS4rfGrDAgENNqjr3ijrdPzae3RHDNncMyN+gHVrt7C3Q1BU2jvnumLX5GG/oN
	 kMHJMSwbP+gBRS8XbxSqFR2wrimK9jqHwdIN+Ltc499HCsIrqiqOkZwStZK50PLTYX
	 V0aKiNfgFxhCQ==
Message-ID: <sashiko-outbox-269510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v3 4/8] can: gs_usb: detach all interfaces if
 usb_submit_urb() fails with -ENODEV
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-4-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
 <20261214-b4-gs_usb-fixes-part2-v3-4-1844aebdb3da@pengutronix.de>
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
Date: Mon, 14 Dec 2026 21:45:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] can: gs_usb: slab OOB/uninit read in gs_usb_set_timestamp() on
  bad RX header
--

commit 4ea033efc5dfe2c53181a2c4a061458c5afe03c5
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: detach all interfaces if usb_submit_urb() fails with -ENODEV

This commit adds gs_usb_netif_device_detach_all() and calls it when
usb_submit_urb() fails with -ENODEV so that all CAN interfaces on the
USB device are detached.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 90ce1d3c55136..a2fcf040a1e17 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c

[ ... ]

> @@ -831,16 +839,12 @@ static void gs_usb_receive_bulk_callback(struct urb=
 *urb)
>  	usb_unanchor_urb(urb);
> =20
>  	/* USB failure take down all interfaces */
> -	if (rc =3D=3D -ENODEV) {
> -		for (rc =3D 0; rc < parent->channel_cnt; rc++) {
> -			if (parent->canch[rc])
> -				netif_device_detach(parent->canch[rc]->netdev);
> -		}
> -	} else if (rc !=3D -ESHUTDOWN) {
> +	if (rc =3D=3D -ENODEV)
> +		gs_usb_netif_device_detach_all(parent);
> +	else if (rc !=3D -ESHUTDOWN)
>  		dev_info_ratelimited(&parent->udev->dev,
>  				     "failed to re-submit IN URB: %pe\n",
>  				     ERR_PTR(rc));
> -	}
>  }

[Severity: High]
Can gs_usb_set_timestamp() perform a slab out-of-bounds read when
gs_usb_host_frame_header_valid() fails?

Earlier in gs_usb_receive_bulk_callback(), introduced by commit "can:
gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid
DLC", an invalid header jumps straight to check_overflow, skipping the
urb->actual_length check:

drivers/net/can/usb/gs_usb.c:gs_usb_receive_bulk_callback() {
    ...
	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
		goto check_overflow;

	minimum_length =3D gs_usb_get_minimum_rx_length(dev, hf, &data_length);
	if (urb->actual_length < minimum_length) {
    ...
}

At check_overflow, if GS_CAN_FLAG_OVERFLOW is set, it calls
gs_usb_rx_offload() -> gs_usb_set_timestamp(), which selects the
timestamp offset purely from hf->flags:

drivers/net/can/usb/gs_usb.c:gs_usb_set_timestamp() {
    ...
	if (hf->flags & GS_CAN_FLAG_FD)
		timestamp =3D le32_to_cpu(hf->canfd_ts->timestamp_us);
	else
		timestamp =3D le32_to_cpu(hf->classic_can_ts->timestamp_us);
    ...
}

On a classic-CAN-only device with GS_CAN_FEATURE_HW_TIMESTAMP,
gs_can_open() allocates 24-byte RX buffers with kmalloc().  A frame with
hf->can_dlc > CAN_MAX_RAW_DLC and GS_CAN_FLAG_OVERFLOW | GS_CAN_FLAG_FD
reads hf->canfd_ts->timestamp_us up to 56 bytes past the slab object.

Even without GS_CAN_FLAG_FD, a short URB reads 4 uninitialized heap
bytes into skb_hwtstamps(skb)->hwtstamp.  Validating urb->actual_length
before jumping to check_overflow, or jumping to resubmit_urb on an
invalid header, would avoid both reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-gs_usb-=
fixes-part2-v3-0-1844aebdb3da@pengutronix.de?part=3D4
