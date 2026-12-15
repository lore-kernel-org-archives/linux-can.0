Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348865;
	b=HKwYNmIBkm2eHJrBGL1QothV28PRbvPAyN73FVrPXbR+/e5otIb5eNftRn31wOVZZ+zH
	 Gx+Y8kqzW4mMceUuJOKu5xdLCuQo7346zRF7RRig8lJ89boCfq0p2tGZB8aXbI2bsiuFt
	 02hzoruZ2lB0a9f1tljdfAwPla3Qs7LYT3qOs70pbJsBprHiCdtWHjPvTmqkiAqJRCM94
	 BndPLOYngZ5FT1TV0PeFfXW/HvW/Dk9jMHTjzOfEhsAsIOog7M+GB066ll5zkzV+dr5ly
	 MbQ1ijZJbPs5EWvxULc8DntG/65GWgD02MV4KMYZkYvOzI9Q1rtCeLYybX8Sa6sTiFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KCo8M5HL9nJPOmhS4YFM1eY2IjnVrKIn0gjO03HaGgg=;
	b=ISYa9qpuyoFMuCVEWVzMq4p/9S3OmetLh3qXLhoXRJBRspGRRK0k9F5ZLxHAmKuLnpT8
	 FZ/wj8mnbk0YGg6WeUV/M68QgCVZLRurH+FdDdf8/vrGL96bIlXFSOzKug5YONmI/oozc
	 w95r5u7HiTAtBM7uJGx8oWDAzMS7ttBBGcHFnqEz+aYGUTjlul/tpW5Y4FRxhoOWX5kWv
	 Z4VsL9By3vmmi3hj1L8bQ1ERkTKSWWEVL/sstaaAvM2XIvxWO+ciRAzKTfnVwGybEe993
	 LeuVlUGocr6OmSphWra2PVQsHb/ANX+Ems262QpyGeag0WF3/J/Sak2Cg75qRg/oWiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEaPLkin;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9222C606A31D
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 15:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEaPLkin
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33C0C1F00936;
	Tue, 15 Dec 2026 15:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348865;
	bh=KCo8M5HL9nJPOmhS4YFM1eY2IjnVrKIn0gjO03HaGgg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iEaPLkinutNGdoZggwI6oAY0TX3NqHFmy/3wOzitV7R9y3H8LKYk171VfyEiUGsXS
	 OV2kJx3lqke6OiiHcQCltTckFQqCEIq/JNf7LWa6r1jwKL7bCCnc5Z4oU7E9tHbmL+
	 6eiZeJ6lKVIKovwwm87qoSzTAMKzLEgSTaaD/zFsJsvhw5UQIGaujyjcyypW2RtaxJ
	 y4PZbqyW8cPusBLL5AzXFXCXE9MKMJYeGtABm2uHHQ19lCCTLJfiUl/wmGcl+jsE9m
	 ZLXdQpdAnK6/XBJLaz95mux2nZuCfrEwTiWO/Cd7tEuFHfN0YkaBiUaz4dW9yMHlrh
	 mm0hdzGs6aWNQ==
Message-ID: <sashiko-outbox-270975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 05/15] can: peak_usb: harden channel handling in
 PCAN-USB FD
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3TDqXBoYW5lIEdyb3NqZWFu?= <s.grosjean@peak-system.fr>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261215-canfd_check_channel_idx-v11-5-f90986b7ff65@peak-system.fr>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
 <20261215-canfd_check_channel_idx-v11-5-f90986b7ff65@peak-system.fr>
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
Date: Tue, 15 Dec 2026 15:34:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: peak_usb: spurious netdev_err() on -EPERM in
  peak_usb_read_bulk_callback()
--

commit 19263f557091c979b308ae94ad29e78b925be865
Author: St=C3=A9phane Grosjean <s.grosjean@peak-system.fr>

can: peak_usb: harden channel handling in PCAN-USB FD

This commit validates channel indices and non-NULL device slots in the
PCAN-USB FD decoders, clears slots in pcan_usb_fd_free(), and adds
peak_usb_stop_rx() to clear PCAN_USB_STATE_CONNECTED under RTNL and poison
RX URB anchors before teardown.

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/c=
an/usb/peak_usb/pcan_usb_core.c
> index a1b17e1e6fea6..f5c39b43b0fa1 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c

[ ... ]

> @@ -904,6 +908,29 @@ int pcan_get_ts_info(struct net_device *dev, struct =
kernel_ethtool_ts_info *info
>  	return 0;
>  }
> =20
> +/*
> + * stop RX on dev and on all its previous siblings: clearing CONNECTED m=
akes
> + * peak_usb_ndo_open() fail, then poisoning the RX anchors waits for run=
ning
> + * completion handlers and makes any later submission on them fail.
> + *
> + * peak_usb_ndo_open() runs under RTNL: clearing CONNECTED under RTNL en=
sures
> + * that no ndo_open() is in progress (so no RX URB is anchored but not y=
et
> + * submitted, which usb_poison_anchored_urbs() would busy-wait on) and t=
hat
> + * any later one fails.
> + */
> +static void peak_usb_stop_rx(struct peak_usb_device *dev)
> +{
> +	struct peak_usb_device *d;
> +
> +	rtnl_lock();
> +	for (d =3D dev; d; d =3D d->prev_siblings)
> +		clear_bit(PCAN_USB_STATE_CONNECTED, &d->state);
> +	rtnl_unlock();
> +
> +	for (d =3D dev; d; d =3D d->prev_siblings)
> +		usb_poison_anchored_urbs(&d->rx_submitted);
> +}

[Severity: Low]
Will poisoning rx_submitted cause peak_usb_read_bulk_callback() to log a
spurious error during teardown?

If an RX URB completion is already running when peak_usb_stop_rx() poisons
rx_submitted, usb_submit_urb() fails with -EPERM on resubmission.
peak_usb_read_bulk_callback() only suppresses -ENODEV and logs a
netdev_err() ("failed resubmitting read bulk urb: -1") for any other error,
so -EPERM should be ignored there as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-canfd_chec=
k_channel_idx-v11-0-f90986b7ff65@peak-system.fr?part=3D5
