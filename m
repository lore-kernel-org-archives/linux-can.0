Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797137620;
	b=nhcJ3/zFtV/cptxhMuln+WmHEES3aKM8OQF3Zpykg7CwX108jPp9diml6sujO6TsoLSw
	 sL/djhcq4lQaAOFXPp9hgN36OLlkD/i6Bzlky5IeykNDkR0kNjPMzFeqdC+q+YZhi8qNg
	 YqHF/gcVr0c0cx3Nz08qutM4OW+sOzmFZiwqemv3SDro/QlOR0k2JxylHbzA+mV3JEc8k
	 N7U4slcxk3cD4QYc2LBWX+UzsTXLePjvqskDIvaBvHpaKv4IJYim3+pX38IoRlgqnw0kB
	 xKAkRXWMZb+TMPVDJF5fzbkJLITmIjlswB4gR9bHyAwvvleYWgleOKzeFx09bdGWAeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137620;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uJSmw3/DHt+N41qRO8wRVMrkTGsNuxYrikiEPbPsfzo=;
	b=gkEmZK2S6cjoLBMIfIucw0tr0bXoPECFK5LVJ6U+nr9o3bgewGOTAI6bQyyS7hHn4HNS
	 AbG+oe11TJ7jKR39FQDSyVipN885dB9aLhvonK++zAAU2uDE9d5XPL9Dd2JWNYxABn0GI
	 cYrJZEkgCDOefu5Ql4xN53aiUg+khoTodtcMVCyTcxMuweslGkrwtDJrP5P92fMG4n5/1
	 62JCM2o1wuWDQ+E+u2PpsVANHJ6q3VeGWzr834gxda3Y3IjGdo9uXr8I9oOW+QeJypwCT
	 kFIyaMj7+A4D9wlvfErzIFiaRq00KjzUvH4RQ1UuaoWPRYOAnTtSs4XkyDqhLVNY/qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxyRKBxT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3D3606A687;
	Sun, 13 Dec 2026 04:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxyRKBxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6928E1F00936;
	Sun, 13 Dec 2026 04:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797137620;
	bh=uJSmw3/DHt+N41qRO8wRVMrkTGsNuxYrikiEPbPsfzo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XxyRKBxTeYV+HCZ2RC6JOO/v4gUgMTVpl6+6lK2p3RoGZqdR/FK3czyLcR9tJfdEl
	 Ap5iFQn3TjIxBWxeyOPH9zgygQmZDOn3pljTwADeZ/sd4eF14GNu1/ktyiUktT+EJ3
	 UQ8xIaCSRm6h3NnJy29IPZMfQ8yQBCZGKUj9xTwKZoP4YsNBnN7NP/Y2z71vhcPnsb
	 FjfRoqQnHpehxP2CnNl+uBZhxeAMI/iIdlX9d9hqzINtEF8HdVdty5XTdxMHtQfpiA
	 g8PI2Iugd4W4VgvGEn7Qa1UKX/83p9mEBFBD33skGYWJLJJmX/QDZ06tj2unLgZLL9
	 ZuNuBjhUA05mw==
Subject: Re: [PATCH v10 08/15] can: peak_usb: register the netdevs only once
 all channels are set up
From: netdev-bot+sashiko@kernel.org
To: s.grosjean@peak-system.fr
Cc: mkl@pengutronix.de, mailhol@kernel.org, wg@grandegger.com,
 error27@gmail.com, lukas.magel@posteo.net, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristmd@gmail.com, tristan@talencesecurity.com,
 stefangun@pm.me, joasantonio108@gmail.com, kuba@kernel.org
Date: Sun, 13 Dec 2026 04:53:38 +0000
Message-ID: <179713761896.3133.14123232738441270694@kernel.org>
In-Reply-To: <20261211-canfd_check_channel_idx-v10-8-dae38e6429e4@peak-system.fr>
References: <20261211-canfd_check_channel_idx-v10-8-dae38e6429e4@peak-system.fr>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] If dev_set_bus(dev, 1) fails, peak_usb_start() leaves
  PCAN_USB_STATE_STARTED set on a channel whose open has failed.
- [Low] The patch moves dev_init(), dev_set_bus(dev, 0) and
  dev_get_can_channel_id() in peak_usb_create_dev()…

--

can: peak_usb: register the netdevs only once all channels are set up

This patch moves register_candev() from peak_usb_create_dev() to
peak_usb_probe(), so the netdevs are registered only after every channel
of the interface is initialized. On multi-channel adapters, the Pro and
FD decoders now ignore records for channels without
PCAN_USB_STATE_STARTED set. peak_usb_ndo_stop() now kills the RX URBs
and calls synchronize_net() before close_candev().

Link: https://lore.kernel.org/r/179633953785.3146.2072007949033451924@kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-252922@kernel.org

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
> index 5dfc2292362da..c243b8f85e32d 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
> @@ -390,9 +390,12 @@ static int pcan_usb_get_can_channel_id(struct peak_usb_device *dev, u32 *can_ch_
>  	int err;
>  
>  	err = pcan_usb_wait_rsp(dev, PCAN_USB_CMD_DEVID, PCAN_USB_GET, args);
> +	/* explicit use of dev_xxx() instead of netdev_xxx() here: this is
> +	 * also called during probe, before the netdev is registered.
> +	 */
>  	if (err)
> -		netdev_err(dev->netdev, "getting can channel id failure: %d\n", err);
> -
> +		dev_err(dev->netdev->dev.parent,
> +			"getting can channel id failure: %d\n", err);

[Severity: Low]
This isn't a bug, but the reason given in this comment also seems to cover
the helpers on the same probe path. Before reaching this dev_err(),
pcan_usb_get_can_channel_id() calls pcan_usb_wait_rsp(), which still logs
through the unregistered netdev:

pcan_usb_wait_rsp() {
    ...
	if (err)
		netdev_err(dev->netdev,
			"waiting rsp f=0x%x n=0x%x failure: %d\n", f, n, err);
    ...
}

These helpers do the same:

  pcan_usb_send_cmd()
  pcan_usb_pro_send_cmd()
  pcan_usb_pro_wait_rsp()
  pcan_usb_pro_send_req()
  pcan_usb_fd_send_cmd()

They are reached from dev_init(), dev_set_bus(dev, 0) and the channel id
read, which now all run before register_candev().

Before this patch, these probe-time messages carried the interface name.
Now they print "(unnamed net_device) (uninitialized)". A failed channel id
read on PCAN-USB would log one of those netdev_err() messages followed by
the new dev_err().

The later patches in the series don't change these helpers. Should they be
converted too, or should the comment be reworded?

>  	else
>  		*can_ch_id = args[0];
>  
> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> index f5c39b43b0fa1..15447106232bc 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c

[ ... ]

> @@ -538,6 +546,10 @@ static int peak_usb_start(struct peak_usb_device *dev)
>  			goto err_adapter;
>  	}
>  
> +	/* make what dev_start() did visible to the RX decoders before they
> +	 * see this channel started (paired with test_bit_acquire())
> +	 */
> +	smp_mb__before_atomic();
>  	set_bit(PCAN_USB_STATE_STARTED, &dev->state);
>  
>  	/* can set bus on now */

[Severity: Medium]
If the dev_set_bus(dev, 1) call that follows fails, does
PCAN_USB_STATE_STARTED stay set on a channel whose open has failed?

The err_adapter and err_tx paths free the TX URBs and kill this channel's
own RX URBs, but they never clear the bit. peak_usb_ndo_open() then does
only this:

	err = peak_usb_start(dev);
	if (err) {
		netdev_err(netdev, "couldn't start device: %d\n", err);
		close_candev(netdev);
		return err;
	}

The netdev never comes up, so peak_usb_ndo_stop() never runs for it. That
is the only place that clears STARTED and calls synchronize_net().

On PCAN-USB Pro, Pro FD and X6, the RX URBs of an open sibling would still
get past the new check in pcan_usb_fd_decode_status() and
pcan_usb_pro_handle_error():

	if (!test_bit_acquire(PCAN_USB_STATE_STARTED, &dev->state))
		return 0;

dev->can.state is still CAN_STATE_STOPPED, because the error path skips
the CAN_STATE_ERROR_ACTIVE store after dev_set_bus(). A bus-off status
record would then count as a state change and reach can_bus_off(netdev).
With restart-ms set, that re-arms restart_work after close_candev() has
cancelled it.

If the device is then unplugged or the module removed:

peak_usb_disconnect()
    unregister_candev(netdev)   <- netdev is down, ndo_stop not called
    free_candev(netdev)         <- restart_work still pending

Isn't this the same closed-channel scenario the commit message says this
patch fixes?

This depends on the firmware reporting bus-off for that channel even
though the host saw an error for the bus-on command. For example, the
device could have executed the command while usb_bulk_msg() returned a
timeout or protocol error.

Would the error path need the same clear_bit() and synchronize_net()
sequence before close_candev() that peak_usb_ndo_stop() now uses?
Clearing the bit alone may not be enough, since a sibling decoder could
already have seen it set.

The later patches in the series leave peak_usb_start() and
peak_usb_ndo_open() unchanged.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-canfd_check_channel_idx-v10-0-dae38e6429e4%40peak-system.fr
