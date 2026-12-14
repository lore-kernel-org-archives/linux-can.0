Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284770;
	b=5je+XF2+G3LD3t5ZqdKAmThvqNgjdDZ11hWIr5ZpPk36P2N8GgJaHhX00b4f7KEXr/dR
	 SqkKr/dZxc9mYfA2L3VMuu3wUd20V9d05YUfRSvbZaKnm/JfUD4wL2p3i1oVtKOWUplJ6
	 HoEl2mJdqiXER1wk6hwFMf3a09h9f0V8clivqGrDDCglPpifpAclky8id3xClbKrQVDaB
	 RvG+fPq+FhgPPkgGHVroyo9/pycuVfU4aABmeOmEz13m8QV8C2kYx2AY1qHvi40PN9MY+
	 L55d33ifL/Eo4MD4Pga+ITkKKvZIUT3Zbw7Dr+vr3LGQo70IpMtKHOP0Vw/YW4fAvnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kJgPQ0i/b8AzbFLwjUHoA2YE1QmKteN4YjaO97XpyYQ=;
	b=Ho9KZZ3IHavZ11KyHAKxgjmhstyAsbRAe8z48F1W0Yua30QJziAI/KiUZNRA07FHBOTB
	 PdlOFmeCYj5Fe9jErYZSX/SIr52p69JTNPCu46C/7m8qvxhtq73vOXBq4ZqnMmV8swzyC
	 fipf8t1etEY+YYmTQt5KUsDr614wlwOjMaJfhlCknFXQuU4nGM6HRL2U5qcuTqLS3Y2x7
	 qj9yT4Wyw3Uo4MPQLYrjIFpjnr03jlhHRLQ2HUv58A9bxL/E+ZxWcrbd5sspXEXdTYo7X
	 zDpg8LZbALYBDnN+vResLAu2Kx5fgP28ZyvRsRjKwQMMxaJOoHd+BKQ+6rKfUO9cUog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niXwSSHs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F33606A31D
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niXwSSHs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A7CB1F00936;
	Mon, 14 Dec 2026 21:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284769;
	bh=kJgPQ0i/b8AzbFLwjUHoA2YE1QmKteN4YjaO97XpyYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=niXwSSHstIQkeg0tYtQHotnajCorh5ENVOIncLu65ytqAe60nhOit7qZj+JnPZfCj
	 VP6VfMtwHQ+gQVhQO+RsKwwjPIPAy9RxxEdAWGbG1LWhy3l6gpiir/fF8bQb/6X8p2
	 zfgbOanbW6VlLQ4HFNVHfxOU81Ec8UjJ6Jy8YRpiipMB7JT+CIsUsJee3xFAFlJOQD
	 FZlKhpDsFhSnT54B75rrrUGgOz705Qh+3MGFIPHqVcHiNLYbxiaOHSFYX+B0TkpVVh
	 D12JPTVkwk4pxPSkOcRU0sbD++WHIA+bHnR4Gi9ZMC2MumPWJhIHRpLhA1nwqiLT74
	 rMjC02U8Y1Qtw==
Message-ID: <sashiko-outbox-269511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v3 3/8] can: gs_usb: gs_can_start_xmit(): mask
 invalid parts of CAN ID before sending
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-3-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
 <20261214-b4-gs_usb-fixes-part2-v3-3-1844aebdb3da@pengutronix.de>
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
Date: Mon, 14 Dec 2026 21:46:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] can: gs_usb: overflow path bypasses RX length check causing
  slab OOB read
--

commit 14fd492e95338cc7e3617c05c9f76d86c3661f79
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: gs_can_start_xmit(): mask invalid parts of CAN ID before sendi=
ng

This commit masks out invalid CAN ID bits and flags in gs_can_start_xmit()
before sending CAN-CC and CAN-FD frames to the device.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 7bfe043337ef2..90ce1d3c55136 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -950,8 +950,14 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff =
*skb,
> =20
>  	if (can_is_canfd_skb(skb)) {
>  		cfd =3D (struct canfd_frame *)skb->data;
> +		canid_t can_id =3D cfd->can_id;

[Severity: High]
In gs_usb_receive_bulk_callback(), can the goto check_overflow path
introduced by commit "can: gs_usb: gs_usb_host_frame_header_valid(): drop
CAN frames with invalid DLC" read past the end of the RX URB buffer in
gs_usb_set_timestamp()?

When gs_usb_host_frame_header_valid() returns false, control jumps to
check_overflow and bypasses gs_usb_get_minimum_rx_length() and the
urb->actual_length check:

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
}

drivers/net/can/usb/gs_usb.c:gs_usb_set_timestamp() {
	if (hf->flags & GS_CAN_FLAG_FD)
		timestamp =3D le32_to_cpu(hf->canfd_ts->timestamp_us);
	else
		timestamp =3D le32_to_cpu(hf->classic_can_ts->timestamp_us);
    ...
}

On a classic-CAN device with GS_CAN_FEATURE_HW_TIMESTAMP, gs_usb_probe()
sizes parent->hf_size_rx to 24 bytes for the kmalloc() RX URB buffers.
A packet with an invalid DLC and GS_CAN_FLAG_FD | GS_CAN_FLAG_OVERFLOW
reads hf->canfd_ts->timestamp_us 56 bytes past the end of that buffer.

Even without GS_CAN_FLAG_FD, a short transfer between sizeof(hf->header)
and the full frame size reads 4 uninitialized bytes from the kmalloc()
buffer into the error skb's hardware timestamp.

Later in this series, commit "can: gs_usb: gs_usb_get_rx_data_length():
new function decode the RX'ed data length" also jumps to check_overflow
when data length decoding fails, widening this path.

Validating the minimum RX length before jumping to check_overflow, or
skipping the timestamp read when the buffer has not been validated for it,
would avoid both reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-gs_usb-=
fixes-part2-v3-0-1844aebdb3da@pengutronix.de?part=3D3
