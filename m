Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517203;
	b=XGK3YJueYmYYa7tOfQCfApSXkVbDAs+D/GJUVIAry1QAv31aqzQdv9GZj60hbj21bVY8
	 C8aK1B2KSdeo/EoiwE8UiDWdoBC0poFplwnUlDdC+a7EzNa7uiQyaJm1y6XgNX2h7C8yt
	 4kgfQwFC3dpe+lRxpet1hG13ACrnr6rQjhYeQmymsYX4I6BjxM4s0t1SVgi9wkLy9w06d
	 PZFZSoqXOaxPfM5L3UmPTbcZHNTXBBHzftmPGvp4ezEZj7KER32gCKLHX3hZCsdFjvVPa
	 2v3o6NbVX5qJUJT3R2Rf1WVLOAZvRf9idVDUqeoM9D8UfNaKc2mJQUNLBIdE9XmlxXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t5zmrKRYl1IR0gUvCKXtsTtyH29r9qNlCIQpBhsUWAM=;
	b=w5LEYcH9Dsvq26/JZqdhGG2MD6+c8lxeMzphpGpy88StBpJJaqPyU2gFvOs0T27937dg
	 uipdUzi4XTImgP6ml7arxF/lGresQXGcCZzYT9Fb0WrNDXoMP2Rp8bSv0zqpXQN2dv6T9
	 4iUX4pLL/YeLp/9asxUOOzvhYUnjT1MRKWLdUUML7n1A/zTscBLCOGPDz0s/oufwwaF1Q
	 +6UfIfgeRmbdmA9qU4zj9Ax/OmzlxEY/tPjF4JH9QN9MVPSK8n6vzPqHxLMT3vwT+agHi
	 JGia6XIXdHNd4/KvtH9LQmr9VtEggn6bHwe62KrbM0ewA0Voj6AqHypkSo3ajVHz1Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d81EeTVS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5D0606A32C
	for <linux-can@vger.kernel.org>; Thu, 17 Dec 2026 14:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d81EeTVS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2C711F01565;
	Thu, 17 Dec 2026 14:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517203;
	bh=t5zmrKRYl1IR0gUvCKXtsTtyH29r9qNlCIQpBhsUWAM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d81EeTVSJk/t8669Qhnzfyh1PWDSryrZU9Y0ZP7EbKvmIt+QZuIAcE6CbUtr5VdGw
	 YEds7gQGVkP78I7mCf5hpPLBZSvl5YqYuDVR2Ez7Lhhq6by9V/QmiBudQg5fRwuXLg
	 8MBOsNwTNhM1zr8T0QRynshYE8xYh/OAWMVRIfIXj4Cz35LHd3qhk2YSF/4Hc7P8fb
	 6eXvIS566iUIE1W8fwaGn1jJZVr+KZwJPWn1IYVUXIxr0xniNGrevRXuiSSYMD41px
	 4lgfNEayUiHTvx2NkdAvfcO211a5lt540JlCyoDEBCqHl3iaxOOPuetCBCieSkAkIL
	 6KayEfF1lRcfQ==
Message-ID: <sashiko-outbox-275473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 12/15] can: peak_usb: don't return an uninitialized
 PCAN-USB CAN channel ID
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3TDqXBoYW5lIEdyb3NqZWFu?= <s.grosjean@peak-system.fr>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261217-canfd_check_channel_idx-v12-12-adc1da3ca7b8@peak-system.fr>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr>
 <20261217-canfd_check_channel_idx-v12-12-adc1da3ca7b8@peak-system.fr>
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
Date: Thu, 17 Dec 2026 14:20:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: peak_usb: ethtool EEPROM ops fabricate 0 and omit
  -ENODEV on disconnect
--

commit ebc13be98e338e7e551c39b727140650ee5f885a
Author: St=C3=A9phane Grosjean <s.grosjean@peak-system.fr>

can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID

This commit zero-initializes the local args[] buffer in
pcan_usb_get_can_channel_id() so an uninitialized stack byte is not returned
when pcan_usb_wait_rsp() returns early on a disconnected device.

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/us=
b/peak_usb/pcan_usb.c
> index 0b494b89ba72a..00e608194361c 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
> @@ -386,7 +386,7 @@ static int pcan_usb_get_serial(struct peak_usb_device=
 *dev, u32 *serial_number)
>   */
>  static int pcan_usb_get_can_channel_id(struct peak_usb_device *dev, u32 =
*can_ch_id)
>  {
> -	u8 args[PCAN_USB_CMD_ARGS_LEN];
> +	u8 args[PCAN_USB_CMD_ARGS_LEN] =3D {};
>  	int err;
> =20
>  	err =3D pcan_usb_wait_rsp(dev, PCAN_USB_CMD_DEVID, PCAN_USB_GET, args);

[Severity: Medium]
Should this return -ENODEV on disconnect instead of returning a fabricated
channel ID of 0?

When peak_usb_disconnect() clears PCAN_USB_STATE_CONNECTED,
pcan_usb_wait_rsp() returns 0 without querying the device.  Because 0 is a
valid 8-bit channel ID, peak_usb_get_eeprom() returns a fake 0 to userspace
and overwrites dev->can_channel_id.

In the same window, peak_usb_set_eeprom() also omits the connected check
and reports success without writing to the device.  Returning -ENODEV when
PCAN_USB_STATE_CONNECTED is clear in peak_usb_get_eeprom() and
peak_usb_set_eeprom() (as in peak_usb_ndo_open()) would fix both ops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-canfd_chec=
k_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr?part=3D12
