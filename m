Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597577;
	b=KToN9pkBTEDjHdM95u76x44kC6IXdzugRHQYkj2zAZGU1tzzculHb4L3INGCjTdaLerN
	 cpzbS9NtRTcZzPs6NQHbCcCem53Z476I3yhfdKxB9ofxfYhM4pt9veag3WS4DIhdYA4TV
	 moqfw8+1jorbhuTWkn284gvoBWkl2iMZpAjPqcD7VLN5kR8jFWuD76l2RYZsfEDDYoWZs
	 5gfXPlz0QpqRTs4ZzsObJtTn4EJiuWd/NUg1ofMR56cSyj10//IibyDC91Wq9mQiJLkK/
	 bLaQFs2D5T7DvSsGlKDWBw7jek9czyAIxnsLtVZSvMNrKYpeH3M+8/veVoqd4GyexmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597577;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ESoXPKZxdXFaO3XpMjC4h8cYAsJK3mB7mzUenQOH7bI=;
	b=yFoOsVED6IzVgq5/r6o6Ba2GtVui308Xrm7y/A83YRolDY7k9VnUTpTUNXyD9r7llByD
	 wr/sNZF0GkTgTZBL0jaX4vvDp/DtpD/DQIehNvopMDtcJbLOTRV2s1t2KJ1koTur+73TW
	 F68RHTZ0/PCgh2sF7MXCEByjGZqBmpUGC03X5UeAgnP1NPmZBNZNbBEShfcaO+1tlUyqm
	 R6IzuOf7JQ99hb0MCkIZPa9i/HuN8kuC0wv8U4EzrovDE/bxszBJhzdipQ/ty382H+9Xn
	 YvmUrZ887R+xwA4MqafuqcbMeY7iUAGGDZ3rSIPbQEYoOAnjc7rJ/OvjIW4ioCXsInw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvpqLjD3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816DD606A31F;
	Wed, 30 Dec 2026 02:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvpqLjD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36701F000DA;
	Wed, 30 Dec 2026 02:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798597577;
	bh=ESoXPKZxdXFaO3XpMjC4h8cYAsJK3mB7mzUenQOH7bI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gvpqLjD3xUl00BYGSDvwmKPvV4OGqo7uunFZgMM0nYnzbh96p5ZGbkh8jdW5kSLXb
	 HDbrig0g1zjPcfpLmvaYbvF7I7XZeUtVu3nbs+US5haMmRPIv4uaKZJk73zOJZE3cw
	 489Wi/CVLMxL1kj/hljkvoRZ2utb2ZH6kfkYCjktQOFAkXJOfRez9qeZNLL4LSAT+O
	 Ewiskd1x31dLzG2oozYg1xtD5IuipzNDg1SJVYdIeRq3NQi7n+9wpS3vExJI5yY07c
	 +pxRgNVhhWIQXAG1/+MEbBdgmIVL5wvEAzk3/Msps2cwLIFo9OSaZkuincJio+S1Gl
	 948AFUozebVFw==
Message-ID: <sashiko-outbox-292256@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/3] can: ipms_can: Add driver for the Fraunhofer
 IPMS CAN-CTRL IP core
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changhuang Liang" <changhuang.liang@starfivetech.com>
Cc: devicetree@vger.kernel.org, linux-can@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261230021014.449129-4-changhuang.liang@starfivetech.com>
References: <20261230021014.449129-1-changhuang.liang@starfivetech.com>
 <20261230021014.449129-4-changhuang.liang@starfivetech.com>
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
Date: Wed, 30 Dec 2026 02:26:16 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] can: ipms_can: corrupt state on RESET timeout in
  ipms_can_set_mode()
- [Medium] can: ipms_can: unlocked napi_disable() deadlock in
  ipms_can_open() unwind
- [Medium] can: ipms_can: CAN_CTRL_INTE teardown race between rx_poll
  and stop
- [Medium] can: ipms_can: data race on ndev->stats and can_stats across
  contexts
- [Medium] can: ipms_can: long hardirq-off tx_lock hold in
  ipms_can_rx_poll()
- [Medium] can: ipms_can: spurious CAN_CTRL_RIE re-enable during
  deferred RB rewind
- [Medium] can: ipms_can: CAN_CTRL_RIE re-enable race with
  ipms_can_interrupt()
- [Low] can: ipms_can: u16 txerr truncation in
  ipms_can_handle_state_change()
--

commit c1b60aed46f7345afe968858914638c3b4bfa50d
Author: Changhuang Liang <changhuang.liang@starfivetech.com>

can: ipms_can: Add driver for the Fraunhofer IPMS CAN-CTRL IP core

This patch adds a CAN driver for the Fraunhofer IPMS CAN-CTRL IP core,
including support for the StarFive JHB100 integration with its
syscon-controlled FD mode and receive buffer rewind workaround.

> diff --git a/drivers/net/can/ipms_can/ipms_can.c b/drivers/net/can/ipms_c=
an/ipms_can.c
> new file mode 100644
> index 0000000000000..675b101bf1b7b
> --- /dev/null
> +++ b/drivers/net/can/ipms_can/ipms_can.c
> @@ -0,0 +1,1518 @@

[ ... ]

> +	/* as in ipms_can_open(), the RB rewind may run from now on */
> +	spin_lock_irqsave(&private->tx_lock, flags);
> +	ret =3D ipms_can_reset(private->base, false);
> +
> +	if (!ret && (private->can.ctrlmode & CAN_CTRLMODE_LOOPBACK))
> +		ipms_can_loopback_set(private->base);
> +
> +	spin_unlock_irqrestore(&private->tx_lock, flags);
> +	mutex_unlock(&private->napi_lock);
> +
> +	if (ret)
> +		return ret;
> +
> +	netif_wake_queue(ndev);

[Severity: Medium]
Does this error path leave the controller state corrupted when releasing
RESET times out during bus-off recovery?

Before ipms_can_reset(private->base, false) runs, ipms_can_chip_start() has
already set private->can.state to CAN_STATE_ERROR_ACTIVE and enabled
interrupts in CAN_CTRL_INTE.  On timeout, ipms_can_set_mode() returns
-ETIMEDOUT without restoring CAN_STATE_BUS_OFF, re-asserting RESET, or
masking CAN_CTRL_INTE.

can_restart() then calls netif_carrier_off() while the TX queue stays
stopped, and later manual IFLA_CAN_RESTART attempts fail with -EBUSY in
can_restart_now() because priv->state is no longer CAN_STATE_BUS_OFF.  If
RESET finishes in hardware after the timeout, the controller also ends up
active on the bus with interrupts enabled and loopback unconfigured while
carrier is off.

[ ... ]

> +	ipms_can_get_berr_counter(ndev, &bec);
> +
> +	tx_state =3D bec.txerr >=3D bec.rxerr ? new_state : CAN_STATE_ERROR_ACT=
IVE;
> +	rx_state =3D bec.txerr <=3D bec.rxerr ? new_state : CAN_STATE_ERROR_ACT=
IVE;
> +
> +	skb =3D alloc_can_err_skb(ndev, &cf);
> +	can_change_state(ndev, cf, tx_state, rx_state);
> +
> +	if (new_state =3D=3D CAN_STATE_BUS_OFF) {
> +		ipms_can_bus_off_stop(ndev);
> +		can_bus_off(ndev);
> +	}
> +
> +	if (unlikely(!skb))
> +		return;
> +
> +	if (new_state !=3D CAN_STATE_BUS_OFF) {
> +		cf->can_id |=3D CAN_ERR_CNT;
> +		cf->data[6] =3D bec.txerr;
> +		cf->data[7] =3D bec.rxerr;
> +	}

[Severity: Low]
Can cf->data[6] wrap to 0 here if the controller enters bus-off between
register reads?

ipms_can_handle_state_errors() reads CAN_CTRL_CFG_STAT first and can pick a
non-bus-off new_state.  If CAN_CTRL_BUSOFF asserts before
ipms_can_get_berr_counter() reads CAN_CTRL_CFG_STAT again, bec.txerr is set
to 256, which silently truncates to 0 when stored in __u8 cf->data[6].
Clamping bec.txerr to U8_MAX avoids reporting a bogus 0 in the CAN_ERR_CNT
frame.

[ ... ]

> +	spin_lock_irqsave(&private->tx_lock, flags);
> +
> +	/* the slots which are left in the RB RAM until the next rewind */
> +	if (rewind_slots)
> +		quota =3D min(budget, rewind_slots - private->rb_slots);
> +
> +	while (slots < quota && !ipms_can_rb_empty(private)) {
> +		ipms_can_rx_slot(ndev, &rxq);
> +		slots++;
> +	}
> +	private->rb_slots +=3D slots;
> +
> +	/*
> +	 * Put the rewind off until the RB RAM is nearly used up, and do it
> +	 * while the RB is empty. Once all slots are used it can't wait any
> +	 * longer, except for a frame in the PTB.
> +	 */
> +	if (rewind_slots &&
> +	    (private->rb_slots >=3D rewind_slots ||
> +	     (private->rb_slots >=3D rewind_slots - IPMS_CAN_RB_REWIND_MARGIN &&
> +	      ipms_can_rb_empty(private))) &&
> +	    ipms_can_ptb_settle(ndev)) {
> +		/* Frames still in the RB are lost by the rewind below. */
> +		if (!ipms_can_rb_empty(private))
> +			ipms_can_rx_overflow(ndev);
> +
> +		state_check =3D ipms_can_rb_rewind(ndev);
> +	}
> +
> +	spin_unlock_irqrestore(&private->tx_lock, flags);

[Severity: Medium]
Does holding private->tx_lock with hardirqs disabled across the entire RX
drain loop and RB rewind cause excessive hardirq latency and lock
contention?

On generic ipms,can devices, quota can be up to 64 frames, meaning up to 64
SKB allocations and over a thousand MMIO accesses in one irq-off critical
section.  On starfive,jhb100-can, ipms_can_rb_rewind() also calls
ipms_can_reset(private->base, false), busy-waiting up to 100 us every 10 to
14 frames while still holding tx_lock.

Because both ipms_can_interrupt() and ipms_can_start_xmit() acquire
private->tx_lock, this stalls TX submission and causes the hardirq handler
to spin on another CPU under sustained traffic.

[ ... ]

> +	if (slots < budget && napi_complete_done(napi, slots)) {
> +		spin_lock_irqsave(&private->tx_lock, flags);
> +		ipms_can_interrupt_enable(private->base, CAN_CTRL_RIE);
> +		spin_unlock_irqrestore(&private->tx_lock, flags);
> +	}

[Severity: Medium]
Should CAN_CTRL_RIE stay disabled here when a JHB100 RB rewind is deferred
with no remaining RX quota?

When private->rb_slots reaches 14 while a TX frame is active in the PTB,
ipms_can_ptb_settle() writes CAN_CTRL_TPA and sets private->rewind_wait.
Because slots is at most 14 (less than the default NAPI budget of 64),
ipms_can_rx_poll() still completes NAPI and re-enables CAN_CTRL_RIE.

Until TPIF or AIF finishes the PTB frame, quota is 0 and no RX frames can be
read, so every arriving RX frame triggers a spurious RIF hardirq, a
zero-work NAPI poll, and another CAN_CTRL_TPA write.  ipms_can_interrupt()
already schedules NAPI on TPIF or AIF when rewind_wait is set, so
CAN_CTRL_RIE does not need to be re-enabled in this state.

[Severity: Medium]
Can ipms_can_rx_poll() re-enable CAN_CTRL_RIE after ipms_can_interrupt() has
already disabled it and scheduled NAPI?

Because napi_complete_done() clears NAPIF_STATE_SCHED before tx_lock is
taken, another enabled interrupt (such as TPIF) can preempt or run
concurrently on another CPU:

ipms_can_rx_poll()
  napi_complete_done()             /* clears NAPIF_STATE_SCHED */
  <hardirq>
    ipms_can_interrupt()
      spin_lock(&private->tx_lock)
      napi_schedule_prep()         /* succeeds */
      ipms_can_interrupt_disable(..., CAN_CTRL_RIE)
      __napi_schedule()
      spin_unlock(&private->tx_lock)
  spin_lock_irqsave(&private->tx_lock, flags)
  ipms_can_interrupt_enable(..., CAN_CTRL_RIE)  <-- overrides ISR disable

Once CAN_CTRL_RIE is re-enabled while NAPIF_STATE_SCHED is set, subsequent
RX interrupts see napi_schedule_prep() return false and never mask
CAN_CTRL_RIE again, defeating NAPI interrupt mitigation for the rest of the
poll cycle.  Calling napi_complete_done() under tx_lock (or skipping the
re-enable if NAPI was rescheduled) would close this window.

[ ... ]

> +static void ipms_can_chip_stop(struct net_device *ndev)
> +{
> +	struct ipms_can_priv *private =3D netdev_priv(ndev);
> +
> +	writel(0, private->base + CAN_CTRL_INTE);
> +	ipms_can_reset(private->base, true);
> +	private->can.state =3D CAN_STATE_STOPPED;
> +}
> +
> +static int ipms_can_stop(struct net_device *ndev)
> +{
> +	struct ipms_can_priv *private =3D netdev_priv(ndev);
> +
> +	netif_stop_queue(ndev);
> +	mutex_lock(&private->napi_lock);
> +	napi_disable(&private->napi);
> +	mutex_unlock(&private->napi_lock);
> +	free_irq(ndev->irq, ndev);
> +	close_candev(ndev);
> +	ipms_can_chip_stop(ndev);
> +
> +	return 0;
> +}

[Severity: Medium]
Can ipms_can_rx_poll() re-enable interrupts in CAN_CTRL_INTE after
ipms_can_stop() has disabled NAPI and stopped the chip?

napi_disable() only waits for NAPIF_STATE_SCHED and NAPIF_STATE_NPSVC to
clear, so it returns as soon as napi_complete_done() finishes in
ipms_can_rx_poll(), before CAN_CTRL_RIE is re-enabled:

CPU0                                  CPU1
ipms_can_rx_poll()
  napi_complete_done()
                                      ipms_can_stop()
                                        napi_disable()
                                        free_irq()
                                        ipms_can_chip_stop()
                                          writel(0, ... + CAN_CTRL_INTE)
  spin_lock_irqsave(&tx_lock, ...)
  ipms_can_interrupt_enable(RIE)      <-- leaves INTE non-zero

If ipms_can_rx_poll() reads CAN_CTRL_INTE before ipms_can_chip_stop() clears
it and writes back afterward, all previously enabled interrupt bits are
restored.  When ipms_can_open() later calls request_irq() before resetting
and configuring the chip, those leftover interrupt bits can fire
ipms_can_interrupt() prematurely.  Serializing CAN_CTRL_INTE updates under
tx_lock and avoiding re-enabling RIE after teardown would prevent this race.

[ ... ]

> +	if (intf & CAN_CTRL_ROIF)
> +		ipms_can_rx_overflow(ndev);
> +
> +	/* handle bus state changes */
> +	if (intf & (CAN_CTRL_EIF | CAN_CTRL_EPIF)) {
> +		spin_lock(&private->state_lock);
> +		ipms_can_handle_state_errors(ndev);
> +		spin_unlock(&private->state_lock);
> +	}
> +
> +	/* handle bus errors, BEIE is only set with berr-reporting */
> +	if ((intf & CAN_CTRL_BEIF) &&
> +	    (private->can.ctrlmode & CAN_CTRLMODE_BERR_REPORTING))
> +		ipms_can_handle_bus_error(ndev, ealcap);
> +
> +	/* handle lost arbitration */
> +	if (intf & CAN_CTRL_ALIF)
> +		ipms_can_handle_arb_lost(ndev, ealcap);

[Severity: Medium]
Are the plain increments on ndev->stats and private->can.can_stats data
races across hardirq and NAPI contexts?

Here ipms_can_interrupt() calls ipms_can_rx_overflow(),
ipms_can_handle_bus_error(), and ipms_can_handle_arb_lost() without holding
any lock, while on another CPU ipms_can_rx_poll() and ipms_can_rb_rewind()
call the same helpers under tx_lock.  Similarly, can_dev_dropped_skb() in
ipms_can_start_xmit() increments ndev->stats.tx_dropped without tx_lock
while ipms_can_bus_off_stop() and ipms_can_rb_rewind() increment it under
tx_lock.

Using DEV_STATS_INC() for ndev->stats (since ndo_get_stats64 is not
implemented) and serializing or using atomics for can_stats would prevent
lost updates and KCSAN warnings.

[ ... ]

> +err_napi_disable:
> +	napi_disable(&private->napi);
> +err_free_irq:
> +	free_irq(ndev->irq, ndev);
> +	/*
> +	 * Leave the controller as ipms_can_stop() does. Coming from
> +	 * err_napi_disable INTE is set, and RESET may still be released later
> +	 * on. Otherwise this changes nothing: INTE is still clear and RESET=3D=
1.
> +	 */
> +	ipms_can_chip_stop(ndev);
> +err_close:
> +	close_candev(ndev);
> +	return ret;

[Severity: Medium]
Can this error unwind deadlock with can_restart_work() in napi_disable()?

Because __dev_open() keeps __LINK_STATE_START set until ndo_open() returns,
netif_running(ndev) remains true throughout the err_napi_disable path.  If
ipms_can_reset(private->base, false) times out and a bus-off interrupt
schedules restart_work before free_irq() runs:

CPU0 (rtnl_lock held)             CPU1 (kworker)
ipms_can_open()
  napi_disable(&private->napi)
  free_irq()
  ipms_can_chip_stop()
                                  can_restart_work() -> ipms_can_set_mode()
                                    mutex_lock(&private->napi_lock)
                                    netif_running(ndev)  /* still true */
                                    napi_disable(&private->napi)
                                      <-- spins forever
  close_candev()
    cancel_delayed_work_sync()
      <-- deadlocks under rtnl_lock

Calling napi_disable() here without private->napi_lock can also let
ipms_can_set_mode() run concurrently and release RESET after
ipms_can_chip_stop(), leaving the controller active after a failed open.
Freeing the IRQ and cancelling restart_work before disabling NAPI under
napi_lock would prevent both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230021014.4491=
29-1-changhuang.liang@starfivetech.com?part=3D3
