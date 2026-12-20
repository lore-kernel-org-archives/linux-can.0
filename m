Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797749489;
	b=vDvupMmqvcXgbpDYp5XLvUhQWwfNZcXy+PIW2FecB/iMy8FEYuHfT+pjAcfhrKmveqeN
	 XmUpOCtoX7jynzBb8ViAQtyr0hUsBLZpr3PPuF7JI2TYvP6tYOuEa4kDnob2c6TDyWVKH
	 Ad5/4J5wp0ZVs4+wED1xm517lLbFGlfI4X77HxWqOI2YkV6mR01JuH79R8Vuv78Bxlu95
	 EjXQX2Te57Z9lvXArgoFHivd3PW59C2qV5WFNHoVS4hcSSPObtbSdhvQUTugeMWnlR0DD
	 f2HZYc9CxZeRm4QP5XkFXQ++XKINvLz6yBXdj1rlLI5y8wjPCdvUdWkCRdz52khBhgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797749489;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=c/U2VOGeZ8O2BoB57zVXwMv+VZHw3shrUDHhwEM1Tz4=;
	b=kf1HiJuU25MW4zENNiY4T2lpY0mP1lx7HfHYP4h9ZIcAElqYgxLORJC+ZezUuRspXINw
	 LF7mU6RUcbxAp2shjyTD0xmzr8oviganJb1wwXolzmvGniRlE36GryfvZtDho8GD0mMSI
	 1EDPtO2qKJgJsgs3oalEKJbCXqkgIR2lvF2OvloPg5wbbV6uDShMllXMJesB90ZjlHETv
	 kgEeDEzMDtKt3I1zlmmHv/v5TYzOcywHEv2NbaHQ30mI/s8NU8Sf3rCBYIABgZ38y490d
	 o1k2B99sADYYwodfDf/fEYPZtREZn+NKwBUMlu+xV6rQ+ZCwKTvWvsStLCmnWxgr/Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+RYzEfb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 020D6606A334;
	Sun, 20 Dec 2026 06:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+RYzEfb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03C2D1F000D9;
	Sun, 20 Dec 2026 06:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797749488;
	bh=c/U2VOGeZ8O2BoB57zVXwMv+VZHw3shrUDHhwEM1Tz4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M+RYzEfbfjxCYEHFkOk7bqtkv87JUkKFoH867iuPV7jwtQJE9rhLALU+skuoBG2V0
	 y/CaNMzNgwkipIZZiSIYzZneeRML5UJokE0nmx5uIi0uSJvuvZiCykH8eBvseFA4xI
	 cXWT0w9UnEfYom4lHCin8yW/rUILdK4bYBcEV4fb6prTDuIN9/JlAtg6Uigiy95BKn
	 XaHE3+SAa2COJ3QukcARj6diusaTdHrfzn8Yxay9F0rKNWsifcUkiLWmkEzyxER0v0
	 vVct8s/gKQLnImS70fWfTuIC9/6Wmn1HOvRPN4nTc1s9TCv4vNcsrb7BJAS0ud0sm+
	 OYRC74HyGqWcw==
Subject: Re: [PATCH net-next 14/16] can: kvaser_usb: refactor endpoint lookup
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, anol@kvaser.com, farhad.alemi@berkeley.edu,
 extja@kvaser.com
Date: Sun, 20 Dec 2026 06:51:27 +0000
Message-ID: <179774948757.3144.8507151873397815731@kernel.org>
In-Reply-To: <20261218102036.781628-15-mkl@pengutronix.de>
References: <20261218102036.781628-15-mkl@pengutronix.de>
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

- [Low] In kvaser_usb_setup_endpoints()
  (drivers/net/can/usb/kvaser_usb/kvaser_usb_core.c), hydra devices no…
- [Low] The commit message says it moves
  "kvaser_usb_leaf_setup_endpoints() to kvaser_usb_core()".

--

can: kvaser_usb: refactor endpoint lookup

This commit removes the hydra endpoint lookup, which required bulk
endpoint addresses 0x82/0x02. It moves the leaf helper into
kvaser_usb_core.c as kvaser_usb_setup_endpoints(), and both hydra and leaf
devices now use it. The dev_setup_endpoints op is removed from struct
kvaser_usb_dev_ops.

Link: https://patch.msgid.link/20260817112052.1477126-1-anol@kvaser.com

> Move kvaser_usb_leaf_setup_endpoints() to kvaser_usb_core() and use with
> both mhydra and leaf. Remove dev_setup_endpoint() from struct
> kvaser_usb_dev_ops.

[Severity: Low]
This isn't a bug, but there is no function named kvaser_usb_core(). The
patch moves the helper into the file kvaser_usb_core.c and renames it to
kvaser_usb_setup_endpoints().

Could the message name the file and the new function instead?

> diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_core.c b/drivers/net/can/usb/kvaser_usb/kvaser_usb_core.c
> index d0a2a2a33c1c8..9687dfb89b4cc 100644
> --- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_core.c
> +++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_core.c
> @@ -926,6 +926,23 @@ static int kvaser_usb_init_one(struct kvaser_usb *dev, int channel)
>  	return err;
>  }
>  
> +static int kvaser_usb_setup_endpoints(struct kvaser_usb *dev)
> +{
> +	struct usb_host_interface *iface_desc;
> +	int ret;
> +
> +	iface_desc = dev->intf->cur_altsetting;
> +
> +	/* use first bulk endpoint for in and out */
> +	ret = usb_find_common_endpoints(iface_desc, &dev->bulk_in,
> +					&dev->bulk_out, NULL, NULL);

[Severity: Low]
For hydra devices, this now takes the first bulk IN and the first bulk OUT
endpoint in descriptor order. The removed
kvaser_usb_hydra_setup_endpoints() only accepted specific addresses:

    if (!dev->bulk_in && usb_endpoint_is_bulk_in(ep) &&
        ep->bEndpointAddress == KVASER_USB_HYDRA_BULK_EP_IN_ADDR)
            dev->bulk_in = ep;

It returned -ENODEV for any interface without the 0x82/0x02 pair.

The commit message covers the ordering part ("the correct in and out
endpoints will always be first"). The address check also stopped
kvaser_usb_probe() from binding an interface that has bulk endpoints but is
not the CAN interface.

The kvaser_usb_table entries, hydra included, use USB_DEVICE() with no
interface filter:

    { USB_DEVICE(KVASER_VENDOR_ID, USB_BLACKBIRD_V2_PRODUCT_ID),

So probe runs for every interface of a matching device.

Suppose a hydra product lists another bulk endpoint before 0x82/0x02, or
has a second interface with bulk endpoints. Would dev->bulk_in and
dev->bulk_out then point at the wrong endpoints?

All command and CAN frame traffic uses these pointers, for example in
kvaser_usb_send_cmd():

    return usb_bulk_msg(dev->udev,
                        usb_sndbulkpipe(dev->udev,
                                        dev->bulk_out->bEndpointAddress),
                        cmd, len, NULL, KVASER_USB_TIMEOUT);

In that case, probe would likely time out in dev_init_card() or
dev_get_software_info(). The other outcome is that the driver claims an
interface it should leave alone.

This depends on descriptor layouts that are not visible in the tree, so it
may be fine for all shipping hydra devices. If so, could the commit message
also say that hydra devices have only one interface with bulk endpoints?
The later kvaser_usb patches in this series do not change this code.

> +
> +	if (ret)
> +		return -ENODEV;
> +
> +	return 0;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218102036.781628-2-mkl%40pengutronix.de
