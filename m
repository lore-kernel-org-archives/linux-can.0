Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665337;
	b=5kqFNLh4hTb907/E54U3tIIRC3uxtZ85nyoIiUmZGiJnRRoWnttnS7DGMh9WQSo/y3oz
	 VntgxnAup65FT+keTs+r+94FA/vKlq+MfNbz5wnL4vt6P2zKlDGuZP4WErj8XZczL8xo8
	 fUUL9zlH6KfmYJJXzVA5rkwoxgtC9KvsAW+wX8jnb7AA/uVVb/ytF6sucTfQw1taQ0Q+c
	 z+YWNVFSWFHyLPBSBAym8Y8Brom4v1GxC4SSRYBVV/bny6Puucb8OLE7n7tWTfrjikYqx
	 LCIBBSt2ztLAhOY7dS9LbIVh7RDQrNvD8xpywH9tXh8jsXkuw1sbrdEK2bujd6XCX7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665337;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=W5uCQadgG9z4E/4jnP72giByzloCs3q5yqG+6UJNgec=;
	b=oiCpMGT2ha1c5Gf52bssaCvdvQXabMmHxPoTpOT/PMZYQv0+YzqdphXMYI5S44CJCt8Y
	 6FwmuIrTTIP0jYxUg/gCCH0EPpjQFLC/BuoEuaVl9i9e0SBDAVP1F82HM6TQSSWk3tBMH
	 YKz6Y9tI1NJwJmxUbkKwbRMJP5aiNlFnZGyUMtECy1Mnh1mkAj3RamJbU0ZR8vYi601Tf
	 5CCzwcRVRvxjiZs05VPh8Z2/pmo1zWYIvwNuw+2sr7lX4RElUPRt5ewmNwPgh2RGZjy2K
	 xEXHCagYsvnVpfmzfyb1RE/Af2RZZweQW3PrYlz9/OTRAH9vOfaz+H+nzvxQMjxnU4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIEGmmr1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDE0606A333;
	Mon,  7 Dec 2026 17:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIEGmmr1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C7B1F00936;
	Mon,  7 Dec 2026 17:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665337;
	bh=W5uCQadgG9z4E/4jnP72giByzloCs3q5yqG+6UJNgec=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JIEGmmr16942LWttPAQrXeR5OA34/n74vsuBovtjHFBiILoMlVuUZN/nzP886fumA
	 PlwCrJQpMDulbiDHkYGwRyet6sLt4IxfDKTr1s0NdW958nEPojAkskpY0tlw+ABvQq
	 2ve79o64tFpvQ74cVTbUQ/OWZLaUH0n71YRkcUJQOMn/ZNukrtXNzHtFCAVQCbu+x5
	 nrmJa58lATWuSmKnEw/0RdPuimcAa4ImqBnxSw6yy4LSXmhdos0OFyEcSpGTfSHm/I
	 pRhKt1wrMY09WzmBupPd1TBH4CCG+Hfe+dapFP53WuVggQ+PajCAZ0PVopUaA7OJEC
	 HomM8VO2cWOPw==
Subject: Re: [PATCH net-next 21/24] can: peak_usb: don't return an
 uninitialized PCAN-USB CAN channel ID
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, kernel@pengutronix.de, o.rempel@pengutronix.de
Date: Mon, 07 Dec 2026 17:42:16 +0000
Message-ID: <179666533616.3148.10996511563907821892@kernel.org>
In-Reply-To: <20261206173931.2992820-22-mkl@pengutronix.de>
References: <20261206173931.2992820-22-mkl@pengutronix.de>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch zero-initializes args[] in
  pcan_usb_get_can_channel_id()…

--

can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID

This patch zero-initializes the args[] array in
pcan_usb_get_can_channel_id(). The goal is that an ETHTOOL_GEEPROM request
handled after PCAN_USB_STATE_CONNECTED has been cleared no longer copies an
uninitialized stack byte to userspace.

Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-11-abe0099b4585@peak-system.fr

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
> index 6d423b38e9c1e..fccec53b84404 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
> @@ -386,7 +386,7 @@ static int pcan_usb_get_serial(struct peak_usb_device *dev, u32 *serial_number)
>   */
>  static int pcan_usb_get_can_channel_id(struct peak_usb_device *dev, u32 *can_ch_id)
>  {
> -	u8 args[PCAN_USB_CMD_ARGS_LEN];
> +	u8 args[PCAN_USB_CMD_ARGS_LEN] = {};
>  	int err;
>  
>  	err = pcan_usb_wait_rsp(dev, PCAN_USB_CMD_DEVID, PCAN_USB_GET, args);

[Severity: Low]
This stops the stack leak. Does it also mean a read that never reached
the device is now reported as a successful read of channel ID 0?

Once peak_usb_disconnect()->peak_usb_stop_rx() clears
PCAN_USB_STATE_CONNECTED, pcan_usb_wait_rsp() returns success without
doing any USB transfer:

pcan_usb_wait_rsp() {
	/* usb device unregistered? */
	if (!test_bit(PCAN_USB_STATE_CONNECTED, &dev->state))
		return 0;
	...
}

pcan_usb_get_can_channel_id() then takes the success branch and sets
*can_ch_id = args[0], which is now 0.

peak_usb_get_eeprom() in pcan_usb_core.c handles this as a real device
read. It copies the value to userspace and overwrites the ID that was
cached from flash at probe:

	ch_id_le = cpu_to_le32(ch_id);
	memcpy(data, (u8 *)&ch_id_le + eeprom->offset, eeprom->len);

	/* update cached value */
	dev->can_channel_id = ch_id;

So until unregister_candev() runs, both ethtool and the can_channel_id
sysfs attribute (can_channel_id_show()) report 00000000. Since 0 is a
valid user-programmable ID, userspace can't tell it apart from a real
value.

The window only exists during hot-unplug, and the netdev is freed right
afterwards. The commit message also says the null ID is intended.

Would it make sense to return -ENODEV in this case instead, the way
peak_usb_ndo_open() already does?

	if (!test_bit(PCAN_USB_STATE_CONNECTED, &dev->state))
		return -ENODEV;

That would make peak_usb_get_eeprom() fail early, and dev->can_channel_id
would keep its cached value.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206173931.2992820-2-mkl%40pengutronix.de
