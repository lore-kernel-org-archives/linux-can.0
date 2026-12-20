Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757022;
	b=q0HlrRBGMJBmGzM4KD/OjfWmioRzshJk+y69ohhOOt2nAArA3KfTYckA/dMIbhQYQ4Rh
	 4uTkHQ3JizS93q0btHGDNvI2gu2w7YcHZlU1gGioqcUYsd6dxCLMXt0wLOVsjFNKweDgM
	 6Jlrt0m3mFPxHXYqT7ZA4W2a88dv/5VA5vyTpJTTCKe2HVODJo8VeXOPYxc3LX1VEwnk1
	 /dUYnVVJNEC97niZQzI8kyFBhbzF9syKM9UddIXQ6uGv3XlRQaw8+NnXqcf6bH91LdsR5
	 C5TzIl16ofZ44A5U29aQKGqtx0NXPk2vWQl7zCKKZYGExGy6fQIpBIsXFWLPLT/0ssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757022;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jjfD9xJ9ShdWoYY4ls6zgQFapZr9X7J1U1UKjxJcuRQ=;
	b=BNEIe1YNK/bkflKq/5S2YsLrb6BvgY8z4w8I358l8RCZhwvTMtm4MzKPqiHu72wuH/Ht
	 tLpShCNixkrgXsqB54JTTtmU105EV+FEB7iqfkt77IXyewnPUgZoEd0PVo2VFvhA6gOXG
	 qcnf4QDwZXNXWL2xlfj8JEmkTZ0tO9v9a4fBqQ60yFLdJgb5Kk3I0N4DBkus87L1aFyTv
	 HUj7fq2xDVRs/0nvFmV3v2MWySUL+JxwquHurVNRTrh86raWFLDBxFJvm6C0Qk+dSHeYD
	 Bt7sgYcGIqH6guuba1ZIuEM1ftLGuMEELwQVzjNWiaOJE0sCyQqmb0CoPJ3zQx3iKBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xnexlt7E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC74606A31A;
	Sun, 20 Dec 2026 08:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xnexlt7E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5F81F000D9;
	Sun, 20 Dec 2026 08:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757022;
	bh=jjfD9xJ9ShdWoYY4ls6zgQFapZr9X7J1U1UKjxJcuRQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xnexlt7EWPWgl7erjLKg9ueqLKt9K0mavoqJYGD1f9gnUPQZGGsxzRoQ55uPEOiMY
	 Z2USQMA1FI555bNqhZigifd3NDyiN9bqD4uxWgTQWTSoQl6/EZloQ4TdHMjzSAprvb
	 vKwFMHplFZR6H50DvvhoQchWUzp52CAZomUu93PsSv65uBHuNluf8yA2ZYYeLRGjOz
	 ncf+pPZ0PrqKxnyVPVGjk6elfGXo5G6zSbaS5fcRlr6DtNEOqSDuK48OEe/g//oDmX
	 Ejueu37BKM0N7wCreQtFq7HNsyilBRM9HV3h//EsoURPzRd8+fH1G7ifgLAnXqW/Cu
	 69vxy7EefUpkQ==
Message-ID: <sashiko-outbox-280185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v2 2/2] can: sun4i_can: add system suspend and
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-can@vger.kernel.org, linux-sunxi@lists.linux.dev, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261220084426.3333841-3-angelo.compagnucci@gmail.com>
References: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
 <20261220084426.3333841-3-angelo.compagnucci@gmail.com>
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
Date: Sun, 20 Dec 2026 08:57:01 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] can: sun4i_can: sun4ican_resume() wakes TX queues after start
  failure
- [Medium] can: sun4i_can: sun4ican_resume() early errors leave netdev
  unbalanced
- [Medium] can: sun4i_can: sun4ican_resume() bus-off attach/restart
  ordering race
- [Medium] can: sun4i_can: stale W1C interrupts survive suspend on
  A10/A20
- [Medium] can: sun4i_can: TOCTOU race between get_berr_counter and
  suspend
--

commit e6c225fbee06fbd0b8e23e80b972022d8b9c0b80
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

can: sun4i_can: add system suspend and resume

This commit adds system suspend and resume PM callbacks to the sun4i_can
driver, stopping the controller and gating its clock and reset on suspend
and restoring them on resume. It also guards sun4ican_get_berr_counter()
with a netif_device_present() check while the device is detached.

> diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
> index 7765f4ef6ac89..aafc9108d0b63 100644
> --- a/drivers/net/can/sun4i_can.c
> +++ b/drivers/net/can/sun4i_can.c
> @@ -312,6 +312,10 @@ static int sun4ican_get_berr_counter(const struct ne=
t_device *dev,
>  	u32 errors;
>  	int err;
> =20
> +	/* The controller is off during a system sleep */
> +	if (!netif_device_present(dev))
> +		return -ENODEV;
> +
>  	err =3D clk_prepare_enable(priv->clk);
>  	if (err) {
>  		netdev_err(dev, "could not enable clock\n");

[Severity: Medium]
Can sun4ican_get_berr_counter() still read SUN4I_REG_ERRC_ADDR while the
controller is held in reset during suspend?

sun4ican_get_berr_counter() runs under rtnl_lock(), including from
linkwatch_event() on the non-freezable system_dfl_wq when a carrier change
occurs right before suspend.  Because sun4ican_suspend() does not take
rtnl_lock(), the two paths can interleave:

CPU0 (suspend)                    CPU1 (linkwatch_event)
sun4ican_suspend()                rtnl_lock()
                                  ... -> sun4ican_get_berr_counter()
                                    netif_device_present(dev) -> true
  netif_device_detach(dev)
  sun4i_can_stop(dev)
  clk_disable_unprepare(...)
  reset_control_assert(...)
                                    clk_prepare_enable(priv->clk)
                                    readl(... + SUN4I_REG_ERRC_ADDR)
                                      <-- MMIO read while in reset

Without rtnl_lock() in sun4ican_suspend(), __linkwatch_run_queue() can also
pass its netif_device_present() check before detach and invoke
dev_activate() and netdev_watchdog_up() on the suspended device.  Taking
rtnl_lock() in sun4ican_suspend() would serialize against linkwatch and
other RTNL callers.

[ ... ]

> @@ -911,10 +915,79 @@ static int sun4ican_probe(struct platform_device *p=
dev)
>  	return err;
>  }
> =20
> +static int sun4ican_suspend(struct device *device)
> +{
> +	struct net_device *dev =3D dev_get_drvdata(device);
> +	struct sun4ican_priv *priv =3D netdev_priv(dev);
> +
> +	if (!netif_running(dev))
> +		return 0;
> +
> +	disable_irq(dev->irq);
> +	cancel_delayed_work_sync(&priv->can.restart_work);
> +	netif_device_detach(dev);
> +	netif_tx_disable(dev);
> +
> +	sun4i_can_stop(dev);
> +	clk_disable_unprepare(priv->clk);
> +	reset_control_assert(priv->reset);
> +
> +	/* A frame still in the TX buffer is lost */
> +	can_flush_echo_skb(dev);

[Severity: Medium]
Can stale interrupt flags in SUN4I_REG_INT_ADDR survive suspend on A10/A20
and fire immediately on resume?

On A10 and A20 (sun4ican_quirks_a10.has_reset =3D=3D false), priv->reset is
NULL, so reset_control_assert() is a no-op and clk_disable_unprepare() does
not clear hardware registers.  Because disable_irq() masks the CPU IRQ
before sun4i_can_stop() puts the controller in reset mode, a TX completion
can latch SUN4I_INT_TBUF_VLD in SUN4I_REG_INT_ADDR while the IRQ is masked,
and neither sun4i_can_stop() nor sun4i_can_start() clears it.

When resume re-enables interrupts, sun4i_can_interrupt() immediately sees
the stale SUN4I_INT_TBUF_VLD and either spuriously increments tx_packets
for the frame flushed by can_flush_echo_skb(), or races with the first
post-resume TX to prematurely consume echo_skb[0] and wake the TX queue
while hardware TX is still in progress.  Clearing SUN4I_REG_INT_ADDR before
enabling SUN4I_REG_INTEN_ADDR in sun4i_can_start() would avoid this.

[ ... ]

> +static int sun4ican_resume(struct device *device)
> +{
> +	struct net_device *dev =3D dev_get_drvdata(device);
> +	struct sun4ican_priv *priv =3D netdev_priv(dev);
> +	int err;
> +
> +	if (!netif_running(dev))
> +		return 0;
> +
> +	err =3D reset_control_deassert(priv->reset);
> +	if (err) {
> +		netdev_err(dev, "could not deassert CAN reset\n");
> +		return err;
> +	}
> +
> +	err =3D clk_prepare_enable(priv->clk);
> +	if (err) {
> +		netdev_err(dev, "could not enable CAN peripheral clock\n");
> +		reset_control_assert(priv->reset);
> +		return err;
> +	}

[Severity: Medium]
Do these early error returns leave priv->clk, dev->irq, and the net_device
present bit unbalanced for later close or suspend calls?

device_resume() only logs the error returned from .resume() and leaves the
interface up (netif_running(dev) remains true).  When the interface is
later closed, sun4ican_close() unconditionally runs sun4i_can_stop() with
the clock gated and reset asserted and calls clk_disable_unprepare() a
second time, triggering clock refcount underflow warnings.

A subsequent suspend would also run sun4ican_suspend() again and
double-disable dev->irq, and because __LINK_STATE_PRESENT is never
restored, reopening the interface fails permanently with -ENODEV in
__dev_open() until the driver is rebound.

> +
> +	if (netif_carrier_ok(dev)) {
> +		err =3D sun4i_can_start(dev);
> +		if (err) {
> +			netdev_err(dev, "could not start CAN peripheral\n");
> +			sun4i_can_stop(dev);
> +		}

[Severity: Medium]
Should sun4ican_resume() skip netif_device_attach() when sun4i_can_start()
fails?

After sun4i_can_stop() leaves the controller in reset mode with interrupts
disabled, execution falls through to enable_irq() and
netif_device_attach().  Since netif_running(dev) and netif_carrier_ok(dev)
are still true, netif_device_attach() wakes the TX queues; the next
sun4ican_start_xmit() writes frame data to SUN4I_REG_BUF0_ADDR..BUF12_ADDR
(which alias the acceptance filter registers in reset mode on A10/A20/R40),
parks echo_skb[0], and permanently wedges TX until sun4ican_close().

> +	} else {
> +		/* Bus-off before the suspend: wait for a restart again */
> +		priv->can.state =3D CAN_STATE_BUS_OFF;
> +		can_bus_off(dev);
> +	}
> +
> +	enable_irq(dev->irq);
> +	netif_device_attach(dev);
> +
> +	return err;
> +}

[Severity: Medium]
Can calling can_bus_off() before enable_irq() and netif_device_attach()
race with restart_work and wake the TX queue while a frame is in flight or
while the controller is still in bus-off reset mode?

When restart_ms is set, can_bus_off() immediately schedules restart_work on
the non-freezable system workqueue, which can start the controller and
transmit before sun4ican_resume() finishes:

CPU0 (resume)                     CPU1 (kworker)
sun4ican_resume()
  can_bus_off(dev)
    schedule_delayed_work(...)
                                  can_restart_work()
                                    sun4i_can_start(dev)
                                    netif_wake_queue(dev)
                                    ... -> sun4ican_start_xmit()
                                      netif_stop_queue(dev)
                                      can_put_echo_skb(..., 0, 0)
  enable_irq(dev->irq)
  netif_device_attach(dev)
    netif_tx_wake_all_queues()    <-- wakes queue while TX is in flight

A second concurrent sun4ican_start_xmit() can then overwrite the single
hardware TX buffer and fail can_put_echo_skb() on the occupied echo_skb[0].

Even without an early restart, if bus-off occurred shortly before suspend
and the deferred linkwatch dev_deactivate() has not yet installed
noop_qdisc, netif_device_attach() wakes TX queues while the controller is
still in reset mode with interrupts masked, allowing sun4ican_start_xmit()
to run against a stopped controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220084426.3333=
841-1-angelo.compagnucci@gmail.com?part=3D2
