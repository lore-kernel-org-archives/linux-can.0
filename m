Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998969;
	b=NZ93+3z8vPaH4tNF2iHe5SPbt8bkJXsvwc00jHiRSv0c5EPPNCklvjNWr5Gz2uT2tHVy
	 /lA7Br5ZaExbXqa34OQvBSsH/RjZsA4/HLKIbO12WM8RpsJDPYuqA/bE3f4bEkal8aRs9
	 LZiTQrDAHntLlVEEjao0LFlQiikiG9XzC7D9b6FC2vmen6H/wAYF9Jvyfzd8o3yYOsGzk
	 YO9tmSECJJv/aXCWEwFTDMmOgXfaQglZI9e5gpVSaKXYbwt5w9cYZ7HnD7E6CnZFZH+xw
	 cng5tlq++ni36hPwTsr+56nYC7DHQAtHZunt3BrH99iRwKeS1dPbOxUPFKmKhDv0VTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998969;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=snMLK3naqZGgqF/b7ozOcvQxb6fkqVjAnjcAsdW9XwU=;
	b=MJFL19cfEKHB4PTnuEM1ePUjIioepirHP7ShGAuqJ25rpMh4TIN6I6kdho2Y9HjFM9a6
	 QWKYDx/wqXo+CDdvYJQLNktorOsFfe8N1UbNw8YXwihYG1MpJOYM5W4h8SqwDjGOxyyXD
	 Fd886h2dAbJMz2vQWJJShy1+xnM3boYLkc5iqYhj7AL1aW96SdHBIc5rkPfCy9W/tbP4k
	 ljG00d2guitPlF2Kfk72CMm6QdiqDH2fuyq5WzOyPaq8SUDrpDM937RNUlPsXHiNNv4/1
	 BIxUOe11G5Nd2aViTLwRDaMnzLuADqkRtxAjcPpnRc83Tkg2aArG0A4kX7Nq2f7RW+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxoW+gjK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C084B606A329
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 14:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxoW+gjK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B5FC1F0093B;
	Fri, 11 Dec 2026 14:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998969;
	bh=snMLK3naqZGgqF/b7ozOcvQxb6fkqVjAnjcAsdW9XwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DxoW+gjKpEKKyTngRdkvZV8QWd+CaYgX39G1lfb6EvsnNCixI2/rKIOYskpZZPh2a
	 hhp1eGH+4c+Mfa4RF5afOg/HEWaP5oWWUfWPkMRzGU6qwe7R+50vDBx++RQojfjLQk
	 HQyVaNcTVA/ExyOKLhhnBds5IOr8aHaxxFpKwsf2H+EsJKVdtRDU197W9BdANdXWts
	 VbCBY2+DwImNif68D1hFYZDAOlu0UAFqn+hw/VH3l6h+U/C/DoJbe9CmAG5d4r+0xr
	 NmGI++dEmTen0GlizjMKKTBT5/I+UJUV2QysZWYTKsbauO6qZ9LdS4VD/dudCkeL1S
	 WQvBQiTNGRyaw==
Message-ID: <sashiko-outbox-263658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v3 6/8] can: gs_usb: implement
 CAN_CTRLMODE_BERR_REPORTING for devices without native support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261211-gs_usb-new-features-v3-6-7aa56a3ee16f@pengutronix.de>
References: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
 <20261211-gs_usb-new-features-v3-6-7aa56a3ee16f@pengutronix.de>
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
Date: Fri, 11 Dec 2026 14:22:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] can: gs_usb: gs_update_state() leaks bus errors when
  berr-reporting is off
- [Low] can: gs_usb: data race reading ctrlmode in
  gs_usb_should_handle_can_error()
--

commit 72691718dead47524b7d0d1ef34b02dd6d3479d0
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: implement CAN_CTRLMODE_BERR_REPORTING for devices without nati=
ve support

This commit advertises CAN_CTRLMODE_BERR_REPORTING unconditionally for
gs_usb devices, requests hardware bus-error reporting only when the
firmware supports GS_CAN_FEATURE_BERR_REPORTING, and filters bus-error
frames in gs_usb_should_handle_can_error() when disabled.

Link: https://github.com/candle-usb/candleLight_fw/pull/303

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 1a932658f8457..11a7fb12dd5f2 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -857,7 +857,8 @@ gs_usb_should_handle_can_error(const struct gs_can *d=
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
Can combined error frames still leak bus errors to userspace when
CAN_CTRLMODE_BERR_REPORTING is disabled?

On devices without native GS_CAN_FEATURE_BERR_REPORTING, a bus error
that also triggers a CAN state change returns true earlier in
gs_usb_should_handle_can_error() before reaching this check.
gs_update_state() then copies hf->can_id and hf->classic_can->data into
cf without masking out CAN_ERR_LOSTARB | CAN_ERR_PROT | CAN_ERR_TRX |
CAN_ERR_ACK | CAN_ERR_BUSERROR or zeroing cf->data[0] and
cf->data[2..4].

Should gs_update_state() strip those bus-error flags and payload bytes
when CAN_CTRLMODE_BERR_REPORTING is not set?

[Severity: Low]
Can this plain read of dev->can.ctrlmode race with
can_ctrlmode_changelink()?

On a multi-channel device with another channel already open
(parent->active_channels > 0), neither gs_can_close() nor the
gs_can_open() failure path kills or drains in-flight shared RX URBs.  If
gs_can_open() fails after setting dev->can.state to
CAN_STATE_ERROR_ACTIVE, __dev_open() clears __LINK_STATE_START without
calling synchronize_net(), allowing can_ctrlmode_changelink() to update
priv->ctrlmode while an in-flight URB callback is still running:

CPU0                                CPU1 (URB completion)
__dev_open()
  set_bit(__LINK_STATE_START, ...)
  gs_can_open()
    dev->can.state =3D ERROR_ACTIVE
                                    gs_usb_receive_bulk_callback()
                                      gs_usb_get_gs_can()  (passes)
    usb_control_msg_send() fails
    /* active_channels > 0: skips
     * usb_kill_anchored_urbs() */
  clear_bit(__LINK_STATE_START, ...)
  /* no synchronize_net() */
can_ctrlmode_changelink()
  priv->ctrlmode &=3D ~cm->mask;
  priv->ctrlmode |=3D maskedflags;    gs_usb_should_handle_can_error()
                                      dev->can.ctrlmode  <-- data race

can_ctrlmode_changelink() performs a non-atomic read-modify-write on
priv->ctrlmode under RTNL, so this concurrent unlocked load is a data
race that can trigger KCSAN warnings or misclassify a trailing error
frame for the stopped channel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gs_usb-new=
-features-v3-0-7aa56a3ee16f@pengutronix.de?part=3D6
