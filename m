Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768630;
	b=jSDKd8CowoxQWqbp4KQHawX2RBg7uvrnjWW/9ss/OnPvWSuBuxn/qz0noFCN6wxUNmgH
	 xc7R/8ODnLVw4YzfZgA1SBnoRPlQbRpa1Yf+sze3R7SsM2BqcwvP8yCcsqD2d9tvYafF1
	 8433G+OB9ykievZdhNFbKgYO+/0b9R+uyUVNUc5oaVYeDKS+T6ZRXfV4LbOXbRf8LK56F
	 2YelA6g4FUsqrIxjJNsP3k5cInJzoBFIK3F3Q2mOCbzsAm/yRAFKm1YfjQhCye+J/5ID6
	 DuUTZGmUiq7TjLyVLax0SYZyBcDi+uy8woqluggzDm9pIkrOutfGXl2s4ykk1d2J5Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tttGYya8SM2zMVVFawr6Eudw0CKtSHuis5vPUHxnQWE=;
	b=0QxoO+EgZncRaWPhuiMcHiVcslzepAGKG9iV298IaARxSI8iwuV+YVRMmHoEOmCTeQ5n
	 zNYnzV29wyTWgatMD/Z1tp6rBFdm7sGWLIbEKT9FQhLYGdqDaYb/LuiVtNalNoakV/Rny
	 69chsf62X+zWbMxnq6EKt3HZHYqKYkNwgHU008Hlh9G6kyRjEWErv+ptiO0Ayfsv8l9lp
	 9R7Vu9ig2kn9ew3uugQ0bbRlaCPkr7THV53ShgRjhN1iRVE1GMws5GTKBq5JrmFOBy0P3
	 fx/koIAwzGtu/5pPgsmCgcP3d3lPpTMpC8vN39BlwoHtuIOeMDkyISSut914AethvVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqOSquWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BA4606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 22:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqOSquWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C401F0092B;
	Tue,  8 Dec 2026 22:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768629;
	bh=tttGYya8SM2zMVVFawr6Eudw0CKtSHuis5vPUHxnQWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NqOSquWMDswPXbZWda8gRFeo65u1/g/kuHgoFXihlUqWpCxK0pTbERmz27eXF5lMJ
	 aI5mTiVaNiThUa1OjvTWL2//jDQ4I8HO7TU5e4Wu7bNhgqr/Dm/loKv3k7P7EmcIpk
	 42TaHGG39czesaJhYk/iJqxwlFexn1BjWKXLjjYpO+z8McE9/pp8cQm45HFMYPfb49
	 qdeVKuanrZO8iSIfQ6CynyIvokQO1iMz+IYw9m1W9WR5ZITX9D46jZhCBXRcEjalkx
	 x+utBzssFqOEwYzMcK2NNoeKtVnExFYFcatfd433zc/z5K75N9/gHEoFwGlh82y/mw
	 dQNYsZijOxLFQ==
Message-ID: <sashiko-outbox-257615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v2 4/7] can: gs_usb: gs_usb_state_get_by_hf():
 optionally print recived CAN error frames
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208-gs_usb-new-features-v2-4-11a4a1c62dc1@pengutronix.de>
References: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
 <20261208-gs_usb-new-features-v2-4-11a4a1c62dc1@pengutronix.de>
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
Date: Tue, 08 Dec 2026 22:23:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: gs_usb: standalone CAN_ERR_RESTARTED frames bypassed and
  stripped
--

commit 93687f7c9905dbbcfd8fff1df24ada4d0900d9c5
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: gs_usb_state_get_by_hf(): optionally print recived CAN error f=
rames

This commit adds a netdev_dbg() call in gs_usb_state_get_by_hf() to log
the parsed TX/RX error states, error counters, and error flags from
received CAN error frames.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 36c5025b3c5f2..0abe0cc65118c 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -799,6 +799,21 @@ gs_usb_state_get_by_hf(const struct gs_can *dev, con=
st struct gs_host_frame *hf,
>  			else
>  				tx_state =3D CAN_STATE_ERROR_ACTIVE;
>  		}
> +
> +		const u8 tx_err =3D hf->classic_can->data[6];
> +		const u8 rx_err =3D hf->classic_can->data[7];
> +
> +		netdev_dbg(dev->netdev, "host_frame: TX-state=3D'%s/%u' RX-state=3D'%s=
/%u' %s%s%s%s%s%s%s",
> +			   can_get_state_str(tx_state), tx_err,
> +			   can_get_state_str(rx_state), rx_err,
> +			   hf->can_id & cpu_to_le32(CAN_ERR_BUSOFF) ? "bus-off " : "",
> +			   hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED) ?
> +			   "restarted-after-bus-off " : "",
> +			   err_crtl & CAN_ERR_CRTL_RX_PASSIVE ? "rx-error-passive " : "",
> +			   err_crtl & CAN_ERR_CRTL_RX_WARNING ? "rx-error-warning " : "",
> +			   err_crtl & CAN_ERR_CRTL_TX_PASSIVE ? "tx-error-passive " : "",
> +			   err_crtl & CAN_ERR_CRTL_TX_WARNING ? "tx-error-warning " : "",
> +			   err_crtl & CAN_ERR_CRTL_ACTIVE ? "back-to-error-active " : "");
>  	} else {
>  		tx_state =3D dev->can.state;
>  		rx_state =3D dev->can.state;

[Severity: Medium]
Can standalone CAN_ERR_RESTARTED frames reach this netdev_dbg() or
update the CAN state?

The enclosing check in gs_usb_state_get_by_hf() only tests
CAN_ERR_CRTL | CAN_ERR_BUSOFF.  A standalone CAN_ERR_RESTARTED frame
after bus-off takes the else branch, skipping the debug print and
leaving tx_state and rx_state at CAN_STATE_BUS_OFF.

gs_usb_should_handle_can_error() still forwards the frame to
gs_update_state(), which strips CAN_ERR_RESTARTED from cf->can_id and
returns early on new_state =3D=3D dev->can.state.

As a result, dev->can.state stays stuck in CAN_STATE_BUS_OFF,
dev->can.can_stats.restarts is not incremented, and userspace receives
an error frame without CAN_ERR_RESTARTED.

Adding CAN_ERR_RESTARTED to the condition in gs_usb_state_get_by_hf()
and handling restarts before the early return in gs_update_state()
would fix both the logging and state recovery.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-gs_usb-new=
-features-v2-0-11a4a1c62dc1@pengutronix.de?part=3D4
