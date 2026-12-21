Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897304;
	b=LHV/AprM4iVeKOIbLvqtISapjS7bwQOlR3QJIUrJfUi95qI0y6mbq4HHPQN9Hh/SJxh4
	 YybHglXlJXUsj/xbgaHyUyT0G1q6AXdPbNdTDM6XSiCOHzjO9fIwGnUjKzJOr4KAhw4+v
	 9TlFIxG3CJ5CXzhcXtPC4zDpBhgDeAcZ2jWlkgjnJ4xM41hSpBX1kOkHliUqrAv7YUrHA
	 Ig242zrSMtQ5HUlZH2IhYoSWKFo3ocjED2NLSsrVNCBovCDtKkGJznN3n7A8sc9Ph4Y96
	 J4Yf5BfRNjqT9pWqdVBu8r22G4pmhGbhPrqD8cKsZEZ2G/hXOxnEgrwU5HdwmV6c++A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897304;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lT3yb+lYPXhjJ+QM8N1Kuy4uE7O/I1QhEzxiDFvevl8=;
	b=YC4bBHkw+KsOF4ekc+OPJ22XG0yIk3Dt7SJnsyu3Zje71LnOoq1iphzMhCq8wmlQ1Fkj
	 BHrb0G6B9CBftd9emzBauORqDZc9Bc25wBLuDxm2lQS3ujrHPRoN+y83EQXbHMVH2mfkd
	 ZGkta/2AyzPL8fMhVSjR8orIvjVLQDSb+VuFJuziyg7w13JfNm1/b3pEbV2MgGCfbRVWB
	 clzQRUhNPyIKp5h2B2+Q+lD3dqsa6/hcWJQ3FglGxIlp9p2LetEun5xKunzryQmMo610/
	 DqBfJ9L4ThGJK0TeN9c0E3tFo6ZjD+H2bSzoRJv/CDYG8R+modb/a4wU238Z8xnKxdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mU2wtpCw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93374606A31A;
	Mon, 21 Dec 2026 23:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mU2wtpCw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E99541F000D9;
	Mon, 21 Dec 2026 23:55:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897304;
	bh=lT3yb+lYPXhjJ+QM8N1Kuy4uE7O/I1QhEzxiDFvevl8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mU2wtpCwQ/BPSLV02haW8+OeIcDaU/UA4boXlCACKNBRYvNs1xjZk5vYvKt3KquMk
	 +G8hJHmZld6U0Q6ROAJR81nU/FCM34b0+3uk/MV7/OLnqiWNvj72z+x+4dZLXeG5P0
	 HzqkemeQ9kstqRa+BOhw4y5vV7d4k3R6oidjvEyPSW2KG/pTJLblf0ZYNewKHGd8ms
	 P1Dq7Ml+r7iVsNjGjlxUh0nB7GdlJleu4gABTlAyCiLyfhBu+1lKbP/LzXzlqUD7he
	 eRlYQACirKJ2ttkREDRA9Yx+uIvWsk1Hy3kIVDzM1JsllXN9m3gOexqhZLrn6D/2Vs
	 rTx6o5zUAU/mQ==
Subject:
 Re: [PATCH can-next v3 2/2] can: sun4i_can: add system suspend and resume
From: netdev-bot+sashiko@kernel.org
To: angelo.compagnucci@gmail.com
Cc: mkl@pengutronix.de, mailhol@kernel.org, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 kuba@kernel.org
Date: Mon, 21 Dec 2026 23:55:03 +0000
Message-ID: <179789730353.3130.778619352459973528@kernel.org>
In-Reply-To: <20261220105501.3650171-3-angelo.compagnucci@gmail.com>
References: <20261220105501.3650171-3-angelo.compagnucci@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] On A10/A20 the reset-line pulse in sun4ican_suspend() does
  nothing, so the stale TX request and interrupt flags that this patch…
- [Medium] sun4ican_suspend() (drivers/net/can/sun4i_can.c:927) ignores
  the return value of sun4i_can_stop() and always returns 0.
- [Medium] can: sun4i_can: enabling IRQ before attach in
  sun4ican_resume() races TX
- [Low] On R40/D1, sun4ican_suspend()
  (drivers/net/can/sun4i_can.c:932-933) asserts and releases the CAN…
- [Low] On R40/D1 a controller that was bus-off before suspend comes back
  reporting txerr=0/rxerr=0 while still in CAN_STATE_BUS_OFF.

--

can: sun4i_can: add system suspend and resume

This adds system suspend and resume callbacks to the sun4i_can driver. On
suspend the IRQ is disabled, the device is detached, the controller is put
in reset mode, its reset line is pulsed and the pending echo skb is
flushed. On resume the controller is restarted unless it was bus-off
before the suspend.

> diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
> index 7765f4ef6ac89..2879927aac210 100644
> --- a/drivers/net/can/sun4i_can.c
> +++ b/drivers/net/can/sun4i_can.c
> @@ -911,10 +911,77 @@ static int sun4ican_probe(struct platform_device *pdev)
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
> +	disable_irq(dev->irq);
> +	cancel_delayed_work_sync(&priv->can.restart_work);
> +	netif_device_detach(dev);
> +	netif_tx_disable(dev);
> +
> +	sun4i_can_stop(dev);

[Severity: Medium]
Should the return value of sun4i_can_stop() be checked here?

If set_reset_mode() can't confirm SUN4I_MSEL_RESET_MODE on read-back, it
returns -ETIMEDOUT. sun4i_can_stop() then returns before it masks the
interrupts:

drivers/net/can/sun4i_can.c:sun4i_can_stop() {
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

On A10/A20 the reset pulse below does nothing, so nothing else takes the
controller off the bus. Would the controller stay in normal mode with its
interrupt sources enabled, and keep acknowledging frames during the sleep?

In that case can.state is still set to CAN_STATE_SLEEPING and
sun4ican_suspend() returns 0.

> +
> +	/* Reset mode keeps a TX request and the error counters: reset the
> +	 * controller, so it starts clean on resume. The frame is lost.
> +	 */
> +	reset_control_assert(priv->reset);
> +	reset_control_deassert(priv->reset);

[Severity: High]
Does this pulse do anything on A10/A20?

The allwinner,sun4i-a10-can and allwinner,sun7i-a20-can compatibles use
sun4ican_quirks_a10, which has .has_reset = false. So sun4ican_probe()
leaves priv->reset NULL. With a NULL rstc, reset_control_assert() and
reset_control_deassert() return 0 without touching the hardware:

drivers/reset/core.c:reset_control_assert() {
	...
	if (!rstc)
		return 0;
	...
}

On those SoCs nothing else clears the stale state either.
sun4i_can_stop() only enters reset mode and writes 0 to INTEN. It does
not send SUN4I_CMD_ABORT_REQ and does not clear the SUN4I_REG_INT_ADDR
flags. Flags can also latch between disable_irq() and sun4i_can_stop(),
because INTEN is still enabled in that window.

On resume, sun4i_can_start() enables INTEN and enters normal mode. It
does not clear INT or abort the TX request, and then enable_irq() runs.

The commit message says reset mode keeps a pending TX request. If so,
can_flush_echo_skb() might count a frame as tx_dropped that is still
sent after resume. Its TBUF_VLD would then reach sun4i_can_interrupt()
with an empty echo slot:

	if (isrc & SUN4I_INT_TBUF_VLD) {
		/* transmission complete interrupt */
		stats->tx_bytes += can_get_echo_skb(dev, 0, NULL);
		stats->tx_packets++;
		netif_wake_queue(dev);
	}

and tx_packets would still be incremented.

The stale TBUF_VLD could also arrive after netif_device_attach(), once
sun4ican_start_xmit() has put a new frame in the single TX buffer. Could
it complete the new frame's echo too early and call netif_wake_queue()
while the hardware TX buffer is still busy?

Stale ERR_WRN/ERR_PASSIVE flags could also change the CAN state through
sun4i_can_err(), even though the error counters were just cleared.

The comment says the reset lets the controller "start clean on resume",
but that seems to hold only on R40/D1. Could the pending TX request be
aborted and the INT flags cleared in software instead, so that this
works on all variants?

[Severity: Low]
On R40/D1, is a back-to-back assert and deassert long enough to reset
the CAN IP?

The sunxi-ng CCU provider's own pulse holds the line for 10us:

drivers/clk/sunxi-ng/ccu_reset.c:ccu_reset_reset() {
	...
	ccu_reset_assert(rcdev, id);
	udelay(10);
	ccu_reset_deassert(rcdev, id);
	...
}

The control is exclusive (devm_reset_control_get_exclusive()). Could
reset_control_reset(priv->reset) be used here to get the provider's
timed pulse? An explicit delay between the two calls would also work.

> +	can_flush_echo_skb(dev);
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
> +	bool bus_off = !netif_carrier_ok(dev);
> +	int err = 0;
> +
> +	if (!netif_running(dev))
> +		return 0;
> +
> +	if (bus_off) {
> +		/* Bus-off before the suspend: wait for a restart again */
> +		priv->can.state = CAN_STATE_BUS_OFF;

[Severity: Low]
On R40/D1, the reset pulse in sun4ican_suspend() sets
SUN4I_REG_ERRC_ADDR back to its reset value, and this branch only
restores the software state.

sun4ican_get_berr_counter() reads ERRC straight from the hardware:

	errors = readl(priv->base + SUN4I_REG_ERRC_ADDR);

Would userspace (for example "ip -details link") then show txerr=0 and
rxerr=0 next to a BUS_OFF state until the next restart?

[ ... ]

> @@ -911,10 +911,77 @@ static int sun4ican_probe(struct platform_device *pdev)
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
> +	disable_irq(dev->irq);
> +	cancel_delayed_work_sync(&priv->can.restart_work);
> +	netif_device_detach(dev);
> +	netif_tx_disable(dev);
> +
> +	sun4i_can_stop(dev);
> +
> +	/* Reset mode keeps a TX request and the error counters: reset the
> +	 * controller, so it starts clean on resume. The frame is lost.
> +	 */
> +	reset_control_assert(priv->reset);
> +	reset_control_deassert(priv->reset);
> +	can_flush_echo_skb(dev);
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
> +	bool bus_off = !netif_carrier_ok(dev);
> +	int err = 0;
> +
> +	if (!netif_running(dev))
> +		return 0;
> +
> +	if (bus_off) {
> +		/* Bus-off before the suspend: wait for a restart again */
> +		priv->can.state = CAN_STATE_BUS_OFF;
> +	} else {
> +		err = sun4i_can_start(dev);
> +		if (err) {
> +			netdev_err(dev, "could not start CAN peripheral\n");
> +			sun4i_can_stop(dev);
> +		}
> +	}
> +
> +	enable_irq(dev->irq);
> +
> +	/* Without a running controller, keep the queue stopped */
> +	netif_tx_lock_bh(dev);
> +	netif_device_attach(dev);
> +	if (bus_off || err)
> +		netif_stop_queue(dev);
> +	netif_tx_unlock_bh(dev);
> +
> +	if (bus_off)
> +		can_bus_off(dev);
> +
> +	return err;
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(sun4ican_pm_ops, sun4ican_suspend,
> +				sun4ican_resume);
> +
>  static struct platform_driver sun4i_can_driver = {
>  	.driver = {
>  		.name = DRV_NAME,
>  		.of_match_table = sun4ican_of_match,
> +		.pm = pm_sleep_ptr(&sun4ican_pm_ops),
>  	},
>  	.probe = sun4ican_probe,
>  	.remove = sun4ican_remove,

[Severity: Medium]
Is there a window here where the TX queue can be woken twice?

enable_irq() unmasks the line while __LINK_STATE_PRESENT is still clear
and the queue is still stopped from netif_tx_disable(). Until
netif_tx_lock_bh() is taken a few lines below, sun4i_can_interrupt()
can run. On A10/A20, where the reset pulse in sun4ican_suspend() does
nothing, a TBUF_VLD flag latched before the suspend would reach:

	if (isrc & SUN4I_INT_TBUF_VLD) {
		/* transmission complete interrupt */
		stats->tx_bytes += can_get_echo_skb(dev, 0, NULL);
		stats->tx_packets++;
		netif_wake_queue(dev);
	}

netif_wake_queue() schedules the qdisc. Neither the qdisc dequeue path
nor dev_hard_start_xmit() checks netif_device_present(). So
sun4ican_start_xmit() can run for a queued frame. It stops the queue,
fills the single TX buffer, stores echo_skb[0] and issues
SUN4I_CMD_TRANS_REQ.

netif_device_attach() then sees that the PRESENT bit was clear. It
calls netif_tx_wake_all_queues() unconditionally, while that frame is
still in flight. Could a second sun4ican_start_xmit() then overwrite
the TX buffer registers in the middle of the transmission? It would
also hit the "echo_skb 0 is occupied" path in can_put_echo_skb(),
which drops the frame.

The same window exists if an error interrupt takes the controller
bus-off right after enable_irq(). bus_off was sampled from
netif_carrier_ok() at the top of sun4ican_resume(), so it is still
false here. netif_device_attach() would then leave the queue awake on
a bus-off controller, and the netif_stop_queue() below is skipped.

Would it be safer to call enable_irq() only after
netif_tx_unlock_bh()? The queue state would then be settled before
the ISR can touch it. Alternatively, could bus_off be sampled again
under the tx lock?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220105501.3650171-1-angelo.compagnucci%40gmail.com
