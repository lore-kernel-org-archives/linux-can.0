Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797137617;
	b=kaS09PtL70NuB09cILKg95yukrN/7DKgla/nt0KfkjfTKeUVnIkMZcwEvwvF/iHheJzQ
	 p9UoI2ilLXo+wXuBDgTpaHCD+NYAWOJcPwnDd0+buemsEnYFOwEqv/AHLXRLll0N1HVUI
	 YlPI47AhKQfWsvXKLq6t96t7eZHr38GBd61R6vs3NipZRdTj6vMMQYubneP36XB6y0aVu
	 Y+ziTy1sO7/Yls4s2Jdv5PvhW0zUKcSEed1KWWmo3tRauclyM4JZUvW7Yn29YuMA4UMeF
	 LpJzTMdfmZtryTTIj50NCPobDc4A+uoSuOHKhP/Q2JNqesExr4q67E9ObHfwxTbr72A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137617;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=f8jQDPBF96lko01rgjxmiGLIT8VH7bmv74ZD6vbwv8U=;
	b=QH7Wq2/lSI1QdqVapfnSamXtocg4MeNsA+sxnQEPHUZnT0hdOSrBq+3VSPQeN2/dmxyc
	 ouoJ5HeSZA1njogOyMHuy6cSOTIcAFxtyXrtio9RJlSzGiu2xjl6IiVoXBcKSqjxEB7V8
	 oH1NKtOqvnOoSlJymwAhdhEeN48Xk9FCIKT+RsOtb1kSDExvmDuYx4GefJW8q55ruCIFc
	 heyrbtwCdhMpPAeEyHTtXsrj8zJHUw+nbAAb/d/hSzoSD3xxK+hNPj5D+dzwueKTpNwmE
	 YbO9Iy9cFcB3roh5EV4qDDMJPSJQ2m3f7a33bLXAKwyqqYv8pgKFXs9Kc1kyaL2gbgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qiz2g/Fj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B951A606A31D;
	Sun, 13 Dec 2026 04:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qiz2g/Fj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C4B51F00936;
	Sun, 13 Dec 2026 04:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797137617;
	bh=f8jQDPBF96lko01rgjxmiGLIT8VH7bmv74ZD6vbwv8U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Qiz2g/Fjfjv5x5ecjE5aJWEUSlpp7dmUOu7FWjIkTLjRg7LQX+lZzUTwqxpPFo+xV
	 wWCM3zmGEt692SBI5zwFSbsEOIPNxBXfW1cvSyp1YK1GGlFY4RrrhyYvyOXo8uy3UL
	 6TnTH+RJlF74UV5VLNpgzXhyG+hnvFT5QAF3sju8Y6U/rhqkZF0Fid4iESCWU8K0GO
	 ErU8oMZ9MeJDh2L9AtIgb4GoYjalBM5exc9VSklpQPGfv4Nqj6A33jhtkJ4cdsND95
	 nxUzLjLP1jfWCnkw0rGzjQkEjrRWet8YYhXhPIvhjO1/E3UYzRiVsijvQEkxUhUFnc
	 2cSw00CBibQPQ==
Subject: Re: [PATCH v10 04/15] can: peak_usb: replace open-coded bitmask
 operations with bitops
From: netdev-bot+sashiko@kernel.org
To: s.grosjean@peak-system.fr
Cc: mkl@pengutronix.de, mailhol@kernel.org, wg@grandegger.com,
 error27@gmail.com, lukas.magel@posteo.net, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristmd@gmail.com, tristan@talencesecurity.com,
 stefangun@pm.me, joasantonio108@gmail.com, kuba@kernel.org
Date: Sun, 13 Dec 2026 04:53:36 +0000
Message-ID: <179713761617.3133.10991727130789855106@kernel.org>
In-Reply-To: <20261211-canfd_check_channel_idx-v10-4-dae38e6429e4@peak-system.fr>
References: <20261211-canfd_check_channel_idx-v10-4-dae38e6429e4@peak-system.fr>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In peak_usb_start()
  (drivers/net/can/usb/peak_usb/pcan_usb_core.c), PCAN_USB_STATE_STARTED…

--

can: peak_usb: replace open-coded bitmask operations with bitops

This patch turns the PCAN_USB_STATE_* flags of struct peak_usb_device
into bit numbers and makes the state field an unsigned long. It also
switches all users to set_bit(), clear_bit() and test_bit(). This
prevents an update of one flag from overwriting a concurrent update of
another.

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> index 55aad01cd8cac..a1b17e1e6fea6 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c

[ ... ]

> @@ -537,7 +537,7 @@ static int peak_usb_start(struct peak_usb_device *dev)
>  			goto err_adapter;
>  	}
>  
> -	dev->state |= PCAN_USB_STATE_STARTED;
> +	set_bit(PCAN_USB_STATE_STARTED, &dev->state);
>  
>  	/* can set bus on now */
>  	if (dev->adapter->dev_set_bus) {

[Severity: High]
Can PCAN_USB_STATE_STARTED stay set on a channel that failed to open?

The bit is set before dev_set_bus(dev, 1), and the unwind path never
clears it:

peak_usb_start() {
    ...
	if (dev->adapter->dev_set_bus) {
		err = dev->adapter->dev_set_bus(dev, 1);
		if (err)
			goto err_adapter;
	}
    ...
err_adapter:
	...
	for (i = 0; i < PCAN_USB_MAX_TX_URBS; i++) {
		usb_free_urb(dev->tx_contexts[i].urb);
		dev->tx_contexts[i].urb = NULL;
	}
err_tx:
	usb_kill_anchored_urbs(&dev->rx_submitted);

	return err;
}

peak_usb_ndo_open() then calls close_candev() and returns the error. The
netdev never reaches IFF_UP, so peak_usb_ndo_stop() never runs for it.
That is the only place that clears STARTED.

A later patch in this series, "can: peak_usb: register the netdevs only
once all channels are set up", makes the PCAN-USB Pro and FD decoders
ignore records for channels whose STARTED bit is clear. It states that
peak_usb_start() sets the bit and peak_usb_ndo_stop() clears it. That
does not cover the failed-open path.

Take a multi-channel PCAN-USB Pro/FD/X6 with one channel open. Opening a
sibling can fail in dev_set_bus(dev, 1), for example on a usb_bulk_msg()
error or timeout in pcan_usb_pro_set_bus()->pcan_usb_pro_send_cmd().
Would a bus-off record for that sibling then still pass this check?

pcan_usb_pro_handle_error() {
	if (!test_bit_acquire(PCAN_USB_STATE_STARTED, &dev->state))
		return 0;
	...
		can_bus_off(netdev);
}

dev->can.state is CAN_STATE_STOPPED here, not CAN_STATE_BUS_OFF, so the
record would reach can_bus_off(). With restart_ms set, can_bus_off()
does this:

	if (priv->restart_ms)
		schedule_delayed_work(&priv->restart_work,
				      msecs_to_jiffies(priv->restart_ms));

That runs on a netdev whose close_candev() has already cancelled
restart_work. Only close_candev() and can_restart_now() cancel it, and
unregister_candev() on a down netdev does not call ndo_stop.

Could peak_usb_disconnect()->unregister_candev()->free_candev() then
free the can_priv while restart_work is still pending? Even before the
unplug, can_restart() would run do_set_mode(CAN_MODE_START) on a netdev
that is down.

Single-channel adapters have a smaller problem. On the next open, the
newly submitted RX URBs would pass the STARTED test in
peak_usb_read_bulk_callback() before dev_start() has run for that open.

The open-coded version had the same gap. The difference now is that the
later patch in this series relies on the bit being clear for every
closed channel.

Would clearing the bit on the err_adapter path fix this? Setting it only
after dev_set_bus(dev, 1) succeeds would also work.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-canfd_check_channel_idx-v10-0-dae38e6429e4%40peak-system.fr
