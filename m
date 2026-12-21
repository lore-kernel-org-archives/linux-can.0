Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833515;
	b=4HmLhKHenJ3CSGW3QTqRZ4yVc2A65Ou0uf9fshjQyh29lnyWjWAB6mFnhmPBDKSnUNaW
	 dkp+VwkwEKiLzjrC9mITaABwAn8UwlZ/lEt1I0BfW9UTsB5I/IaTgr+nfeB/CbhJnt0ag
	 PYvjNRMcIgUJSUTyPLcEz/O1jUS+bSGf5ylTysmFqazhwqkR6Kl3YA/XhcNnCVxjThipf
	 iSliId9MN31uHUfVzlqdFTZwTHwTg5UrsuiJNvUzSU7HjUTq/kpaTp2+IPhKardXQ15eq
	 b1tyuX88ds+XB3vAAZoEvizNoHnMEdgs/8haQc7gNn6nlBKjvln7DcrfwHMkdJbtO8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833515;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ktR3F4AUw/k1J3T0uj4dE9nejcEsemzfsq8fC9OkXmY=;
	b=4Ny/avClvWpB3ypHMp7aBwZ8IYuzBZ/nruPxRD8z2zyKkpyXk7syfRZwtcuw1TyF9lzK
	 n9N4u7G6dEC2pB16uTC6itX6iWcIil7klh55mP08pe5RuZzRyf1CACr3rr/7CtZ9g5Qzb
	 yLXyG6TzV7oYuMaTNtPg+SR76/8AGi1X/toDrDli/76sMoMPBNAArxBDPrFz3v2PbYxc9
	 nZHpLQv/HybOSY693KFKLacqI/kNboXbigv9Gn3WLc7vjQ2cpCasgXTclKdnMzSPdM06/
	 fwH+4Bda+6X2HNQ+nc4NdxuLcvaLXSsKGJZiMXS7vem5VRbGQzyF4xsA1BYW380r5qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0sY7K0P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E61F606A338;
	Mon, 21 Dec 2026 06:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0sY7K0P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 220E31F000D9;
	Mon, 21 Dec 2026 06:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833514;
	bh=ktR3F4AUw/k1J3T0uj4dE9nejcEsemzfsq8fC9OkXmY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M0sY7K0PIyw16AQCjQNBBW/XBaWTVymino4/rV7qFJU0oBm9zGvtjUdL9IMj6Sg3W
	 xRyD10hSLcgcPGC8Bh7TnLPY/pCXmYI6NmLDNToykARFpEw+r/6+eom/2rvbLJSd1C
	 /FH6bh5qJa6t1JEnFuzy9UxNDyiYP8/+T1J+nAbQCI1bfknzOzrKPG7yKsZzW9udsY
	 gmQC34fS2lYMJuWHMwb5Dx7d/jB9UJryUb1JefiU+52nIcSKP+DQlBXMjDMxfuFa/N
	 Rq2IOS/7AviDbPtjbpWu0690wZ2Ux8rJYVrPLI3PTJVy5VzG0mvG43jorsmckwg2ch
	 /6ZefBSnsm+zw==
Subject: Re: [PATCH can-next] can: sun4i_can: add system suspend and resume
From: netdev-bot+sashiko@kernel.org
To: angelo.compagnucci@gmail.com
Cc: mkl@pengutronix.de, mailhol@kernel.org, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 kuba@kernel.org
Date: Mon, 21 Dec 2026 06:11:53 +0000
Message-ID: <179783351365.3144.6785492185821104553@kernel.org>
In-Reply-To: <20261219171547.1341911-1-angelo.compagnucci@gmail.com>
References: <20261219171547.1341911-1-angelo.compagnucci@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 5 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] sun4ican_suspend() does not synchronize with a
  sun4i_can_interrupt() handler that is already running.
- [Medium] A CAN device that went bus-off before system suspend comes
  back from resume with no carrier, and the user cannot recover it with…
- [Medium] When sun4ican_resume() fails, its error path releases the
  clock and reset, but the netdev stays netif_running() and detached.
- [Medium] sun4ican_suspend() never cancels or flushes
  priv->can.restart_work.
- [Medium] sun4ican_suspend() stops TX with netif_stop_queue() and
  netif_device_detach().
- [Medium] can: sun4i_can: netif_start_queue() after
  netif_device_attach() on resume
- [Low] sun4ican_suspend() drops the in-flight TX frame with
  can_free_echo_skb(dev, 0, NULL).
- [Low] sun4ican_suspend() ignores the return value of sun4i_can_stop().

--

can: sun4i_can: add system suspend and resume

This patch adds system sleep callbacks to the sun4i_can driver. On
suspend it stops the queue, puts the controller in reset mode, gates the
clock, asserts the reset and drops any pending echo skb. On resume it
reverses those steps and restarts the controller.

> diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
> index 7765f4ef6ac89..227d0e7bac98a 100644
> --- a/drivers/net/can/sun4i_can.c
> +++ b/drivers/net/can/sun4i_can.c
> @@ -911,10 +911,76 @@ static int sun4ican_probe(struct platform_device *pdev)
>  	return err;
>  }
>  
> +static int sun4ican_suspend(struct device *device)
> +{
> +	struct net_device *dev = dev_get_drvdata(device);
> +	struct sun4ican_priv *priv = netdev_priv(dev);
> +
> +	if (!netif_running(dev))
> +		return 0;
> +
> +	netif_stop_queue(dev);
> +	netif_device_detach(dev);

[Severity: Medium]
netif_stop_queue() and netif_device_detach() only set state bits. Neither
one takes the TX lock. Can a sun4ican_start_xmit() that is already running
on another CPU race with the teardown that follows?

During the suspend phase, TX can still be driven from softirq, for example
net_tx_action() draining the qdisc after the ISR's netif_wake_queue(), or
can-gw and ISO-TP sending from kernel context. sun4ican_start_xmit() does:

    writel(msg_flag_n, priv->base + SUN4I_REG_BUF0_ADDR);

    can_put_echo_skb(skb, dev, 0, 0);

Suppose that runs after the can_free_echo_skb(dev, 0, NULL) below. The
BUF/CMD registers are then written on a gated block, and echo_skb[0]
keeps a stale skb across resume.

The first xmit after resume would then hit "BUG! echo_skb 0 is occupied!"
in can_put_echo_skb(), which frees the new skb while TRANS_REQ is still
issued. The next TX-done interrupt would echo the stale frame instead of
the one actually sent.

Would netif_tx_disable() here close this window?

> +
> +	sun4i_can_stop(dev);

[Severity: Low]
The return value of sun4i_can_stop() is ignored here. If set_reset_mode()
fails, sun4i_can_stop() returns before it masks interrupts:

sun4i_can_stop() {
    ...
	err = set_reset_mode(dev);
	if (err) {
		netdev_err(dev, "could not enter reset mode\n");
		return err;
	}

	/* disable all interrupts */
	writel(0, priv->base + SUN4I_REG_INTEN_ADDR);
    ...
}

In set_reset_mode(), the loop condition tests the locally ORed value:

	} while (retry-- && !(mod_reg_val & SUN4I_MSEL_RESET_MODE));

so the hardware gets only one immediate readback.

On that failure, suspend still gates the clock and returns 0. That leaves
the controller out of reset mode with interrupts armed. flexcan_suspend()
propagates a chip-stop failure and aborts suspend.

The existing sun4ican_close() path also ignores this return. It is not
clear from the code whether the hardware can actually fail here. Should
the suspend path check the error anyway?

> +	clk_disable_unprepare(priv->clk);
> +	reset_control_assert(priv->reset);

[Severity: Medium]
Should this path cancel priv->can.restart_work, the way close_candev()
does with cancel_delayed_work_sync(&priv->restart_work)?

With restart-ms set, a bus-off seen in sun4i_can_err() schedules the work
on the non-freezable system workqueue:

can_bus_off() {
    ...
	if (priv->restart_ms)
		schedule_delayed_work(&priv->restart_work,
				      msecs_to_jiffies(priv->restart_ms));
}

If the work fires after this point, or while resume is running, then
can_restart() calls can_flush_echo_skb(). That flush races without a
lock against the can_free_echo_skb() below on echo_skb[0]. It then calls
netif_carrier_on() and do_set_mode():

can_restart()
  -> sun4ican_set_mode()
    -> sun4i_can_start()     /* registers of a gated, reset block */
    -> netif_wake_queue()    /* on the detached device */

This also overwrites CAN_STATE_SLEEPING with CAN_STATE_ERROR_ACTIVE.

If the set_reset_mode() readback fails on the gated block, can_restart()
turns the carrier off again. After resume the state is ERROR_ACTIVE with
no carrier, and with restart_ms set can_restart_now() returns -EINVAL. The
interface then appears to be stuck.

If the work overlaps the sun4i_can_start() in sun4ican_resume() instead,
two threads run the reset-mode, filter, INTEN, MSEL read-modify-write,
bittiming and normal-mode sequence at once. cmdreg_lock only covers CMD
register writes.

> +
> +	/* A frame still in the TX buffer is lost */
> +	can_free_echo_skb(dev, 0, NULL);

[Severity: High]
Is anything synchronizing with a sun4i_can_interrupt() that is already
running on another CPU?

The IRQ is requested in sun4ican_open() and only freed in sun4ican_close().
During the suspend phase, device IRQs are still enabled and secondary
CPUs are still online. sun4i_can_stop() only writes 0 to INTEN. That
blocks new interrupts but does not wait for a handler that is already
running.

CPU0                                  CPU1
sun4i_can_interrupt()                 sun4ican_suspend()
  can_get_echo_skb(dev, 0, NULL)
    __can_get_echo_skb()
      skb = priv->echo_skb[0];
                                        can_free_echo_skb(dev, 0, NULL)
                                          dev_kfree_skb_any(skb);
      ...
      netif_rx(skb);

Can this lead to a use-after-free or a double free of the echo skb? The
helpers in skb.c leave echo_skb locking to the driver.

Two other effects are possible. The ISR's netif_wake_queue(dev) can run
after the netif_device_detach() above. sun4i_can_err() can also call
can_change_state() or can_bus_off() on the gated block. That overwrites
CAN_STATE_SLEEPING and can schedule restart_work.

On close, the echo flush in close_candev() runs after free_irq(), which
does synchronize. Would a synchronize_irq(dev->irq) or disable_irq()
before gating the clock and freeing the echo skb help here?

[Severity: Low]
The frame dropped here is not counted. can_free_echo_skb() only frees the
skb. The CAN core's own drop paths, close_candev() and can_restart(), use
can_flush_echo_skb(), which does:

			stats->tx_dropped++;
			stats->tx_aborted_errors++;

Since alloc_candev(..., 1) gives echo_skb_max = 1, would
can_flush_echo_skb(dev) work here and keep tx_dropped accurate?

> +
> +	priv->can.state = CAN_STATE_SLEEPING;
> +
> +	return 0;
> +}
> +
> +static int sun4ican_resume(struct device *device)
> +{
> +	struct net_device *dev = dev_get_drvdata(device);
> +	struct sun4ican_priv *priv = netdev_priv(dev);
> +	int err;
> +
> +	if (!netif_running(dev))
> +		return 0;
> +
> +	err = reset_control_deassert(priv->reset);
> +	if (err) {
> +		netdev_err(dev, "could not deassert CAN reset\n");
> +		return err;
> +	}
> +
> +	err = clk_prepare_enable(priv->clk);
> +	if (err) {
> +		netdev_err(dev, "could not enable CAN peripheral clock\n");
> +		goto exit_clock;
> +	}
> +
> +	err = sun4i_can_start(dev);
> +	if (err) {
> +		netdev_err(dev, "could not start CAN peripheral\n");
> +		goto exit_can_start;
> +	}

[Severity: Medium]
What happens to the carrier if the device was bus-off before suspend?

With restart-ms set to 0, sun4i_can_err() -> can_bus_off() calls
netif_carrier_off() and schedules no restart work. Suspend then sets the
state to CAN_STATE_STOPPED and then CAN_STATE_SLEEPING.
sun4i_can_start() here sets CAN_STATE_ERROR_ACTIVE, but nothing calls
netif_carrier_on(). open_candev() handles this case explicitly:

	/* Switch carrier on if device was stopped while in bus-off state */
	if (!netif_carrier_ok(dev))
		netif_carrier_on(dev);

So after resume the controller is in normal mode and reports ERROR_ACTIVE
with the carrier still off, and TX stays blocked.

A manual "ip link set canX type can restart" then fails in
can_restart_now():

	if (priv->state != CAN_STATE_BUS_OFF)
		return -EBUSY;

It looks like only a down/up cycle would recover the interface. Should
resume restore the carrier the way open_candev() and can_restart() do?

> +
> +	netif_device_attach(dev);
> +	netif_start_queue(dev);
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
netif_device_attach() already wakes the TX queue on this path. Suspend
cleared __LINK_STATE_PRESENT and the interface is still running, so it
calls netif_tx_wake_all_queues(dev). That clears
__QUEUE_STATE_DRV_XOFF and lets the qdisc start dequeuing again.

The controller has a single TX buffer and a single echo slot
(alloc_candev(..., 1)). sun4ican_start_xmit() relies only on its own
netif_stop_queue(dev) to keep a second frame out until the TX-done
interrupt wakes the queue again. Can another CPU get into
sun4ican_start_xmit() between these two calls?

CPU0                          CPU1
sun4ican_resume()
  netif_device_attach(dev)
                              sun4ican_start_xmit(skb1)
                                netif_stop_queue(dev)
                                writel(..., BUF0..12)
                                can_put_echo_skb(skb1, ...)
                                TRANS_REQ
  netif_start_queue(dev)
                              sun4ican_start_xmit(skb2)
                                writel(..., BUF0..12)
                                can_put_echo_skb(skb2, ...)
                                  -> echo_skb 0 is occupied!
                                TRANS_REQ

The trailing netif_start_queue() clears DRV_XOFF while the first frame
is still in flight. The next sun4ican_start_xmit() then rewrites
SUN4I_REG_BUF0..12 under the frame being transmitted. It then hits the
"BUG! echo_skb 0 is occupied!" path in can_put_echo_skb(), which frees
the new skb, and still issues TRANS_REQ.

The second frame is lost. Depending on when the controller latches the
TX buffer, the frame on the wire may not match the skb that is later
echoed from echo_skb[0] on TX-done. This breaks the one-frame-in-flight
rule the xmit path depends on.

Since netif_device_attach() already wakes the queue for a running
device, is the trailing netif_start_queue() needed at all?

[Severity: Medium]
On any resume failure, the clock is no longer enabled and the reset is
asserted. This covers the early return after reset_control_deassert()
and both goto labels. The interface stays netif_running() and detached.
Will a later close release them a second time?

When the interface is brought down, or unregister_netdev() runs from
sun4ican_remove() on unbind, sun4ican_close() does this unconditionally:

	sun4i_can_stop(dev);
	clk_disable_unprepare(priv->clk);
	reset_control_assert(priv->reset);

That means MMIO to a clock-gated block held in reset. It also means
clk_disable_unprepare() on a clock whose enable and prepare counts are
already zero. That triggers the "already disabled" and "already
unprepared" warnings in clk_core_disable() and clk_core_unprepare(). If
the clock has another enabler, that consumer's reference gets dropped
instead.

Is some state tracking needed so that sun4ican_close() can tell a failed
resume apart from a normal open?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219171547.1341911-1-angelo.compagnucci%40gmail.com
