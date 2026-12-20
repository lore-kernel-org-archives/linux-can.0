Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765170;
	b=s9nvtadxECaKhZnFDeqjGXbUd/CQeeMUCbtkP/syBQhkEzkUGTzLFt4i49HwcdhGgTqT
	 HO8ym9YmID8kObMMKhxjO9XdZ6vRc/enxve/2AcJIiwdGGqb0Ui8hUMfp1H9JBdE/NEFv
	 2JBoM+PQ/rrhRrBNYD+7hLfW7in8SQ6H83apoJrEPK+vhXeqB7+uOQOUumXP6Nw/zmSvW
	 pgxzmrHAVNfsUXMbuuk6j89ZRRTuq/kOm3OFNfhj5lMafhRQ1//63hI+4Vt+kvz4VaCAq
	 JcEvNHEMgTPhTsKcw26A7DEeoeZVCglFey5emsuiTrVSaWtPypsNgWbk/rUWCt4Udyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k67Z838ch1WiJVkmRCz8Q9v3o394Qix0Ba3o+mX1iCg=;
	b=qg30XpKa37vGv+XwK5mngcBDsWO4yjsEwa4MekkLNf/JlLFNjbiToEW2Sgcgh94/wZtA
	 dR7YsPQLqHUrK8vMTnoOAibwQ41IQc+GJxZOjpbJerzv2KJ46tBsOiI1/j3KiCtBuqOCZ
	 I2K1Z8+uehGe0gQYsaH6qoiPM+74ceIiJkORwpLO2WEP4AqDncCGNWeH0bXwkNgryMwwp
	 9+9VnNvQ4lyqVHBKAApDmtwcGjEcCzHuwqqn/khb+lDsXQb7NiHfbJDe2Q5PqK7/RX3U9
	 +ek0UQ7szxO323XGARjfxT4AjlEB06mHOjvpxd4XqfV/MwQVup41l5Y+rekFJ5FJ6WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpU54bYK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3D0606A31A;
	Sun, 20 Dec 2026 11:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpU54bYK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 020F11F000D9;
	Sun, 20 Dec 2026 11:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765170;
	bh=k67Z838ch1WiJVkmRCz8Q9v3o394Qix0Ba3o+mX1iCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SpU54bYK2gl8iUpIu0/b1vr8SEarDOpzJrIW3WGNjQew6ZQor7f2n1A1wzRA2E3ft
	 2I5Bg+3uCpsKE+L9KLK2inM5Afz2oGTsuJGE72bZirurmt8xx9TlufvH84QH87408d
	 RE2m79aJTrzCMkkqJuQK0PxFix7AlUa2R0xAXwCQydvGsL9X40EK9G6PQ+gQd1N4OM
	 ex1Ek5sarsnztgf04WWT+59Vsw8H59U64Y9Xo5JpDRgfT7gOw+vP552sLkAP3yRpE1
	 t+C6E2j+528GCFpBVCMwlqK0wK/F012hxF0C+yU2OBMpd7YzkVZovZa89UheAMniTY
	 yuJRDxhC/hUWw==
Message-ID: <sashiko-outbox-280290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v3 2/2] can: sun4i_can: add system suspend and
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-can@vger.kernel.org, linux-sunxi@lists.linux.dev, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261220105501.3650171-3-angelo.compagnucci@gmail.com>
References: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
 <20261220105501.3650171-3-angelo.compagnucci@gmail.com>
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
Date: Sun, 20 Dec 2026 11:12:49 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] can: sun4i_can: clock and reset kept active across suspend
  break restore
- [Medium] can: sun4i_can: reset pulse is no-op on A10/A20, leaving
  stale TX/IRQs
- [Medium] can: sun4i_can: enabling IRQ before attach in
  sun4ican_resume() races TX
- [Medium] can: sun4i_can: missing rtnl_lock() in PM ops races with
  netif_close()
- [Medium] can: sun4i_can: missing rtnl_lock() in suspend races with
  linkwatch
- [Medium] can: sun4i_can: back-to-back reset assert/deassert lacks
  pulse delay on suspend
- [Medium] can: sun4i_can: unchecked sun4i_can_stop() errors in
  suspend/resume
- [Medium] can: sun4i_can: missing rtnl_lock() in sun4ican_suspend()
  races with close
- [Low] can: sun4i_can: sun4ican_resume() transiently wakes TX queue for
  noqueue
--

commit 83e6b854157d001d3cdd001cf7b8ff0dd4489af4
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

can: sun4i_can: add system suspend and resume

This commit adds system suspend and resume callbacks to the sun4i_can
driver via DEFINE_SIMPLE_DEV_PM_OPS, stopping and resetting the
controller on suspend and restarting it on resume.

> diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
> index 7765f4ef6ac89..2879927aac210 100644
> --- a/drivers/net/can/sun4i_can.c
> +++ b/drivers/net/can/sun4i_can.c
> @@ -911,10 +911,77 @@ static int sun4ican_probe(struct platform_device *p=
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

[Severity: Medium]
Can sun4ican_suspend() and sun4ican_resume() race with sun4ican_close()
because neither holds rtnl_lock()?

CAN devices set netns_refund =3D true, and netns_wq is not WQ_FREEZABLE,
so cleanup_net() can still run default_device_exit_net() -> netif_close()
under rtnl_lock() during system suspend if the interface was moved to a
non-init network namespace:

CPU0 (suspend/resume)              CPU1 (netns_wq)
sun4ican_suspend()
  if (!netif_running(dev)) /* ok */
                                   cleanup_net() -> netif_close()
                                     sun4ican_close()
                                       clk_disable_unprepare()
                                       reset_control_assert()
                                       free_irq(dev->irq, dev)
  disable_irq(dev->irq)  <-- freed IRQ
  sun4i_can_stop(dev)    <-- MMIO while gated/in reset

If netif_close() completes between suspend and resume, sun4ican_resume()
also returns early on !netif_running(dev) without calling
netif_device_attach(dev), leaving __LINK_STATE_PRESENT cleared so future
opens fail permanently with -ENODEV.  Holding rtnl_lock() in both PM
callbacks and pairing netif_device_detach()/netif_device_attach() closes
this.

[Severity: Medium]
Without rtnl_lock(), can sun4ican_suspend() also race with
linkwatch_event()?

linkwatch_event() runs on the non-freezable system_dfl_wq under
rtnl_lock() (for example after a bus-off or restart carrier change) and
can reach sun4ican_get_berr_counter() through linkwatch_do_dev() ->
netif_state_change() -> can_fill_info():

CPU0 (suspend)                     CPU1 (linkwatch_event)
                                   rtnl_lock()
                                   __linkwatch_run_queue()
                                     netif_device_present() /* true */
netif_device_detach(dev)
...
reset_control_assert(priv->reset)
                                     ... -> sun4ican_get_berr_counter()
                                       readl(SUN4I_REG_ERRC_ADDR)
                                       <-- MMIO while reset asserted
reset_control_deassert(priv->reset)

On R40 and D1 this reads SUN4I_REG_ERRC_ADDR while hardware reset is
asserted, and linkwatch_do_dev() can also call dev_activate() on the
detached device.

> +
> +	sun4i_can_stop(dev);

[Severity: Medium]
What happens if sun4i_can_stop() fails here or in the sun4ican_resume()
error path?

sun4i_can_stop() returns -ETIMEDOUT early when set_reset_mode() fails,
skipping the writel(0, priv->base + SUN4I_REG_INTEN_ADDR).  On A10/A20
where priv->reset is NULL and the clock stays enabled, ignoring the
return leaves the controller active in normal mode with interrupts
enabled across suspend while echo_skb is flushed.  In sun4ican_resume(),
ignoring a failed fallback sun4i_can_stop() before enable_irq(dev->irq)
lets sun4i_can_interrupt() fire on a CAN_STATE_STOPPED device and wake
the stopped TX queue via netif_wake_queue().

> +
> +	/* Reset mode keeps a TX request and the error counters: reset the
> +	 * controller, so it starts clean on resume. The frame is lost.
> +	 */
> +	reset_control_assert(priv->reset);
> +	reset_control_deassert(priv->reset);

[Severity: Medium]
Does this reset pulse do anything on Allwinner A10 and A20?

Both sun4i-a10-can and sun7i-a20-can use sun4ican_quirks_a10 with
has_reset =3D false, so priv->reset is NULL and reset_control_assert() /
reset_control_deassert() are no-ops.  Because disable_irq() runs before
sun4i_can_stop() and neither stop nor start aborts pending TX or clears
W1C flags in SUN4I_REG_INT_ADDR, an in-flight TX request and latched
interrupts survive across suspend on A10/A20 while can_flush_echo_skb()
frees echo_skb[0].  On resume, a stale SUN4I_INT_TBUF_VLD can spuriously
increment tx_packets or consume a newly queued frame's echo_skb[0] and
wake the single-slot TX queue while TX is still active.

[Severity: Medium]
On R40 and D1, is back-to-back reset_control_assert() and
reset_control_deassert() guaranteed to hold reset long enough?

In drivers/clk/sunxi-ng/ccu_reset.c, ccu_reset_assert() and
ccu_reset_deassert() perform immediate register writes with no delay,
whereas ccu_reset_reset() inserts udelay(10) between them.  Without that
pulse delay, the hardware reset may not clear latched TX requests and
error counters.  Using reset_control_reset(priv->reset) invokes
ccu_reset_reset() directly.

> +	can_flush_echo_skb(dev);

[Severity: Medium]
Can this unlocked can_flush_echo_skb() double-free priv->echo_skb[0] if
sun4ican_close() runs concurrently?

can_flush_echo_skb() has no internal locking, and sun4ican_close() calls
it via close_candev() under rtnl_lock() (reachable during suspend via
the non-freezable netns_wq teardown path):

CPU0 (suspend)                     CPU1 (netns_wq)
sun4ican_suspend()
                                   cleanup_net() -> sun4ican_close()
                                     close_candev()
  can_flush_echo_skb(dev)              can_flush_echo_skb(dev)
    if (priv->echo_skb[0])               if (priv->echo_skb[0])
      kfree_skb(priv->echo_skb[0])         kfree_skb(priv->echo_skb[0])
                                           <-- double free

[ ... ]

> +	enable_irq(dev->irq);
> +
> +	/* Without a running controller, keep the queue stopped */
> +	netif_tx_lock_bh(dev);
> +	netif_device_attach(dev);
> +	if (bus_off || err)
> +		netif_stop_queue(dev);
> +	netif_tx_unlock_bh(dev);

[Severity: Medium]
Can enabling the IRQ before netif_device_attach() race with TX queue
wakeup?

If an interrupt fires in the window between enable_irq() and
netif_tx_lock_bh() (such as a stale SUN4I_INT_TBUF_VLD on A10/A20 or an
immediate bus-off restart), the TX queue can be woken and start a frame
before netif_device_attach() unconditionally wakes all queues again:

CPU0 (resume)                      CPU1 (<hardirq> / <softirq>)
sun4i_can_start(dev)
enable_irq(dev->irq)
                                   sun4i_can_interrupt()
                                     netif_wake_queue(dev)
                                   sun4ican_start_xmit()
                                     netif_stop_queue(dev)
                                     can_put_echo_skb(skb, dev, 0, ...)
                                     /* TX in flight in single buffer */
netif_device_attach(dev)
  netif_tx_wake_all_queues(dev)    <-- wakes queue while TX in flight
                                   sun4ican_start_xmit()
                                     can_put_echo_skb() <-- occupied slot

A second sun4ican_start_xmit() then overwrites the single hardware TX
buffer and hits the occupied echo_skb[0] error path, dropping the frame.
If an error interrupt puts the controller into bus-off right after
enable_irq(), the local bus_off boolean is also stale and leaves the
queue awake.  Moving enable_irq(dev->irq) after netif_tx_unlock_bh(dev)
avoids both races.

[Severity: Low]
Does netif_tx_lock_bh() prevent a concurrent transmit between
netif_device_attach() and netif_stop_queue() when a noqueue root qdisc
is attached?

netif_tx_lock_bh() calls netif_freeze_queues(), which sets
__QUEUE_STATE_FROZEN and releases txq->_xmit_lock rather than holding
it.  On a noqueue qdisc, __dev_queue_xmit() checks only
netif_xmit_stopped(txq) and ignores __QUEUE_STATE_FROZEN:

CPU0 (resume, bus_off || err)      CPU1 (<softirq>, noqueue qdisc)
netif_tx_lock_bh(dev)
  /* freezes queue, unlocks _xmit_lock */
netif_device_attach(dev)
  netif_tx_wake_all_queues(dev)
                                   bcm_tx_timeout_handler() -> can_send()
                                     __dev_queue_xmit()
                                       HARD_TX_LOCK()
                                       !netif_xmit_stopped(txq) /* true */
                                       sun4ican_start_xmit()
                                       <-- TX to stopped controller
netif_stop_queue(dev)

A frame can therefore be written to the stopped controller and pinned in
echo_skb[0].  Holding __netif_tx_lock_bh(netdev_get_tx_queue(dev, 0))
across attach and conditional stop closes this window.

[ ... ]

> +static DEFINE_SIMPLE_DEV_PM_OPS(sun4ican_pm_ops, sun4ican_suspend,
> +				sun4ican_resume);

[Severity: High]
Does keeping priv->clk enabled and priv->reset deasserted across sleep
break hibernation restore and deep suspend-to-RAM where the CCU loses
state?

DEFINE_SIMPLE_DEV_PM_OPS wires sun4ican_suspend() and sun4ican_resume()
into .freeze/.poweroff/.restore as well as suspend/resume, and the
sunxi/sunxi-ng CCU drivers do not save and restore peripheral clock
gates or reset lines.  On hibernation .restore, the boot kernel leaves
the CAN clock gated and (on R40/D1) reset asserted, while the restored
image has netif_running(dev) true; sun4ican_resume() then calls
sun4i_can_start() without re-deasserting priv->reset or re-enabling
priv->clk, hitting a clock-gated and reset-asserted peripheral and
failing with -ETIMEDOUT or a bus fault.

Keeping priv->clk enabled also prevents clock gating during shallow
suspend, and sun4ican_get_berr_counter() already wraps its register read
with clk_prepare_enable() and clk_disable_unprepare().  Disabling the
clock and keeping reset asserted across suspend (and re-enabling them in
resume) avoids the hardware state mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220105501.3650=
171-1-angelo.compagnucci@gmail.com?part=3D2
