Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938205;
	b=fILRNTwgW0fogwSeJOqf0SL3OcNOd8bzj5smw4y2VjbWua9GvdY5mBu+fxw10bjeiXWR
	 E56pr7m+1vREV+2YmcuntoJARb/07m+yBv2rLtzmEiEY5NsDeTVLSA+rcSzrLlUqVEn8j
	 aOih4wf6DjXEs5ZAzeHoz+KqiY3lSfuYts520WsL7i8cdphexnB7at1btx5L7vkvmUy9M
	 6VXvKXl2aBlEHB2W+yOyCIBtKot5gnwd65VgZ3fXwCvEB9nPd94mh7FWopfSLNzf8Ldty
	 cZOhXLpJagjlKaOYP4ysX4f5trQ0EOruRz47O+hEPEpKtdRWYWStgil0SpJJFarAjQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938205;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7Dno4n9pKdvOfd6lNk8OlEKwBSeecz4+7rcKJ8GHkAc=;
	b=b+WmE1MGTSGFVIMtS89Sq66k1jBsi4JMdJbg81S2MOCiahOe5mYGlYBcjPMfch9K1Eya
	 kFpn0a+2smHQg0jApb8sQ01ZhqgCoM2tCdfkVpp4M9IRu/TCynctOdFrbR0JAHP1uSbfK
	 ECDgv7G53FlyHDc+/NgOZDjgomDC+VytlIbbWGOl8KMW8lWizgUFJvhPEbxLn8GOal/Jm
	 Ye8gXHHZ/p3azTjfsJCRi2wdLEYs2NPH8ibfZyJovCOCGHjEHC3q1eJ0HIhx7Mj/Il+Eh
	 /VUcWWS6sjtwuZmKT6tFh0J01+SorLgz5OHNYaQ4bRRwWpmUe8maTfrc7QPtHbGflww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RKrZ/bNa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442DB606A31A;
	Tue, 22 Dec 2026 11:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKrZ/bNa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933521F000D9;
	Tue, 22 Dec 2026 11:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938204;
	bh=7Dno4n9pKdvOfd6lNk8OlEKwBSeecz4+7rcKJ8GHkAc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RKrZ/bNaTK/FEFHUUbbg3zYZ++NqwF0o7yY0dclTpIcGhG5eWpYXOSMnwTVMmQTUq
	 zw7hGL1l0qhpQf6PqVYjyv3VSo2kkJh2aCeZQI8ImL8saj/i6248yjfWu0+i3vi/II
	 C6yHtC8kwky7wwVGZRQbk25TFdV1BSlzFeI+8B7AizaGgE5OFA9lYZS6hsz90jJu15
	 8DhzXExMP/IsKugtu3vI9g1iWTRtKx8TqHgnstIznzcChUqDl7FR3NGF9W2Qt4R27H
	 PX8tQIKS95VTSjuShByBpP0O2rF7dGnfJf+czIX0bJ9NYtyhrzHoKHFfSilFJ2DDUs
	 xC5Qn1nRBry4Q==
Message-ID: <sashiko-outbox-284184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v4 2/2] can: sun4i_can: add system suspend and
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-can@vger.kernel.org, linux-sunxi@lists.linux.dev, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261222105708.1119102-3-angelo.compagnucci@gmail.com>
References: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
 <20261222105708.1119102-3-angelo.compagnucci@gmail.com>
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
Date: Tue, 22 Dec 2026 11:16:44 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] can: sun4i_can: suspend drops completed TX echo and miscounts
  stats
- [Medium] can: sun4i_can: missing rtnl_lock() in PM ops races with
  close and linkwatch
- [Medium] can: sun4i_can: unguarded MMIO in sun4ican_get_berr_counter()
  during suspend
- [Medium] can: sun4i_can: stale W1C IRQs in SUN4I_REG_INT_ADDR on
  A10/A20 resume
- [Medium] can: sun4i_can: TX abort poll in sun4ican_suspend() skips
  SUN4I_STA_TBUF_RDY
- [Medium] can: sun4i_can: unchecked sun4i_can_stop() leaves IRQs
  unmasked on resume
- [Low] can: sun4i_can: missing netif_carrier_off() on resume start
  failure
--

commit 16f042af1fe52f5d062553cc6ccf542548d3506f
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

can: sun4i_can: add system suspend and resume

This commit adds system suspend and resume callbacks to the sun4i_can
driver so an active CAN interface aborts pending TX requests, enters
reset mode, gates its clock, and asserts its reset on suspend, then
restarts the controller on resume.

> diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
> index 7765f4ef6ac89..f846293fa7131 100644
> --- a/drivers/net/can/sun4i_can.c
> +++ b/drivers/net/can/sun4i_can.c

[ ... ]

> @@ -911,10 +912,95 @@ static int sun4ican_probe(struct platform_device *p=
dev)
>  	return err;
>  }
> =20
> +static int sun4ican_suspend(struct device *device)
> +{
> +	struct net_device *dev =3D dev_get_drvdata(device);
> +	struct sun4ican_priv *priv =3D netdev_priv(dev);
> +	u32 sta;
> +
> +	if (!netif_running(dev))
> +		return 0;

[Severity: Medium]
Can sun4ican_suspend() and sun4ican_resume() race with sun4ican_close()
when they check netif_running(dev) and tear down the device without
holding rtnl_lock()?

When a non-init netns holding an up interface exits during suspend,
unfreezable netns_wq runs default_device_exit_batch() ->
__dev_change_net_namespace() -> netif_close() under rtnl_lock():

CPU0 (suspend)                  CPU1 (netns_wq)
sun4ican_suspend()              __dev_change_net_namespace()
  if (!netif_running(dev))        rtnl_lock()
  netif_device_detach(dev)        netif_close()
  ...                               clear __LINK_STATE_START
  can_flush_echo_skb(dev)           sun4ican_close()
  clk_disable_unprepare()             clk_disable_unprepare() <-- underflow
                                      close_candev()
                                        can_flush_echo_skb()  <-- double fr=
ee

The same race can also leave the interface permanently unusable: if
netif_close() clears __LINK_STATE_START between netif_device_detach()
and sun4ican_resume(), resume returns early without calling
netif_device_attach(), so every later __dev_open() fails with -ENODEV.
Taking rtnl_lock() in both PM callbacks would serialize them with
sun4ican_close() and linkwatch_event().

> +	disable_irq(dev->irq);
> +	cancel_delayed_work_sync(&priv->can.restart_work);
> +	netif_device_detach(dev);
> +	netif_tx_disable(dev);
> +
> +	/* Reset mode keeps a pending TX request, and the controller would
> +	 * send it again on resume. Cancel it, and wait for the end of the
> +	 * frame on the bus.
> +	 */
> +	sun4i_can_write_cmdreg(priv, SUN4I_CMD_ABORT_REQ);
> +	if (readl_poll_timeout(priv->base + SUN4I_REG_STA_ADDR, sta,
> +			       !(sta & SUN4I_STA_TRANS_BUSY) ||
> +			       (sta & SUN4I_STA_BUS_OFF), 100,
> +			       20 * USEC_PER_MSEC))
> +		netdev_warn(dev, "could not abort the TX request\n");

[Severity: Medium]
Is polling !(sta & SUN4I_STA_TRANS_BUSY) enough to wait for
SUN4I_CMD_ABORT_REQ to release the TX buffer?

When a TX request is queued while the bus is busy receiving another
frame, SUN4I_STA_TRANS_BUSY is still 0 while SUN4I_STA_TBUF_RDY is 0.
The poll exits immediately before the abort takes effect, so on A10/A20
(which have no reset line) the flushed frame can stay latched and be
transmitted on resume.

Also, if a prior sun4ican_resume() failed sun4i_can_start() and left
the controller in reset mode, SUN4I_REG_STA_ADDR reads its reset default
(0x0000_003c, with SUN4I_STA_TRANS_BUSY set), so the next suspend always
hits the 20 ms timeout with a spurious warning.  Polling
SUN4I_STA_TBUF_RDY and skipping the abort when priv->can.state is
CAN_STATE_STOPPED would handle both cases.

> +	sun4i_can_stop(dev);
> +	can_flush_echo_skb(dev);

[Severity: Medium]
Does unconditionally calling can_flush_echo_skb() here drop the loopback
echo and miscount stats for a frame that actually finished transmitting?

Because disable_irq() runs before netif_tx_disable() and the abort poll,
an in-flight frame that completes on the wire cannot be handled by
sun4i_can_interrupt().  can_flush_echo_skb() then frees priv->echo_skb[0]
without echoing it locally (breaking IFF_ECHO) and increments tx_dropped
and tx_aborted_errors instead of tx_packets and tx_bytes.  Checking
SUN4I_STA_TRANS_OVER in sta before flushing and completing it with
can_get_echo_skb() when set would preserve the echo and counters.

> +	/* As in close. The reset also clears the error counters. */
> +	clk_disable_unprepare(priv->clk);
> +	reset_control_assert(priv->reset);
> +
> +	priv->can.state =3D CAN_STATE_SLEEPING;

[Severity: Medium]
Can sun4ican_get_berr_counter() read SUN4I_REG_ERRC_ADDR while
priv->reset is asserted?

can_fill_info() calls do_get_berr_counter() whenever netif_running(dev)
is true, and sun4ican_get_berr_counter() enables priv->clk and reads
SUN4I_REG_ERRC_ADDR without checking netif_device_present(dev) or
CAN_STATE_SLEEPING.  Because linkwatch_event() runs on unfreezable
system_dfl_wq, it can race with suspend:

CPU0 (suspend)                  CPU1 (system_dfl_wq)
                                linkwatch_event()
                                  __linkwatch_run_queue()
                                    netif_device_present(dev) -> true
sun4ican_suspend()
  netif_device_detach(dev)
  ...
  reset_control_assert()
                                    linkwatch_do_dev()
                                      ... -> can_fill_info()
                                        sun4ican_get_berr_counter()
                                          readl(ERRC) <-- under reset

The same MMIO-under-reset also happens on RTM_GETLINK if
sun4ican_resume() returns early on a reset or clock failure with
netif_running(dev) still true.  On R40/D1, reading registers while
reset is asserted violates hardware state and can return bogus values
or fault the bus.

[ ... ]

> +	/* Start the controller again, also if it was bus-off */
> +	err =3D sun4i_can_start(dev);
> +	if (err) {
> +		netdev_err(dev, "could not start CAN peripheral\n");
> +		sun4i_can_stop(dev);
> +	} else {
> +		netif_carrier_on(dev);
> +	}

[Severity: Low]
Should this error branch call netif_carrier_off(dev) when
sun4i_can_start() fails?

Because sun4ican_suspend() does not clear carrier, an interface that was
not bus-off before suspend stays LOWER_UP even though the controller is
left in reset mode with its TX queue stopped, unlike can_restart() which
turns carrier off on start failure.

> +	/* Without a running controller, keep the queue stopped */
> +	txq =3D netdev_get_tx_queue(dev, 0);
> +	__netif_tx_lock_bh(txq);
> +	netif_device_attach(dev);
> +	if (err)
> +		netif_tx_stop_queue(txq);
> +	__netif_tx_unlock_bh(txq);
> +
> +	enable_irq(dev->irq);

[Severity: Medium]
Can stale write-1-to-clear interrupt flags in SUN4I_REG_INT_ADDR fire
here on Allwinner A10/A20?

In sun4ican_suspend(), dev->irq is disabled for up to 20 ms while
aborting TX and stopping the controller, so TX completion, RX, or error
bits can latch in SUN4I_REG_INT_ADDR.  On A10/A20 priv->reset is NULL,
and neither sun4i_can_stop() nor sun4i_can_start() clears
SUN4I_REG_INT_ADDR before re-enabling SUN4I_REG_INTEN_ADDR.

Because netif_device_attach() wakes the TX queue before enable_irq()
runs, a new post-resume frame can enter echo_skb[0] and the single TX
buffer, and a stale SUN4I_INT_TBUF_VLD will prematurely consume that
echo skb and wake the queue while the frame is still transmitting.
Clearing SUN4I_REG_INT_ADDR in sun4i_can_start() before enabling
interrupts would avoid stale IRQs on resume.

[Severity: Medium]
Can enable_irq() run with hardware interrupts still unmasked when
sun4i_can_stop() fails in the error path above?

sun4i_can_stop() returns early on set_reset_mode() timeout without
clearing SUN4I_REG_INTEN_ADDR (and set_reset_mode() modifies mod_reg_val
before testing it, so it never retries).  If sun4i_can_start() fails
after writing SUN4I_REG_INTEN_ADDR and the fallback sun4i_can_stop()
also fails, priv->clk stays enabled and enable_irq() allows
sun4i_can_interrupt() to fire on a CAN_STATE_STOPPED controller, where
SUN4I_INT_TBUF_VLD can call netif_wake_queue() and undo
netif_tx_stop_queue(txq).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222105708.1119=
102-1-angelo.compagnucci@gmail.com?part=3D2
