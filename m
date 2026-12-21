Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890389;
	b=XybHsKMFD4dbwmgZRsgZCg23Q8NnDwimz7WBoQ1Cqhddw2MEzjZKlQv736WJcU0q2nfL
	 ixtYUCqZRztzdjfxhv0FqVHR+TVUR9cO8F0zWS21zP5umWI4TrT/E3a1ozsLdHIeGW5yr
	 uDXpDR4OuYiGlr3eOVEENSL0jLDAhO2sjJOhmHDPkakUS490r1iB8cTgL0SClZ3G/W0TG
	 rWG7BSzejOkBrZIIHRT0Knu/HU6I+pN3SMWIwGi+BYhPdSWFQ94092k2q5xuLctQpIhiC
	 PCNAvME1Qyj2Ei6Mn7Ps26HGuHwUm4k6ELM1LsTPvFdPuQHLPO/ZpaEAAZ053jpAQrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890389;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nueXY/hQ9Nfc6zbx86H5EI/3EFQrcJczYgxuLvYYIbs=;
	b=2XJ7vp6Kdjjlxq6p98+Am2y+heMQxD4/7C2y0KiGDRMsdvagrw9BTQLqEUL2tkmJ940j
	 C2mBsFTknOLTZVKF8EAM945O0KoPpnWylrb5k6J8qXxiDUHAEgb2AKIHK0419+08TU1gC
	 9l33A1bj76ZoS9yqaa6SIDkhLl0Hmp7a4uSoQQmYIOjv5SO6ruEq4eRnFLpSFd7k1LXXi
	 vUpVfwha58CiyJ7IRdtGBWwPYjVLGz7zoulhFm3UpON+VwCQaB/s6TC2gKm5kjk2FSszU
	 YmNV/zFEo+gyTy9mId/U2LiRtxY/L1ZBWHLMTSD0gIZgfYwXtRbwf/HQ6LS0hJk4wyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f525EoRY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AE3606A330;
	Mon, 21 Dec 2026 21:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f525EoRY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 271341F000DE;
	Mon, 21 Dec 2026 21:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890388;
	bh=nueXY/hQ9Nfc6zbx86H5EI/3EFQrcJczYgxuLvYYIbs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=f525EoRYlqN7eSPaBrESW3Q2M30ZdHoFUs/1d8LDvuKY1TQTPxewfosuzkrvu+tJx
	 x7U3PmwYzMWPHBPVXWvll1/gyd3i2gTiHQPMubcTrc60D+4HSKkK2IpIHcWVN8n3lA
	 wC09YQjUu8JlNfDNvHcnL85vPCJLd+BpAZN0ur8p91YvJXfUNIeKBSOXeS/FmZMh9v
	 yYexJFbSPYM39pKl6Pj4gpSSkbNk6X0LZYagRsmWozcoOQSUuBz660jy8Of4J80GUD
	 bqji7LdV09iHuGaLgqRg4V6yThpBTebXwxt4ha7EumXttLlzOpuBF1ip+DiF8QvAM0
	 dbx7QirD6FH6g==
Subject:
 Re: [PATCH can-next v2 2/2] can: sun4i_can: add system suspend and resume
From: netdev-bot+sashiko@kernel.org
To: angelo.compagnucci@gmail.com
Cc: mkl@pengutronix.de, mailhol@kernel.org, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 kuba@kernel.org
Date: Mon, 21 Dec 2026 21:59:47 +0000
Message-ID: <179789038773.3130.1081923206963384956@kernel.org>
In-Reply-To: <20261220084426.3333841-3-angelo.compagnucci@gmail.com>
References: <20261220084426.3333841-3-angelo.compagnucci@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] sun4ican_resume() in drivers/net/can/sun4i_can.c has two early
  error exits.
- [Medium] In sun4ican_resume(), if sun4i_can_start() fails (lines
  966-970), the driver calls sun4i_can_stop().
- [Medium] sun4ican_suspend() masks the IRQ line with disable_irq() (line
  926) before it stops the hardware.
- [Medium] can: sun4i_can: sun4ican_resume() bus-off attach/restart
  ordering race
- [Low] The new netif_device_present() guard in
  sun4ican_get_berr_counter() (drivers/net/can/sun4i_can.c:316) is a…

--

can: sun4i_can: add system suspend and resume

This patch adds system sleep callbacks to the sun4i CAN driver. On suspend,
it disables the IRQ and detaches the device. It also puts the controller
in reset, gates its clock and flushes any pending echo skb. On resume, it
restores the reset and clock and restarts the controller, unless the
controller was bus-off before the suspend.

> diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
> index 7765f4ef6ac89..aafc9108d0b63 100644
> --- a/drivers/net/can/sun4i_can.c
> +++ b/drivers/net/can/sun4i_can.c
> @@ -312,6 +312,10 @@ static int sun4ican_get_berr_counter(const struct net_device *dev,
>  	u32 errors;
>  	int err;
>  
> +	/* The controller is off during a system sleep */
> +	if (!netif_device_present(dev))
> +		return -ENODEV;
> +
>  	err = clk_prepare_enable(priv->clk);

[Severity: Low]
Does this check keep the error counter read away from a controller in
reset? The only caller is can_fill_info(), which runs under RTNL.
sun4ican_suspend() takes neither RTNL nor any driver lock.

can_fill_info() can be reached from the non-freezable linkwatch worker
while dpm_suspend() runs the device callbacks:

linkwatch_event()->__linkwatch_run_queue()->rtmsg_ifinfo()
    ->can_fill_info()->sun4ican_get_berr_counter()

So this interleaving looks possible:

CPU0                                  CPU1
sun4ican_get_berr_counter()
  netif_device_present() == true
                                      sun4ican_suspend()
                                        netif_device_detach()
                                        sun4i_can_stop()
                                        clk_disable_unprepare()
                                        reset_control_assert()
  clk_prepare_enable()
  readl(SUN4I_REG_ERRC_ADDR)

The clock refcount still ends up balanced. But wouldn't CPU0 report bogus
txerr/rxerr values read from a block held in reset? The commit message
says this guard is meant to prevent that case:

  "While the system sleeps, the controller is in reset: don't read its
  error counters then."

[ ... ]

> +static int sun4ican_suspend(struct device *device)
> +{
> +	struct net_device *dev = dev_get_drvdata(device);
> +	struct sun4ican_priv *priv = netdev_priv(dev);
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
The IRQ line is masked before sun4i_can_stop() puts the controller in
reset mode and clears INTEN. Between disable_irq() and sun4i_can_stop(),
the controller is still in normal mode with interrupts enabled. Nothing
reads SUN4I_REG_INT_ADDR or SUN4I_REG_STA_ADDR afterwards.

sun4ican_close() uses the opposite order: it stops the controller while
the ISR is still live.

A frame started by sun4ican_start_xmit() could finish on the wire in that
window. TBUF_VLD would then be latched, but sun4i_can_interrupt() never
runs this:

		if (isrc & SUN4I_INT_TBUF_VLD) {
			/* transmission complete interrupt */
			stats->tx_bytes += can_get_echo_skb(dev, 0, NULL);
			stats->tx_packets++;
			netif_wake_queue(dev);
		}

In that case, wouldn't can_flush_echo_skb() count a frame that was
actually sent as tx_dropped and tx_aborted_errors? It would also free the
echo, so local IFF_ECHO listeners never see the frame. The commit message
only mentions "a frame still waiting in the TX buffer".

The controller could also go bus-off in the same window. can_bus_off() is
then never called, and the carrier stays on.

Would resume then take the netif_carrier_ok() branch and fully restart
the controller, even with restart_ms=0? That seems to contradict "A
controller that was bus-off stays bus-off".

This last point is speculative. On A10/A20, has_reset is false, so
reset_control_assert() does nothing. Could latched INT bits survive the
sleep if reset mode does not clear the INT register?

If so, after enable_irq() a stale TBUF_VLD would bump tx_packets for an
echo that was already flushed. Stale error bits would also produce error
frames.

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
> +		reset_control_assert(priv->reset);
> +		return err;
> +	}

[Severity: Medium]
Both early returns skip the enable_irq() and netif_device_attach() calls
at the end of sun4ican_resume(). The device stays the way
sun4ican_suspend() left it:

- IRQ disable depth of 1
- __LINK_STATE_PRESENT cleared
- clock disabled and unprepared
- reset asserted
- can.state set to CAN_STATE_SLEEPING

netif_running() is still true at this point.

The v2 changelog says the clock is kept on "so a later close stays
balanced". Only the sun4i_can_start() failure branch does that.

What happens on a later close? sun4ican_close() runs on ip link set down,
or from unregister_netdev() when the driver is removed. It always does
this:

	sun4i_can_stop(dev);
	clk_disable_unprepare(priv->clk);
	reset_control_assert(priv->reset);

That would do MMIO on a gated block held in reset. It would then trigger
the clk core "already disabled" and "already unprepared" warnings.

Nothing sets __LINK_STATE_PRESENT again, so:

- __dev_open() returns -ENODEV, and the interface can't be brought up
  again
- linkwatch keeps deferring events for the device
- sun4ican_get_berr_counter() returns -ENODEV for good

On the next system suspend, netif_running() is still true. Would
sun4ican_suspend() call disable_irq() a second time (depth 2), touch the
gated block in sun4i_can_stop(), and underflow the clock counts again?

If the resume after that succeeds, enable_irq() runs only once. The IRQ
line would stay masked even though resume reports success.

> +
> +	if (netif_carrier_ok(dev)) {
> +		err = sun4i_can_start(dev);
> +		if (err) {
> +			netdev_err(dev, "could not start CAN peripheral\n");
> +			sun4i_can_stop(dev);
> +		}

[Severity: Medium]
When sun4i_can_start() fails here, sun4i_can_stop() leaves the controller
in reset mode with INTEN cleared and can.state set to CAN_STATE_STOPPED.
This branch only runs when the carrier is on, and the carrier stays on.

Execution then falls through to netif_device_attach(), which wakes the TX
queues. Is it intended that the interface comes back in this state?

The stack will keep calling sun4ican_start_xmit(), and
can_dev_dropped_skb() does not check the controller state. On
A10/A20/R40 in reset mode, the TX buffer offsets overlap the acceptance
filter registers:

#define SUN4I_REG_BUF0_ADDR	0x0040	/* CAN Tx/Rx Buffer 0 */
#define SUN4I_REG_BUF1_ADDR	0x0044	/* CAN Tx/Rx Buffer 1 */
[ ... ]
#define SUN4I_REG_ACPC_ADDR	0x0040	/* CAN Acceptance Code 0 */
#define SUN4I_REG_ACPM_ADDR	0x0044	/* CAN Acceptance Mask 0 */

Would the first frame overwrite the acceptance code and mask registers?

TRANS_REQ is ignored in reset mode. sun4ican_start_xmit() has already
called netif_stop_queue(), and no TBUF_VLD interrupt will arrive to wake
the queue. Wouldn't the queue then stall with echo_skb[0] still pending?

The CAN core doesn't seem able to recover from this either.
can_restart_now() refuses because the state is not bus-off:

	if (priv->state != CAN_STATE_BUS_OFF)
		return -EBUSY;

No automatic restart is scheduled either, because can_bus_off() is not
called on this path. The interface stays up with the carrier on, but
passes no traffic until a manual down/up.

By comparison, sun4ican_open() fully unwinds on the same
sun4i_can_start() failure.

> +	} else {
> +		/* Bus-off before the suspend: wait for a restart again */
> +		priv->can.state = CAN_STATE_BUS_OFF;
> +		can_bus_off(dev);
> +	}
> +
> +	enable_irq(dev->irq);
> +	netif_device_attach(dev);
> +
> +	return err;
> +}

[Severity: Medium]
In the bus-off branch, can_bus_off() runs before enable_irq() and
netif_device_attach(). Is that ordering safe?

With restart-ms set, can_bus_off() queues priv->can.restart_work on
system_wq, which is not freezable. The restart can then run on another
CPU before sun4ican_resume() reaches the attach.

The TX queue was stopped by netif_tx_disable() in sun4ican_suspend(),
so sun4ican_set_mode() will wake it. sch_direct_xmit() and
__dev_queue_xmit() only check the queue stop state, not
__LINK_STATE_PRESENT. A frame can therefore go out while the device is
still detached:

CPU0                          CPU1
sun4ican_resume()
  can_bus_off()
                              can_restart_work()
                                can_restart()
                                  netif_carrier_on()
                                  sun4ican_set_mode()
                                    netif_wake_queue()
                              sun4ican_start_xmit()
                                netif_stop_queue()
                                can_put_echo_skb()
                                SUN4I_CMD_TRANS_REQ
  enable_irq()
  netif_device_attach()
    netif_tx_wake_all_queues()
                              sun4ican_start_xmit()

netif_device_attach() wakes the queue that sun4ican_start_xmit() just
stopped. The second call would then rewrite the single hardware TX
buffer while the first frame may still be pending. can_put_echo_skb()
would fail with "echo_skb 0 is occupied" and drop the echo. Could the
second TRANS_REQ also put a mix of the two frames on the wire?

If can_restart() fails instead, it turns the carrier back off. But
netif_device_attach() still wakes the TX queues afterwards.

The second case does not need restart-ms at all. If the bus-off
happened shortly before the suspend, the carrier-off linkwatch event is
not urgent, because linkwatch_urgent_event() requires
netif_carrier_ok(). __linkwatch_run_queue() also keeps the event queued
while the device is detached.

So dev_deactivate() may not have swapped in noop_qdisc yet when
netif_device_attach() wakes all TX queues. sun4ican_start_xmit() can
then run against a controller still in reset mode with INTEN cleared.
That is the same reset-mode xmit problem as in the sun4i_can_start()
failure branch above.

Would it be better to attach first and keep the TX queue stopped in the
bus-off branch, and call can_bus_off() last? Then only the restart path
through sun4ican_set_mode() would wake the queue.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220084426.3333841-1-angelo.compagnucci%40gmail.com
