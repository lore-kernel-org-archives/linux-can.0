Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769578;
	b=SkwxElSwR2P/W7N0TYuVIBl/WS8uFwvrjxqX98hbJYfJl6hheKp7gx2wy7iS7vn4JYU0
	 qfT9b079SNnCzFvgAF4M3/LQQgA2Jd8L8GBsSRG7hYSaRNf7dQLSR1IYpjb6El/yDSfa8
	 1qqBQLmqwC5GLNVCgDG2wWnYJnc3v27fozznsv0IT0wWOrLyOIM3HY+TcGfGdLGv4nTeO
	 4BmjtGp6Qwi8uuns5Ec3msK+g4ZpbGZzh0JtXewMZjf0mmjmOepg79r07ROk3N5d8Ts4g
	 AI5KIIA4v0f0JIDpNPgmzd3oxHjDuUQ95Shf9ZxpFo4JcRXNBVBvfZVufjBVu90ePdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769578;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xDp5/kS12agn63DyQ9P9MUVOIygTw8bX+gF3OSZTkNY=;
	b=A6AvDhE/UnOhexedAPkK51SqSmAvRg7mu5SkxxUqRGTSPPIMQQcJsKsUvn6ltsmc/8Zh
	 xd4k6F/mcwpz3fjTpISquzDzkLSFtsTxIGQVUCWvq9hOqzrWL+t4b0ezdcMfqcO/EA5Bm
	 rtwKczPvbln+t1kMdDJV46SyMhSCKDl1s92JtP8lhQEvm7xA0quYw+G1c/1Im49Ks1GCM
	 T8/ePZEIxh6IaJTBTu1QRKstLCogFrGrUWcFQTj/z5vuYl+Z5e87PHCjrG89R1L33xQu7
	 S5NuWoVj7RVL9JBzgoS88ROUMnypebes1N3K+/JwQ30apW3C0BxBAAfwHnWFZnm1TCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8d64kig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99790606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 22:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8d64kig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 945CD1F0092B;
	Tue,  8 Dec 2026 22:39:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769578;
	bh=xDp5/kS12agn63DyQ9P9MUVOIygTw8bX+gF3OSZTkNY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K8d64kigejJ57X9b1lVvLiCOCCqhG5LtTY4qNPY+glsxiSZPrtok3JUetUSn9aTi6
	 mwC1dmhJXGYzkTFHlpWG3JieXYBxc7ODXT+c0EK9yNrbLRgZVYEN3pWzqfYuU0jaTs
	 YZ80lIjvn7m1LSgmiS/ebfE540eTVQLgRIK12AThbE/buInzwBMLtLMLiBtRvSUbLx
	 iyEaRgxyLzPkdgY9v6xiH6XPA2YLB84vxoLhYRqkGxPpZ9z+JAWlOIhOjpv1WiumUc
	 lzm3xuieZT1lnKHJ2FBd9LO5PubP6MDJxkHFjWp0XB3YPkc3xP4BdX6fOGyHKoHGD6
	 Of9sVxbTKhsQg==
Message-ID: <sashiko-outbox-257626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v2 5/7] can: gs_usb: implement
 CAN_CTRLMODE_BERR_REPORTING for devices without native support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208-gs_usb-new-features-v2-5-11a4a1c62dc1@pengutronix.de>
References: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
 <20261208-gs_usb-new-features-v2-5-11a4a1c62dc1@pengutronix.de>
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
Date: Tue, 08 Dec 2026 22:39:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] can: gs_usb: gs_update_state() strips CAN_ERR_RESTARTED and
  skips restart
- [Medium] can: gs_usb: gs_update_state() leaks bus errors when
  berr-reporting is off
--

commit ab0b4c1ce5abce1008874d956cd05a7c3f5912fc
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: implement CAN_CTRLMODE_BERR_REPORTING for devices without nati=
ve support

This commit advertises CAN_CTRLMODE_BERR_REPORTING unconditionally in
gs_make_candev(), requests hardware berr reporting in gs_can_open() only
when the firmware supports it, and filters CAN bus error frames in
gs_usb_should_handle_can_error() when berr reporting is disabled.

Link: https://github.com/candle-usb/candleLight_fw/pull/303

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 0abe0cc65118c..c230ea4421f51 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -854,7 +854,8 @@ gs_usb_should_handle_can_error(const struct gs_can *d=
ev, const struct gs_host_fr
>  		return true;
> =20
>  	/* handle CAN bus errors */
> -	if (hf->can_id & cpu_to_le32(CAN_ERR_LOSTARB | CAN_ERR_PROT | CAN_ERR_T=
RX |
> +	if (dev->can.ctrlmode & CAN_CTRLMODE_BERR_REPORTING &&
> +	    hf->can_id & cpu_to_le32(CAN_ERR_LOSTARB | CAN_ERR_PROT | CAN_ERR_T=
RX |
>  				     CAN_ERR_ACK | CAN_ERR_BUSERROR))
>  		return true;

[Severity: Medium]
Can bus error flags and payload bytes still leak into the skb when
CAN_CTRLMODE_BERR_REPORTING is disabled?

In gs_usb_should_handle_can_error(), the CAN_CTRLMODE_BERR_REPORTING check
is skipped whenever an earlier branch, such as a CAN state change, already
returned true.

When a device without native GS_CAN_FEATURE_BERR_REPORTING reports a state
transition and a bus error in the same gs_host_frame, gs_update_state()
leaves CAN_ERR_LOSTARB, CAN_ERR_PROT, CAN_ERR_TRX, CAN_ERR_ACK,
CAN_ERR_BUSERROR, and cf->data[0,2..4] intact in cf.

Masking those bits and zeroing those payload bytes in gs_update_state()
when CAN_CTRLMODE_BERR_REPORTING is unset would avoid leaking them.

[Severity: High]
Does gs_update_state() drop controller restart handling for standalone
CAN_ERR_RESTARTED frames?

In commit "can: gs_usb: gs_update_state(): convert CAN state handling to
can_change_state()", gs_usb_state_get_by_hf() only parses state when
CAN_ERR_CRTL or CAN_ERR_BUSOFF is set.  A standalone CAN_ERR_RESTARTED
frame therefore leaves tx_state and rx_state equal to dev->can.state.

gs_usb_should_handle_can_error() still accepts CAN_ERR_RESTARTED, but
gs_update_state() strips it and returns early:

drivers/net/can/usb/gs_usb.c:gs_update_state() {
	if (cf) {
		canid_t can_id_mask =3D ~(CAN_ERR_BUSOFF | CAN_ERR_RESTARTED);
		...
		cf->can_id =3D le32_to_cpu(hf->can_id) & can_id_mask;
		...
	}

	if (new_state =3D=3D dev->can.state)
		return;

	/* some firmware does automatic CAN bus off recovery, account for this */
	if (hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED) ||
	    (dev->can.state =3D=3D CAN_STATE_BUS_OFF && new_state < CAN_STATE_BUS_=
OFF)) {
		dev->can.can_stats.restarts++;
		...
		if (cf)
			cf->can_id |=3D CAN_ERR_RESTARTED;
	}

	can_change_state(dev->can.dev, cf, tx_state, rx_state);
}

Because new_state equals dev->can.state, gs_update_state() skips
incrementing dev->can.can_stats.restarts, restoring CAN_ERR_RESTARTED on
cf->can_id, and calling can_change_state().  dev->can.state stays stuck in
CAN_STATE_BUS_OFF, and userspace gets a frame without CAN_ERR_RESTARTED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-gs_usb-new=
-features-v2-0-11a4a1c62dc1@pengutronix.de?part=3D5
