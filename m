Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285073;
	b=28hn6WTxFMOpmMlWeskeI4s+jqF5fhReYPk1lIiUbi3UbLK8EYZESmkbc9MU16uBx/6H
	 vgtYt6pDOqYWzvXER2wPWol3xNLvtYppJUFW8AQ+OL2dqjtd/TVyCe9WfQ0pevadWmY0H
	 Mxf9+vKHuekWrdsz/RUuSO5hZ/kJsJnwuaQFmBkfVp3VeE1zDq2uv71lcKiqBBNNQC8JX
	 z7g2m0vQLEyNRNQ6k5hEIi9awG6r3yXyHUFyGcEOLt4gJ5iFET/9wN+U4O20LVXUHCkqS
	 DU4pPcmpQVFLJ/tcAVnWbvEOGrP7jmXUczqN1dKMta8/mFgP9/MJM8pXdxkECT5y60Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YfHcfT4yIrxT8o+dW3A4BouhJI0j7M9vBzr+oXyoEn0=;
	b=v+C8VSpIozfwf2hYtVmqea5/DIBiOznc2WhKDAGqd8TiaRQ+95FmXUusYNjOup1fuWaR
	 HdU81ZMbLEPPYzbRTq1ExNJFM1jpKUZMnXgM3i+llVskweF5gy1NxyfoNZbGosFDz1RON
	 Qw8bxlUXVP6P1jb0L3WWF7il5Ub51rgMm10ttFVFXGRNlSnd7ENuDBxj8LEp1v1QeytLi
	 uryC1cvDRRa0ZWOvMEABSpziUOaXq6mS6rnsIfqiMvX8P1FwnYHeSqnAcwwkRFIQ3OYU4
	 1F49Xeo/eg2BIAz72rDiXYh7vsyvFI5YXXbjJSZwTo7pPVbELWqWR5Pa+j66GnLvnfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dk8SF4Ux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74D1606A31D
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dk8SF4Ux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CA311F01564;
	Mon, 14 Dec 2026 21:51:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285073;
	bh=YfHcfT4yIrxT8o+dW3A4BouhJI0j7M9vBzr+oXyoEn0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dk8SF4UxzisgjSDIjkggwSsP8PDT0uIliUhPuYcInZyXvSYI0sYcDaYtC2vIAmUPb
	 JyQw3zibDCbm9MoyiaS7pxREZbWazgi/vnL4XEEc16SrAVau7etD/dcC3m/PLh0pGV
	 uVwHLgRDsyF3BpTqA7rHVlBKDbIORDTW33isEVSV4TU7+zVklo/Vs6g6Y6TkzdVuAD
	 0YFZMOkEaBlmh5fZkH0BCa0+kufYQJfpNAEwQPsgUHO/7Lu8UBHQJhl4CWOxpahlYd
	 fMegE06AGfWyk42QuWRGFx5A4tAQkZFbjiKLazYZhxiX3NIKYLEMQMBwYs9xvAFx5T
	 mC9RpkVlvR67w==
Message-ID: <sashiko-outbox-269513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v3 8/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop invalid CAN error frames
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-8-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
 <20261214-b4-gs_usb-fixes-part2-v3-8-1844aebdb3da@pengutronix.de>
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
Date: Mon, 14 Dec 2026 21:51:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] can: gs_usb: OOB and uninitialized read in
  gs_usb_set_timestamp() on overflow
- [High] can: gs_usb: missing return NULL in gs_usb_get_gs_can() causes
  close UAF race
--

commit 61f420f13efa6bef61585d618315d7689b0358cf
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames

This commit rejects RX CAN error frames that have CAN_RTR_FLAG or
GS_CAN_FLAG_FD set in gs_usb_host_frame_header_valid(), logging a
ratelimited error and jumping to the overflow check in
gs_usb_receive_bulk_callback().

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 6d50abfec9c88..eddc3b90a8cdb 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -697,6 +697,22 @@ static bool gs_usb_host_frame_header_valid(const str=
uct gs_can *dev,
>  				   header->can_dlc, CAN_MAX_RAW_DLC);
> =20
>  		valid =3D false;
> +	} else if (header->can_id & cpu_to_le32(CAN_ERR_FLAG)) {
> +		if (header->can_id & cpu_to_le32(CAN_RTR_FLAG)) {
> +			if (net_ratelimit())
> +				netdev_err(netdev,
> +					   "invalid RTR flag in CAN error frame\n");
> +
> +			valid =3D false;
> +		}
> +
> +		if (header->flags & GS_CAN_FLAG_FD) {
> +			if (net_ratelimit())
> +				netdev_err(netdev,
> +					   "invalid CAN-FD flag in CAN error frame\n");
> +
> +			valid =3D false;
> +		}
>  	}
> =20
>  	if (!valid)

[Severity: High]
Can returning false here cause an out-of-bounds read in
gs_usb_set_timestamp() when GS_CAN_FLAG_OVERFLOW is also set?

In gs_usb_receive_bulk_callback(), a false return from
gs_usb_host_frame_header_valid() jumps straight to check_overflow before
gs_usb_get_rx_data_length() verifies urb->actual_length.  When
GS_CAN_FLAG_OVERFLOW is set and GS_CAN_FEATURE_HW_TIMESTAMP is enabled,
check_overflow calls gs_usb_rx_offload() -> gs_usb_set_timestamp():

drivers/net/can/usb/gs_usb.c:gs_usb_set_timestamp() {
	...
	if (hf->flags & GS_CAN_FLAG_FD)
		timestamp =3D le32_to_cpu(hf->canfd_ts->timestamp_us);
	else
		timestamp =3D le32_to_cpu(hf->classic_can_ts->timestamp_us);
	...
}

On a Classic-CAN-only device with hardware timestamps, parent->hf_size_rx
is only 24 bytes (struct_size(hf, classic_can_ts, 1)).  An invalid error
frame with GS_CAN_FLAG_FD | GS_CAN_FLAG_OVERFLOW therefore reads
hf->canfd_ts->timestamp_us at offsets 76..79, 52 bytes past the RX URB
buffer.

Even when parent->hf_size_rx is large enough, a short bulk IN URB (as
small as 12 bytes) rejected by gs_usb_host_frame_header_valid() or
gs_usb_get_rx_data_length() reads uninitialized or stale kmalloc memory
past urb->actual_length into the hardware timestamp.  Should invalid or
short frames skip hardware timestamping or jump to resubmit_urb instead?

[Severity: High]
Is a return NULL missing in gs_usb_get_gs_can() (from commit "can: gs_usb:
gs_usb_get_gs_can(): consolidate validation of struct gs_can") when the
netdev is not present or not running?

drivers/net/can/usb/gs_usb.c:gs_usb_get_gs_can() {
	...
	if (!netif_device_present(netdev) || !netif_running(netdev))
		netdev->stats.rx_dropped++;

	return dev;
}

Because this falls through and returns dev, gs_usb_receive_bulk_callback()
keeps processing frames for a stopped or closing channel on a multi-channel
device while another channel keeps parent->rx_submitted active:

CPU0 (URB callback)               CPU1 (ifdown)
gs_usb_receive_bulk_callback()    gs_can_close()
  gs_usb_get_gs_can()
    !netif_running(netdev)
    returns dev
  gs_get_tx_context()
  skb =3D dev->can.echo_skb[id]
                                    atomic_set(&dev->active_tx_urbs, 0)
                                    reset dev->tx_context[]
                                    can_rx_offload_disable()
                                    close_candev()
                                      can_flush_echo_skb() (frees skb)
  gs_usb_get_echo_skb(dev, skb, ...)
    gs_usb_set_timestamp()  <-- use-after-free
  atomic_dec(&dev->active_tx_urbs)  <-- underflows below 0
  netif_wake_queue(netdev)

This races with close_candev() for a use-after-free or double free of
echo_skb, underflows active_tx_urbs, and can also queue RX SKBs onto a
disabled can_rx_offload instance or overwrite CAN_STATE_STOPPED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-gs_usb-=
fixes-part2-v3-0-1844aebdb3da@pengutronix.de?part=3D8
