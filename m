Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349046;
	b=dHkrboDOTtjOTVy1KavxEYrVjVaKtcTrAal8TKfvXvkCbzDHAYk4bh9wW+fwNrKFKC+e
	 FKfmIz3f7Jm8VzCBKzCyYn3iYzEfFSI9sNWfC4bJ6i0tAxYJP/cJiGgoeJIJOq9u3Y59V
	 NgCqrto206zYnV29OBuTlu/7NM/CyjvdJE8tlnf/C6F1ooZb+udfq6nuE4+w6VBvBuELM
	 HRCrgkp7KeH2w/AWDzabPAHSSdPFRoEcDBA7K98WRLZLDgvu33Cc+8Owrr89fmrxtFkmk
	 xrhi+bt0izbGmofHY5Yqa00Aw1SocYlb4DliIB5xbAPyKJz7KxYhqio0PKCeE5TxThQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KXbf3h/oF/O8VVITfqXFFoIhVwffSldWyLlewZ7jsb0=;
	b=Po3+r8GjwEhIJrSwKf5NVguQW/EcO7cQHMaI/ESz0otVKzVWAJlVh8HOl9u6t3V7F/yr
	 CSPg3ym/Ds3M4zx8rj9nkYnhA7BlLyl25JtKLlET7w5O5liH3bO9Hf7TR8h1YFRKxojSM
	 Y2Af7Qc6eGa7Ipv3v4ernFoErbARleaaNVhO3fY/l+JjN44U8ku8562D5zcUVjTGbPF9y
	 ZZWoiC3bDLIf1ejhPYPGXi6V5u56iQtws9U+YVD8n9cSSQFPi9nhLz5mztsaIaPWo33HH
	 6Sybr5Bqrvg87LzylXG89XIeu8ArbktoGpx6m0qij0etEYPe6XCX1umZDb6B5hBTX1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfEbMdmN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1B3606A31D
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 15:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfEbMdmN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFFBD1F00936;
	Tue, 15 Dec 2026 15:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349046;
	bh=KXbf3h/oF/O8VVITfqXFFoIhVwffSldWyLlewZ7jsb0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PfEbMdmNU4k6bdnAEatkk+HaXSONgjQ9w+JQMqsZ0Onq/kwY6GYjcy7u4klnbmmm/
	 cwMNjq965sU29R+4LbECAHI/3R1wEbHPphTYXlLNa3T/ZFBThy/UIvPUMVj6N4VtTJ
	 vgkYSmwkPNahQrtC+I43kVq57GR8n8up8wS1goOSrEpVTQJsj2Dk1guc8D2nqVl1C0
	 V9llfIBgFEscMCr/y6jsAUKzIibknAoUn2ez9xWLED/CCBB3gtE7W7uRDKibQUtQ8W
	 zyh7xUM2b3guZv83nR73aFM7HPYbye8oDOEda4Qa5HQKlEni+bHz6u9pvvOotZTOdy
	 oqCMRexpSxLVQ==
Message-ID: <sashiko-outbox-270981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 12/15] can: peak_usb: don't return an uninitialized
 PCAN-USB CAN channel ID
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3TDqXBoYW5lIEdyb3NqZWFu?= <s.grosjean@peak-system.fr>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261215-canfd_check_channel_idx-v11-12-f90986b7ff65@peak-system.fr>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
 <20261215-canfd_check_channel_idx-v11-12-f90986b7ff65@peak-system.fr>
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
Date: Tue, 15 Dec 2026 15:37:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: peak_usb: ethtool EEPROM ops fabricate 0 and omit
  -ENODEV on disconnect
--

commit 6ae15908dd1ea4dc6330770dafcbda93ec9b2ffe
Author: St=C3=A9phane Grosjean <s.grosjean@peak-system.fr>

can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID

This commit zero-initializes the local args[] buffer in
pcan_usb_get_can_channel_id() so it does not hold uninitialized stack
bytes when pcan_usb_wait_rsp() returns early on a disconnected device.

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
Should this return -ENODEV on disconnect instead of fabricating a zero
channel ID?

When PCAN_USB_STATE_CONNECTED is cleared during peak_usb_disconnect(),
pcan_usb_wait_rsp() returns 0 without querying hardware.  Because 0x00 is
a valid 8-bit channel ID, peak_usb_get_eeprom() returns a fabricated 0 to
userspace with status 0 and overwrites dev->can_channel_id.

In the same disconnect window, peak_usb_set_eeprom() also returns 0
without writing to the device.  Checking PCAN_USB_STATE_CONNECTED and
returning -ENODEV in peak_usb_get_eeprom() and peak_usb_set_eeprom(), as
peak_usb_ndo_open() does under rtnl_lock(), would cover both operations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-canfd_chec=
k_channel_idx-v11-0-f90986b7ff65@peak-system.fr?part=3D12
