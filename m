Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070869;
	b=mmuXFKjgGHD7WGBwegStdv3Bs2IMdDev30rRBAcAehoQElPqFCQ6I0GGYT6cuBvAlBZb
	 IerjYLwsyJGDyJq6MqNkamiqd3R35xQAZdfr924qeTyB2YRHElp6tREHT8gBe80RfXBKx
	 IJnIZoqxoF2T8Hm0S1yvyu4nQzMvwchnlefqkVGek4Iw+jA3VyJlTFbbsv96tLPUM8tJF
	 c40llCiBpMupiXnDLt2Fku8gC+MOe6HPZNl7Y8FK7qF7bnxSdoZS/HpWam1tii29UOrEq
	 2pS99kz7wmFEfUhuS4kjIwn3vJckyJXiNCozRG9KYG79InpIxfbqNbgz1IzELosdHGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070869;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=48heefLwa6Sjhmxf89ICBOU3DnvnSeuYFq8w0yKlupE=;
	b=g4ucmvWDeqbCBr5TvrJ3Es/XHJzWaLPFM/PWJMIi52Mh/FGN0mBJSMCPBvg0cNLnfy2s
	 1Q8vthgL1Ped26vR0yQemroqOmKO45p6/vH24d3Gl7CmqwUoFtehib9fjaOPKYWSBcwRH
	 Y7JN5h8THbPAkCEqgAqYWBccccSpgxESja7J/9Huc7+X/etSE0+IaOq87GKzLzolprTrM
	 Rgdt2h/FsinCfh6FpmGnHpPesJijj0mfvOVg4i+wGXd6tZPZAIK/UyT2+TrdWo1TtiAgV
	 ZRVv74jPYnuZ0s2qbAtG0Ffjw05DSFPUJz6RDxGV/qvrr+N0Wu6cknQu2T58X6Pa9+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdAbObzx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880DA606A31A;
	Thu, 24 Dec 2026 00:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdAbObzx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76BD11F000DA;
	Thu, 24 Dec 2026 00:07:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798070869;
	bh=48heefLwa6Sjhmxf89ICBOU3DnvnSeuYFq8w0yKlupE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZdAbObzxq9eIqn6LR6slcQUziibaXC3bIcj8Kz3WpzeJWbx9IHRP/VGsKtGISfzln
	 rXPhT6wMcyRW8noe1UEvfVPGsHacT+bXKjsDW9NdrYJKwEcYklJjvfk4oYWBs1op/J
	 eVR11MvRCwQZSUWArtZvwzPm1Sk4Sj34XvEl+QHUWIdqrKBzxm/KtwUHWWV8GqOJm3
	 D7Sas49u7UMdUZnRjkWTjpn525Z/i79YuW1Ch2YSHL7ZXdFFmioTvu0tFetzBPwsIq
	 KGMDKTb532oFaUkB5EkZFPBIhwj25vp7bhamUjzHMkwKrfgC+Vjh/u5RNkN9+m1X62
	 btnQg9F9xenrw==
Subject:
 Re: [PATCH can-next v4 2/2] can: sun4i_can: add system suspend and resume
From: netdev-bot+sashiko@kernel.org
To: angelo.compagnucci@gmail.com
Cc: mkl@pengutronix.de, mailhol@kernel.org, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 00:07:48 +0000
Message-ID: <179807086803.3130.7861720596636807398@kernel.org>
In-Reply-To: <20261222105708.1119102-3-angelo.compagnucci@gmail.com>
References: <20261222105708.1119102-3-angelo.compagnucci@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 5 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] sun4ican_suspend() calls disable_irq() first, then issues
  SUN4I_CMD_ABORT_REQ and polls until !SUN4I_STA_TRANS_BUSY.
- [Medium] sun4ican_resume() returns early at line 964 if
  reset_control_deassert() fails and at line 971 if clk_prepare_enable()…
- [Medium] sun4ican_suspend() masks the IRQ line (disable_irq(), line
  924) and then issues SUN4I_CMD_ABORT_REQ and polls while…
- [Medium] sun4ican_suspend() and sun4ican_resume() check netif_running()
  and then change the clock enable count, the reset line, the IRQ…
- [Medium] can: sun4i_can: TX abort poll in sun4ican_suspend() skips
  SUN4I_STA_TBUF_RDY
- [Low] The commit message says a bus-off controller "starts again too,
  and gets its carrier back, as the other CAN drivers do on resume".
- [Low] In sun4ican_suspend() the comment above
  clk_disable_unprepare()/reset_control_assert() says "As in close.
- [Low] can: sun4i_can: missing netif_carrier_off() on resume start
  failure

--

can: sun4i_can: add system suspend and resume

This commit adds system sleep callbacks to the sun4i_can driver. On
suspend it masks the IRQ, detaches the device, aborts a pending TX
request, enters reset mode, flushes the echo skb and gates the clock and
reset. On resume it releases the reset, enables the clock, restarts the
controller (also after bus-off), turns the carrier on and reattaches the
device.

> diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
> index 7765f4ef6ac89..f846293fa7131 100644
> --- a/drivers/net/can/sun4i_can.c
> +++ b/drivers/net/can/sun4i_can.c

[ ... ]

> @@ -911,10 +912,95 @@ static int sun4ican_probe(struct platform_device *pdev)
>  	return err;
>  }
>  
> +static int sun4ican_suspend(struct device *device)
> +{
> +	struct net_device *dev = dev_get_drvdata(device);
> +	struct sun4ican_priv *priv = netdev_priv(dev);
> +	u32 sta;
> +
> +	if (!netif_running(dev))
> +		return 0;
> +
> +	disable_irq(dev->irq);

[Severity: Medium]
Can this netif_running() check race with sun4ican_close()?

sun4ican_suspend() and sun4ican_resume() check netif_running() and then
change the clock enable count, the reset line, the IRQ disable depth and
the present/queue state without holding RTNL. sun4ican_open() and
sun4ican_close() change the same state under RTNL.

During system suspend only userspace and freezable threads and workqueues
are frozen. netns_wq is created with create_singlethread_workqueue("netns")
and is not freezable. That means cleanup_net() can call dev_close() on a
CAN device that is being moved back to init_net while these callbacks run,
or between suspend and resume.

If sun4ican_close() runs after sun4ican_suspend():

sun4ican_close()
    netif_stop_queue(dev);
    sun4i_can_stop(dev);               <- MMIO with clock gated / in reset
    clk_disable_unprepare(priv->clk);  <- second disable, clk core WARNs
    reset_control_assert(priv->reset);

The device is then left detached, and a later dev_open() fails with
-ENODEV in __dev_open().

The changelog says rtnl_lock() was left out on purpose, to match flexcan,
rcar_can and bxcan. Some other network drivers, for example
fec_suspend(), take rtnl_lock() around this check. Would that make sense
here?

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
Does this poll wait for the abort to take effect?

SUN4I_STA_TRANS_BUSY only says that the controller is sending on the
bus right now. A request that sun4ican_start_xmit() has queued, but
that is still waiting because another node is sending, or the bus is
in intermission or arbitration, has both SUN4I_STA_TBUF_RDY and
SUN4I_STA_TRANS_BUSY clear.

In that case the first readl() after SUN4I_CMD_ABORT_REQ already
meets the exit condition. sun4i_can_stop() then enters reset mode
before the abort has released the TX buffer.

On A10 and A20, priv->reset is NULL, so the request stays latched.
can_flush_echo_skb() has just counted the frame as dropped, but it
could still be sent on resume. That is the case the abort was added
for.

Waiting for SUN4I_STA_TBUF_RDY (or bus-off) seems closer to what the
comment describes. Would that work on this controller?

There is a second case. If sun4i_can_start() failed in an earlier
sun4ican_resume(), sun4i_can_stop() left the controller in reset mode
while netif_running() is still true. The status register is
documented as:

    /* status register (r)
     * offset:0x0008 default:0x0000_003c
     */

0x3c has SUN4I_STA_TRANS_BUSY (BIT(5)) set and SUN4I_STA_BUS_OFF
clear, as on the SJA1000 in reset mode. The next sun4ican_suspend()
would then always wait the full 20 ms and print "could not abort the
TX request" for a controller that has nothing to abort.

0x3c also has SUN4I_STA_TBUF_RDY set, so a poll on that bit would
return at once in this state. Alternatively, should the abort and
poll be skipped when priv->can.state is CAN_STATE_STOPPED?

[Severity: Medium]
Can the abort and poll here latch interrupt flags that are never
acknowledged?

At this point disable_irq() has masked the IRQ line, but
SUN4I_REG_INTEN_ADDR is still armed (0xFF or 0x7F). It is only cleared
later, by sun4i_can_stop().

When the TX buffer is released, either by the abort or by a frame that
finishes during the poll, SUN4I_INT_TBUF_VLD (and possibly error flags)
could latch in SUN4I_REG_INT_ADDR.

The only write-1-to-clear of SUN4I_REG_INT_ADDR in the driver is in
sun4i_can_interrupt(). On R40/D1 the reset pulse resets the block. On
A10/A20 priv->reset is NULL, and neither sun4i_can_stop() nor
sun4i_can_start() clears INT.

On resume, sun4i_can_start() re-arms INTEN, and the queue is woken before
the IRQ is enabled:

sun4ican_resume()
    __netif_tx_lock_bh(txq);
    netif_device_attach(dev);       <- wakes the queue
    ...
    __netif_tx_unlock_bh(txq);      <- NET_TX softirq may run xmit,
                                       filling echo_skb[0]
    enable_irq(dev->irq);           <- stale TBUF_VLD serviced

sun4i_can_interrupt() then does:

    if (isrc & SUN4I_INT_TBUF_VLD) {
        /* transmission complete interrupt */
        stats->tx_bytes += can_get_echo_skb(dev, 0, NULL);
        stats->tx_packets++;
        netif_wake_queue(dev);
    }

Wouldn't this complete the new frame's echo before the frame is sent,
and wake the queue while the hardware TX buffer is still busy? The next
xmit would overwrite the buffer, and later TX-done interrupts would be
charged to the wrong echo.

This depends on the controller keeping SUN4I_REG_INT_ADDR across reset
mode and clock gating. I couldn't confirm that from public documentation,
but the v3 changelog does mention stale TX done and error interrupts on
resume.

Would clearing INTEN before the abort, or clearing SUN4I_REG_INT_ADDR in
sun4i_can_start(), avoid this?

> +	sun4i_can_stop(dev);
> +	can_flush_echo_skb(dev);

[Severity: Medium]
Does this count a frame that was actually sent as dropped?

The comment above says the poll waits for "the end of the frame on the
bus", so a frame already on the wire is expected to finish. After the
poll, can_flush_echo_skb() runs unconditionally:

can_flush_echo_skb()
    kfree_skb(priv->echo_skb[i]);
    priv->echo_skb[i] = NULL;
    stats->tx_dropped++;
    stats->tx_aborted_errors++;

The IRQ is disabled, so the TBUF_VLD path in sun4i_can_interrupt() cannot
call can_get_echo_skb() for this frame. A frame that was ACKed on the bus
is therefore freed and counted in tx_dropped and tx_aborted_errors.
tx_packets and tx_bytes miss it, and its local echo never reaches
CAN_RAW_RECV_OWN_MSGS, ISO-TP or J1939 users.

The commit message says only "the frame still waiting in the TX buffer"
is dropped. Should the code check whether the transmission completed,
for example through SUN4I_STA_TRANS_OVER or a latched SUN4I_INT_TBUF_VLD,
and deliver the echo in that case?

> +
> +	/* As in close. The reset also clears the error counters. */
> +	clk_disable_unprepare(priv->clk);
> +	reset_control_assert(priv->reset);

[Severity: Low]
Is this comment accurate on A10 and A20?

Both "allwinner,sun4i-a10-can" and "allwinner,sun7i-a20-can" use
sun4ican_quirks_a10, which has .has_reset = false. priv->reset stays
NULL, and reset_control_assert(NULL) just returns 0.

sun4ican_get_berr_counter() also enables the clock itself before it
reads SUN4I_REG_ERRC_ADDR, so gating the clock doesn't hide the counters
either.

On those SoCs the counters are only cleared when sun4i_can_start()
writes 0 to SUN4I_REG_ERRC_ADDR on resume. The same goes for the commit
message ("The reset also clears the error counters") and the v4
changelog ("The error counters read 0 in the meantime").

> +
> +	priv->can.state = CAN_STATE_SLEEPING;
> +
> +	return 0;
> +}
> +
> +static int sun4ican_resume(struct device *device)
> +{

[ ... ]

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
What state is the device left in when either of these early returns is
taken?

Both returns skip netif_device_attach() and enable_irq(). They leave the
clock gated and the reset asserted, while netif_running() is still true.

If the interface is then brought down, sun4ican_close() calls
sun4i_can_stop() on a gated block. It then calls clk_disable_unprepare()
on a clock that is already disabled, which triggers the clk core "already
disabled" WARN and underflows the prepare count.

If the interface is brought up again, __dev_open() returns -ENODEV
because the device isn't present:

    if (!netif_device_present(dev))
        return -ENODEV;

Both PM callbacks return early on !netif_running(), so nothing calls
netif_device_attach() again until the driver is rebound.

If the interface stays up through another suspend/resume cycle,
sun4ican_suspend() calls disable_irq() again (depth 2) and
clk_disable_unprepare() again. A successful resume then calls
enable_irq() only once, so the IRQ stays masked.

The changelog says these calls don't fail on sunxi. Could these error
paths still leave the device in a state that sun4ican_close() and a
later suspend can handle, as the sun4i_can_start() failure path does?

> +
> +	/* Start the controller again, also if it was bus-off */
> +	err = sun4i_can_start(dev);
> +	if (err) {
> +		netdev_err(dev, "could not start CAN peripheral\n");
> +		sun4i_can_stop(dev);
> +	} else {
> +		netif_carrier_on(dev);
> +	}

[Severity: Low]
If sun4i_can_start() fails here, sun4i_can_stop() leaves the
controller in reset mode, priv->can.state is CAN_STATE_STOPPED, and
the TX queue is stopped below. Nothing turns the carrier off, though.

sun4ican_suspend() doesn't touch the carrier either. For an interface
that was not bus-off before the suspend, netif_carrier_ok() stays
true. Userspace then sees LOWER_UP and IFF_RUNNING for a controller
that is off the bus. This lasts until the interface is brought down
and up and open_candev() sets the carrier again.

The CAN core handles the same failure in can_restart() like this:

    netif_carrier_on(dev);
    err = priv->do_set_mode(dev, CAN_MODE_START);
    if (err) {
        netdev_err(dev, "Restart failed, error %pe\n", ERR_PTR(err));
        netif_carrier_off(dev);

        return err;
    }

Should this error branch call netif_carrier_off() too? The link state
would then match what the commit message says happens when the
controller doesn't start.

[Severity: Low]
The commit message says:

    A controller that was bus-off starts again too, and gets its carrier
    back, as the other CAN drivers do on resume.

The v4 changelog names flexcan, rcar_can and bxcan as the precedent. Is
that accurate for the carrier part? None of those drivers calls
netif_carrier_on() on resume. For example, rcar_can_resume() does:

    rcar_can_start(ndev);

    netif_device_attach(ndev);
    netif_start_queue(ndev);

In drivers/net/can/ the only other callers of netif_carrier_on() are
grcan, vxcan, kvaser_usb_leaf and the CAN core in can_restart() and
open_candev().

This also restarts a bus-off controller outside can_restart(), which
does:

    skb = alloc_can_err_skb(dev, &cf);
    if (skb) {
        cf->can_id |= CAN_ERR_RESTARTED;
        netif_rx(skb);
    }

    /* Now restart the device */
    netif_carrier_on(dev);
    err = priv->do_set_mode(dev, CAN_MODE_START);
    ...
        priv->can_stats.restarts++;

So with restart-ms set to 0, where the user is expected to restart the
controller by hand, a suspend/resume cycle restarts it with no
CAN_ERR_RESTARTED frame and no increment of can_stats.restarts.

Could the commit message be corrected, and also mention that the core
restart notification is skipped?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222105708.1119102-1-angelo.compagnucci%40gmail.com
