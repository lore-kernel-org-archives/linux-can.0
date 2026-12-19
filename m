Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701258;
	b=reDspReyL+THIJ5kBaYSIImxkuUa0oxbWR97XjD53z6wEZLIJ+pp5zFMFNUtpoUnFzHZ
	 FnqIVJhhTPt8ueNZnLJdTwldZ3tdYk2UlEKuDbXH4jGi3CJclHW7MK4OooQqzMVJh90Bn
	 idy8qMYr4Ab1OUEJ3qau9S7f+EzOmETdqcEA7TZiTPJm4quvYKNRO+fMngm2n6yh6l3mk
	 /NOEvHr/W4YSQkOmpn1SAfnSyjfe57FDC8SJq4+y+CMIlgaA1Gz1VxmTfnfQ1oUI/TqOP
	 kWsLkuNkP0naBE6bF4xooF10NW+Hm+9u2e0+KHaDX6CwJKjXujBCt0S8bnKFfKWcCcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hlMU4cGe8QBFxF0418SAO0hE6Xs8CRsEYhunA4Z4dRg=;
	b=lJPDwdTG167SsPdv1JdyfbS/pBTTwpzuCNIPONgn7+d4CYzRxEBNpJ/izlhBLPeBAQ5b
	 lcBh/YObpYIR4Eh4hH5wvuockpMVOTu+OGcF4LHDtnzQrq4lGyBZCzTYCdbMRKSxL6cE9
	 OrzcCdH/dri+KgMt6TOBaL+63QItVm6lnn4rMf/+wYuHpJs+kBW41XjfwI3sRoSQ1EBqH
	 e2f+//yg/V2eMCW+InhDkv5RbHcLstpoK3l6FwrBoXbqNlkKEoziuY2uRJVd2yBNbAQnC
	 wjBVK/YxiSe4Kt4vltKa424aG6P0pp4UEl0L64OXlPRw+H+9W0dJLYdgSepR05SXC4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MuaoTZFr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7851F606A32F;
	Sat, 19 Dec 2026 17:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MuaoTZFr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73FB11F000D9;
	Sat, 19 Dec 2026 17:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797701258;
	bh=hlMU4cGe8QBFxF0418SAO0hE6Xs8CRsEYhunA4Z4dRg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MuaoTZFrLDcSQCbBGz+6HHUf/gCn7T+yz2T+g3Jiq6seZGYy7hilMOytZj4dxqjv9
	 zr5Xyeznc7/PVKSfYP/lLA6M+3onbRdaAj3oyGpZosWz6T7yP/E/xOZOMby8eYl5+I
	 U7xHn7PD0WL1U9iEIhFpojLD2pa1peyO26PRbtHeptStpuNDiqanlJE8CcTbrvKIpY
	 3Gz0TKgE8tV2pQLIfohfprV1PlOjBjg+2WM+AFo7wDawpEl8wNioUlS02FN8p5Y/C5
	 kzFGrhmBAt81sO1zYwGxrmd7mB4H8p7IeBTZmjGqCNeqr6yIFnzFxAXXChh2Z7gL6A
	 JY8oxHcPt4UvQ==
Message-ID: <sashiko-outbox-279706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next] can: sun4i_can: add system suspend and resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-can@vger.kernel.org, linux-sunxi@lists.linux.dev, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261219171547.1341911-1-angelo.compagnucci@gmail.com>
References: <20261219171547.1341911-1-angelo.compagnucci@gmail.com>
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
Date: Sat, 19 Dec 2026 17:27:37 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] can: sun4i_can: missing IRQ disable/sync in sun4ican_suspend()
  and resume
- [High] can: sun4i_can: uncanceled restart_work delayed work in
  sun4ican_suspend()
- [Medium] can: sun4i_can: missing netif_tx_disable() in
  sun4ican_suspend()
- [Medium] can: sun4i_can: corrupted bus-off and carrier state across
  suspend/resume
- [Medium] can: sun4i_can: netif_start_queue() after
  netif_device_attach() on resume
- [Medium] can: sun4i_can: missing rtnl_lock() in sun4ican_suspend() vs
  linkwatch
- [Medium] can: sun4i_can: sun4ican_resume() error paths leave netdev
  detached and off
- [Medium] can: sun4i_can: sun4ican_get_berr_counter() reads MMIO while
  reset asserted
- [Medium] can: sun4i_can: sun4ican_suspend() ignores sun4i_can_stop()
  failure
- [Medium] can: sun4i_can: sun4ican_resume() leaves INTEN enabled on
  start error
- [Low] can: sun4i_can: sun4ican_suspend() drops TX skb without stats
  update
--

commit a03dcfd7e347044621cc1b278cd1fc09736c6fe1
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

can: sun4i_can: add system suspend and resume

This commit adds system suspend and resume PM callbacks to the sun4i_can
driver to stop the queue, put the controller in reset mode, and gate its
clock while suspended, then reinitialize it on resume.

> diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
> index 7765f4ef6ac89..227d0e7bac98a 100644
> --- a/drivers/net/can/sun4i_can.c
> +++ b/drivers/net/can/sun4i_can.c
> @@ -911,10 +911,76 @@ static int sun4ican_probe(struct platform_device *p=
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

[Severity: Medium]
Can sun4ican_suspend() race with linkwatch_event() here because rtnl_lock()
is not held?

linkwatch_event() runs on the non-freezable system workqueue under
rtnl_lock() and checks netif_device_present(dev) in __linkwatch_run_queue():

CPU0                              CPU1
sun4ican_suspend()                linkwatch_event()
                                    rtnl_lock()
                                    __linkwatch_run_queue()
                                      netif_device_present(dev) =3D=3D true
  netif_device_detach(dev)
  sun4i_can_stop(dev)
  clk_disable_unprepare(...)
  reset_control_assert(...)
                                      linkwatch_do_dev(dev)
                                        can_fill_info()
                                          sun4ican_get_berr_counter()
                                            readl(SUN4I_REG_ERRC_ADDR)
                                              <-- MMIO while in reset

In addition to reading SUN4I_REG_ERRC_ADDR while priv->reset is asserted,
linkwatch_do_dev() can call dev_activate(dev) during teardown.  Acquiring
rtnl_lock() in sun4ican_suspend() and sun4ican_resume() would serialize
against linkwatch and other RTNL-protected operations.

> +
> +	netif_stop_queue(dev);
> +	netif_device_detach(dev);

[Severity: Medium]
Can an in-flight sun4ican_start_xmit() still be running on another CPU when
sun4ican_suspend() tears down the hardware and frees echo_skb[0]?

Neither netif_stop_queue() nor netif_device_detach() acquires the TX queue
lock (HARD_TX_LOCK) that sch_direct_xmit() holds around ndo_start_xmit():

CPU0                              CPU1
                                  sch_direct_xmit()
                                    HARD_TX_LOCK(dev, txq, ...)
                                    !netif_xmit_frozen_or_stopped(txq)
                                    sun4ican_start_xmit()
sun4ican_suspend()
  netif_stop_queue(dev)
  netif_device_detach(dev)
  sun4i_can_stop(dev)
  clk_disable_unprepare(...)
  reset_control_assert(...)
  can_free_echo_skb(dev, 0, NULL)
                                      writel(..., SUN4I_REG_BUF0_ADDR)
                                        <-- MMIO while clock off/in reset
                                      can_put_echo_skb(skb, dev, 0, 0)
                                        <-- stale skb left in echo_skb[0]

If can_put_echo_skb() runs after can_free_echo_skb(), echo_skb[0] stays
occupied across suspend/resume and the first post-resume transmit fails.
Calling netif_tx_disable(dev) would drain any in-flight transmit first.

> +
> +	sun4i_can_stop(dev);

[Severity: Medium]
Should sun4ican_suspend() check the return value of sun4i_can_stop()?

If set_reset_mode() times out inside sun4i_can_stop(), it returns -ETIMEDOUT
early before clearing SUN4I_REG_INTEN_ADDR.  On A10/A20 where priv->reset
is NULL, the controller stays in operating mode with interrupts enabled
across suspend, so interrupts can fire as soon as clk_prepare_enable() runs
during sun4ican_resume() before sun4i_can_start() reinitializes the chip.

> +	clk_disable_unprepare(priv->clk);
> +	reset_control_assert(priv->reset);

[Severity: High]
Does sun4ican_suspend() leave dev->irq enabled and unsynchronized across
clock gating, reset assertion, and can_free_echo_skb()?

Without disable_irq(dev->irq), an active sun4i_can_interrupt() on another
CPU can race with teardown:

CPU0                              CPU1
sun4ican_suspend()                sun4i_can_interrupt()
  sun4i_can_stop(dev)
  clk_disable_unprepare(...)        readl(SUN4I_REG_INT_ADDR)
  reset_control_assert(...)           <-- MMIO while clock off/in reset
  can_free_echo_skb(dev, 0, NULL)   can_get_echo_skb(dev, 0, NULL)
                                      <-- use-after-free / double free

Because neither can_free_echo_skb() nor can_get_echo_skb() locks
echo_skb[0], and can_free_echo_skb() frees the skb before clearing the
slot, concurrent execution causes a use-after-free and double free; the ISR
can also wake the TX queue while suspended or overwrite priv->can.state.

In addition, omitting disable_irq(dev->irq) lets dpm_resume_noirq() ->
resume_device_irqs() re-enable dev->irq before sun4ican_resume() restores
the clock and reset, and during sun4ican_resume() an early ISR can run in
sun4i_can_start() before priv->can.state changes from CAN_STATE_SLEEPING.
Calling disable_irq(dev->irq) in sun4ican_suspend() before hardware teardown
and enable_irq(dev->irq) in sun4ican_resume() after sun4i_can_start() would
prevent these races.

[Severity: High]
Can priv->can.restart_work fire while suspended or race with post-resume
traffic?

When restart_ms is non-zero and the controller enters bus-off, can_bus_off()
schedules priv->can.restart_work on system_percpu_wq, which is not
freezable.  Because sun4ican_suspend() never cancels it, can_restart() can
run while priv->clk is disabled and priv->reset is asserted, calling
can_flush_echo_skb() locklessly (racing with can_free_echo_skb() for a
use-after-free / double free) and invoking sun4i_can_start() against a
clock-gated, reset-asserted peripheral.

If the work stays armed and fires after sun4ican_resume(), can_restart()
similarly flushes echo_skb[0] and resets the controller concurrently with
live TX and interrupts.  Calling cancel_delayed_work_sync(&priv->can.restar=
t_work)
in sun4ican_suspend() after disabling the IRQ would close this window.

[Severity: Medium]
Can sun4ican_get_berr_counter() now read SUN4I_REG_ERRC_ADDR while
priv->reset is asserted?

can_fill_info() gates priv->do_get_berr_counter only on netif_running(dev),
which stays true while suspended or after a failed sun4ican_resume().  On
R40 and D1 SoCs where priv->reset is present, an RTM_GETLINK query (or
linkwatch notification) invokes sun4ican_get_berr_counter(), which enables
priv->clk and reads SUN4I_REG_ERRC_ADDR while priv->reset is asserted.
Returning early when !netif_device_present(dev) (or when priv->can.state is
CAN_STATE_SLEEPING) would avoid MMIO reads while the controller is in reset.

> +
> +	/* A frame still in the TX buffer is lost */
> +	can_free_echo_skb(dev, 0, NULL);

[Severity: Low]
Should this account for the dropped frame in dev->stats?

Unlike can_flush_echo_skb(), can_free_echo_skb() frees priv->echo_skb[0]
without incrementing tx_dropped or tx_aborted_errors, leaving a frame
discarded on suspend unaccounted in TX statistics.

> +
> +	priv->can.state =3D CAN_STATE_SLEEPING;

[Severity: Medium]
Does overwriting priv->can.state unconditionally corrupt bus-off and carrier
state across suspend/resume?

When the interface enters CAN_STATE_BUS_OFF, can_bus_off() turns carrier off
while netif_running(dev) stays true.  On resume, sun4ican_resume()
unconditionally calls sun4i_can_start(), which puts the controller back on
the bus and sets priv->can.state =3D CAN_STATE_ERROR_ACTIVE (violating manu=
al
bus-off isolation when restart_ms is 0), but never calls netif_carrier_on().

Userspace is then unable to recover with ip link set ... restart because
can_restart_now() rejects it with -EBUSY once priv->state is no longer
CAN_STATE_BUS_OFF, leaving the interface stuck with carrier off until closed
and reopened.

[ ... ]

> +	err =3D sun4i_can_start(dev);
> +	if (err) {
> +		netdev_err(dev, "could not start CAN peripheral\n");
> +		goto exit_can_start;
> +	}
> +
> +	netif_device_attach(dev);
> +	netif_start_queue(dev);

[Severity: Medium]
Can the trailing netif_start_queue(dev) wake the TX queue while a newly
started frame is already in flight?

netif_device_attach() already calls netif_tx_wake_all_queues() when
netif_running(dev) is true:

CPU0                              CPU1
sun4ican_resume()
  netif_device_attach(dev)
    netif_tx_wake_all_queues(dev)
                                  sun4ican_start_xmit()
                                    netif_stop_queue(dev)
                                    writel(..., SUN4I_REG_BUF0_ADDR)
                                    can_put_echo_skb(skb, dev, 0, 0)
  netif_start_queue(dev)
                                  sun4ican_start_xmit()  <-- 2nd TX
                                    writel(..., SUN4I_REG_BUF0_ADDR)
                                      <-- overwrites active TX buffer

Because the controller has a single TX buffer and one echo slot, the second
transmit overwrites SUN4I_REG_BUF0..12 and hits the occupied-slot error in
can_put_echo_skb().  Dropping netif_start_queue(dev) avoids this race.

> +
> +	return 0;
> +
> +exit_can_start:
> +	clk_disable_unprepare(priv->clk);
> +exit_clock:
> +	reset_control_assert(priv->reset);
> +	return err;
> +}

[Severity: Medium]
Does the exit_can_start path leave SUN4I_REG_INTEN_ADDR enabled when
sun4i_can_start() fails in set_normal_mode()?

sun4i_can_start() writes SUN4I_REG_INTEN_ADDR before calling
set_normal_mode(), and does not clear it on timeout.  On A10/A20 where
reset_control_assert(priv->reset) is a no-op, interrupts remain enabled in
hardware whenever the clock is later re-enabled.

[Severity: Medium]
What happens on a later close, reopen, or second suspend if any step in
sun4ican_resume() fails?

device_resume() logs the error and continues resuming with netif_running()
still true, priv->clk disabled, priv->reset asserted, and
__LINK_STATE_PRESENT cleared.  A subsequent sun4ican_close() or
sun4ican_suspend() then runs sun4i_can_stop() against a clock-gated,
reset-asserted device and calls clk_disable_unprepare(priv->clk) a second
time, triggering clock enable_count/prepare_count underflow warnings.

Even after closing the interface, __LINK_STATE_PRESENT remains cleared
because sun4ican_open() never reattaches the netdev, so later attempts to
bring the interface up fail permanently with -ENODEV in __dev_open().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219171547.1341=
911-1-angelo.compagnucci@gmail.com?part=3D1
