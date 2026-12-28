Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444293;
	b=cndNzIeSeR64ZdxcxcPCY74wCVJpuH84fMK38DHaal8mreuK7BVa9T7eH8ioKcCwh6f6
	 9uJwcm36Hczmr7vdGhg1S6BVLGaKbDH5fHqHbRQIaszDBPMLv4zOWWTR3gmnxVmTqt8V2
	 SGetlO+yRIyEWu+jXEtIDQozc8EvAPOZ1FDYTWbtXUNyVLygJPbqicYTSti6MlqwYuGUp
	 2QZkCSscwiXwHo9OQZ+RsDcpKluYDnVCpyXU8QFbGjJeSXz+KKwZ/m9YxFyW/5rON4yUL
	 yerVOjvD4noEviex1yFraye+o3bQKNM9JnKbCLHe15+gzohDh6DjK0+B2qBJx/CUUvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QWqCDKxdhUjy569DrUDol2wfJ/EvDPVXBtVwd4/JI44=;
	b=Cw5SAKVrOi5pORbauLgoJ6qks5z5AydJtMte0IeM3X3ZxvQooKO7oy5JR7tA8tmP91d6
	 eqjGi2CaC482nW+dfOLqdmW1iaIA5a0Ky4MpdXwhiw/IrXM8V/7KApPVzfMG1SBbGgIgF
	 E4GbY34bESULmWZXmewfrP8bPK/h1b07hFYI8bk9pPDu8NJdp7Yf7Af+EvZEnCRKFPxqf
	 9DOc4vEAM2vbGpERaoHqM3JTHgMXSDS70rvXcZs6r69bfpbOT2cqKw//7/AluvAL4knxs
	 fEBUEfe6jwYDNQ5QIBf5GWvM5kYf9ZES3GpNTzTqcOVO0QEcjIXFUquI+XUrus/3nKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwwyneBg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36588606A31F
	for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 07:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwwyneBg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CD1A1F000DA;
	Mon, 28 Dec 2026 07:51:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444292;
	bh=QWqCDKxdhUjy569DrUDol2wfJ/EvDPVXBtVwd4/JI44=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CwwyneBgGHLqAsNe5bQBPb3Ny0LEzkxE7ZIqsNhe6Z3/EBpi/jMJHDHsyM1txjZf7
	 Qs9dWSX9R6TBAayrsG7D3PnKa1pNmFWc3kbwjmRJcFoL4GlbljqC2OR3T3xjSq8p+d
	 iYkvaLqr6X6DdOSNzE2UCjaxjse0cbtO7slagFkSRJGy/0YEqg4UOI7q42V+URlF6d
	 zBsdPuz6ha/ThyknUIzsXb980hTyMvLs8PbgecZW4IDHkveXj6Q5V0vAonC5M8hWE1
	 KRCuTshCW000rbSJukh/ZDtoAf2n69VslVeNuHOu6O+8GbYjlfTn9v/sNtB5rfk8uw
	 w6XwXGFnGQYhQ==
Message-ID: <sashiko-outbox-290130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/3] can: loongson_canfd: Add hardware timestamping
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Binbin Zhou" <zhoubinbin@loongson.cn>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <e591a40418a7d39e53b028b74caf42c3e299b490.1798439360.git.zhoubinbin@loongson.cn>
References: <cover.1798439360.git.zhoubinbin@loongson.cn>
 <e591a40418a7d39e53b028b74caf42c3e299b490.1798439360.git.zhoubinbin@loongson.cn>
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
Date: Mon, 28 Dec 2026 07:51:32 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] can: loongson_canfd: chip_stop() overwrites CAN_STATE_BUS_OFF
  state
- [High] can: loongson_canfd: shared IRQ races tx_interrupt() with
  can_flush_echo_skb()
- [Medium] can: loongson_canfd: advertise TX HW timestamping without HW
  TX latching
- [Medium] can: loongson_canfd: per-frame slewing distorts deltas; no
  periodic anchor
- [Medium] can: loongson_canfd: loongson_canfd_hwts_anchor() ignores
  negative drift
- [Medium] can: loongson_canfd: SKBTX_IN_PROGRESS check drops echo RX HW
  timestamps
- [Medium] can: loongson_canfd: zero TX HW timestamps and stale UAPI
  when hwts unready
- [Medium] can: loongson_canfd: loongson_canfd_chip_stop() clears hwts
  before drain
- [Medium] can: loongson_canfd: init timecounter before REG_CONF_ENA in
  chip_start()
- [Medium] can: loongson_canfd: close() stops chip and frees IRQ before
  restart_work
- [Medium] can: loongson_canfd: TOCTOU race on hwts.ready and
  REG_CONF_ENA in chip_stop()
- [Medium] can: loongson_canfd: per-frame lock, MMIO, and ktime read in
  RX NAPI path
- [Medium] can: loongson_canfd: redundant MMIO read and nested hwts.lock
  in TX hardirq
--

commit 4f07dd7e7ea3593ad77e438c62e47b0ffcd61db6
Author: Binbin Zhou <zhoubinbin@loongson.cn>

can: loongson_canfd: Add hardware timestamping support

This patch adds hardware RX and TX timestamping to the Loongson CAN-FD
driver using the controller's 16-bit free-running counter extended to
64-bit CLOCK_REALTIME nanoseconds via cyclecounter/timecounter.

> diff --git a/drivers/net/can/loongson_canfd.c b/drivers/net/can/loongson_=
canfd.c
> index 7a19a66744acd..5b6371800e084 100644
> --- a/drivers/net/can/loongson_canfd.c
> +++ b/drivers/net/can/loongson_canfd.c

[ ... ]

> @@ -522,6 +559,192 @@ static bool loongson_canfd_rx_is_empty_fifo(struct =
loongson_canfd_priv *priv)
>  	return !!(rx_stat & REG_RX_STAT_RXE);
>  }

[ ... ]

> +static void loongson_canfd_hwts_anchor(struct loongson_canfd_priv *priv)
> +{
> +	struct loongson_canfd_hwts *hwts =3D &priv->hwts;
> +	u64 real_ns;
> +	s64 dev;
> +
> +	timecounter_read(&hwts->tc);
> +
> +	if (!hwts->window_ns)
> +		return;
> +
> +	real_ns =3D ktime_get_real_ns();
> +	dev =3D (s64)real_ns - (s64)hwts->tc.nsec;
> +
> +	/* Whole windows lost: re-lock only forward so stamps stay monotonic */
> +	if (dev >=3D (s64)hwts->window_ns / 2 ||
> +	    dev <=3D -(s64)hwts->window_ns / 2) {
> +		if (real_ns > hwts->tc.nsec)
> +			timecounter_init(&hwts->tc, &hwts->cc, real_ns);
> +		return;
> +	}
> +
> +	if (dev > -LOONGSON_CANFD_HWTS_SLEW_BAND_NS &&
> +	    dev < LOONGSON_CANFD_HWTS_SLEW_BAND_NS)
> +		return;
> +
> +	/* Only slew forward or slow down gently without stepping backward */
> +	if (dev > 0)
> +		timecounter_adjtime(&hwts->tc, dev >> LOONGSON_CANFD_HWTS_SLEW_SHIFT);
> +}

[Severity: Medium]
Does loongson_canfd_hwts_anchor() ignore negative drift completely?

When hwts->tc.nsec runs ahead of CLOCK_REALTIME, dev is negative: the
re-lock branch skips timecounter_init() because real_ns > hwts->tc.nsec
is false, and the slew branch only runs when dev > 0.  In addition,
loongson_canfd_hwts_setup() computes tick_hz =3D clk / (u32)div using
truncating division, which underestimates tick_hz whenever clk % div !=3D 0
and biases cc->mult upward, systematically driving dev negative.

As a result, hardware timestamps drift ahead of CLOCK_REALTIME without
bound on an active bus and stay desynchronized after any backward
CLOCK_REALTIME step until the interface is cycled down and up.

> +static ktime_t loongson_canfd_hwts_ts(struct loongson_canfd_priv *priv, =
u32 raw)
> +{
> +	struct loongson_canfd_hwts *hwts =3D &priv->hwts;
> +	s64 age, ts;
> +
> +	guard(spinlock_irqsave)(&hwts->lock);
> +
> +	loongson_canfd_hwts_anchor(priv);
> +
> +	ts =3D (s64)timecounter_cyc2time(&hwts->tc, raw);
> +
> +	age =3D (s64)hwts->tc.nsec - ts;
> +	if (age < 0)
> +		age +=3D (s64)hwts->window_ns;
> +
> +	return ns_to_ktime((s64)hwts->tc.nsec - age);
> +}

[Severity: Medium]
Can calling loongson_canfd_hwts_anchor() on every frame distort
inter-frame timestamp deltas?

When dev is within the slew band (up to half a window, ~65.5 ms), each
consecutive frame drained in the same NAPI poll calls
timecounter_adjtime(&hwts->tc, dev >> 3), shifting hwts->tc.nsec forward
by up to ~8 ms between back-to-back frames latched microseconds apart in
hardware.

Also, despite the commit message describing a periodic anchoring
mechanism, there is no timer or delayed_work.  Any bus idle period longer
than ~131 ms wraps the 16-bit counter untracked and re-initializes the
epoch in NAPI, injecting CLOCK_REALTIME steps and IRQ/NAPI latency into
SOF_TIMESTAMPING_RAW_HARDWARE timestamps.  A periodic delayed_work calling
timecounter_read() before wrap-around (as in
drivers/net/can/rockchip/rockchip_canfd-timestamp.c) would keep hardware
clock continuity without per-frame slewing.

> +static ktime_t loongson_canfd_hwts_now(struct loongson_canfd_priv *priv)
> +{
> +	struct loongson_canfd_hwts *hwts =3D &priv->hwts;
> +
> +	/* Sample first: the counter is the earlier of the two instants */
> +	return loongson_canfd_hwts_ts(priv, (u32)hwts->cc.read(&hwts->cc));
> +}

[Severity: Medium]
Does loongson_canfd_hwts_now() do a redundant MMIO read and nest
hwts->lock inside priv->tx_lock in hardirq?

hwts->cc.read() issues an uncached regmap_read(LOONGSON_CANFD_TS) under
regmap->spinlock, and loongson_canfd_hwts_ts() immediately acquires
hwts->lock and calls loongson_canfd_hwts_anchor() -> timecounter_read(),
which reads LOONGSON_CANFD_TS a second time.  Because
loongson_canfd_tx_interrupt() invokes this per completed TX buffer while
holding priv->tx_lock, contending on hwts->lock with RX NAPI extends
hardirq latency and stalls loongson_canfd_start_xmit().

[ ... ]

> @@ -767,6 +990,8 @@ static int loongson_canfd_chip_start(struct net_devic=
e *ndev)
> =20
>  	int_msk =3D REG_INT_MASK_SET & ~int_ena;
> =20
> +	loongson_canfd_hwts_setup(ndev);
> +
>  	priv->can.state =3D CAN_STATE_ERROR_ACTIVE;
> =20
>  	regmap_update_bits(priv->regmap, LOONGSON_CANFD_CONF, REG_CONF_ENA,

[Severity: Medium]
If loongson_canfd_hwts_setup() fails, can TX completions deliver bogus
zero hardware timestamps while UAPI still advertises timestamping?

loongson_canfd_chip_start() ignores the return value, leaving
priv->hwts.ready false while can_hwtstamp_get()/set() and
can_ethtool_op_get_ts_info_hwts() still report active hardware
timestamping.  When a socket enables SOF_TIMESTAMPING_TX_HARDWARE,
can_put_echo_skb() sets SKBTX_IN_PROGRESS; in
loongson_canfd_tx_interrupt(), priv->hwts.ready being false leaves
hwtstamp at 0 without clearing SKBTX_IN_PROGRESS, so
__can_get_echo_skb() -> skb_tstamp_tx() queues a zero-timestamp
completion onto sk->sk_error_queue.

[Severity: Medium]
Should timecounter_init() and setting priv->hwts.ready happen after
REG_CONF_ENA enables the controller?

loongson_canfd_hwts_setup() runs timecounter_init() and sets
hwts->ready =3D true before REG_CONF_ENA starts the timestamp counter.
Preemption in process or workqueue context before REG_CONF_ENA is
asserted (or a hardware counter reset on the enable edge) leaves the
initial epoch skewed and publishes hwts->ready before the controller is
enabled.

> @@ -794,6 +1019,9 @@ static void loongson_canfd_chip_stop(struct net_devi=
ce *ndev)
>  	regmap_update_bits(priv->regmap, LOONGSON_CANFD_CONF, REG_CONF_ENA, 0);
> =20
>  	priv->can.state =3D CAN_STATE_STOPPED;
> +
> +	/* The timestamp counter only runs while the controller is enabled */
> +	WRITE_ONCE(priv->hwts.ready, false);
>  }

[Severity: High]
Does loongson_canfd_chip_stop() overwrite CAN_STATE_BUS_OFF and break
manual bus-off recovery?

loongson_canfd_report_state_change() sets priv->can.state to
CAN_STATE_BUS_OFF via can_change_state() and immediately calls
loongson_canfd_chip_stop(), which unconditionally sets priv->can.state to
CAN_STATE_STOPPED.  With restart_ms =3D=3D 0 (the default), can_restart_now=
()
checks priv->state !=3D CAN_STATE_BUS_OFF and rejects IFLA_CAN_RESTART with
-EBUSY, preventing recovery without tearing down and reopening the link.

[Severity: Medium]
Can calling loongson_canfd_chip_stop() before synchronizing interrupts
and NAPI drop or corrupt timestamps on in-flight frames?

loongson_canfd_close() calls loongson_canfd_chip_stop() before free_irq()
and napi_disable(), and loongson_canfd_report_state_change() calls it on
bus-off while NAPI may still be draining already-received FIFO frames.
In-flight RX frames lose their latched timestamps or convert against a
halted counter, and in-flight TX completions observe hwts.ready =3D=3D false
and deliver zero TX timestamps.

[Severity: Medium]
Can a racing bus-off auto-restart re-enable the controller, interrupts,
and priv->hwts.ready after loongson_canfd_close() stops the chip and
frees the IRQ?

CPU0                              CPU1
loongson_canfd_close()
  loongson_canfd_chip_stop()
    hwts.ready =3D false
  free_irq()
                                  can_restart_work()
                                    loongson_canfd_do_set_mode()
                                      loongson_canfd_chip_start()
                                        hwts.ready =3D true
                                        REG_CONF_ENA =3D 1
                                        INT_ENA =3D ...   <-- IRQ unmasked
                                      netif_wake_queue()
  cancel_delayed_work_sync()
  napi_disable()

cancel_delayed_work_sync() only waits for the in-flight work item to
finish and loongson_canfd_close() never stops the chip again, leaving
hardware interrupts enabled on a closed device with no IRQ handler
attached.

[Severity: Medium]
Is there a TOCTOU race between clearing REG_CONF_ENA and priv->hwts.ready
in loongson_canfd_chip_stop()?

CPU0                              CPU1
                                  loongson_canfd_rx_deliver()
                                    READ_ONCE(priv->hwts.ready) -> true
loongson_canfd_chip_stop()
  clear REG_CONF_ENA (halts TS)
                                    loongson_canfd_hwts_ts()
                                      lock(&hwts->lock)
                                      loongson_canfd_hwts_anchor()
                                        reads stopped TS <-- corrupts tc
  WRITE_ONCE(hwts.ready, false)

loongson_canfd_chip_stop() clears REG_CONF_ENA before clearing
priv->hwts.ready without holding priv->hwts.lock, and
loongson_canfd_hwts_ts() does not re-check hwts->ready under hwts->lock.
Clearing hwts->ready under hwts->lock before clearing REG_CONF_ENA and
re-checking it inside loongson_canfd_hwts_ts() would close both windows.

[ ... ]

> @@ -1234,6 +1462,13 @@ static int loongson_canfd_rx_deliver(struct net_de=
vice *ndev,
>  		stats->rx_bytes +=3D cfd->len;
>  	stats->rx_packets++;
> =20
> +	/* Raw 0 is a legal counter sample on the wrap boundary */
> +	if (READ_ONCE(priv->hwts.ready)) {
> +		u32 raw =3D FIELD_GET(REG_FRAME_META1_TIMESTAMP, d->hdr1);
> +
> +		skb_hwtstamps(skb)->hwtstamp =3D loongson_canfd_hwts_ts(priv, raw);
> +	}
> +
>  	netif_receive_skb(skb);
> =20
>  	return 0;

[Severity: Medium]
Does calling loongson_canfd_hwts_ts() on every received frame add
avoidable spinlock contention and MMIO overhead to the RX NAPI hot path?

Up to 64 times per NAPI poll, loongson_canfd_rx_deliver() acquires
hwts->lock with IRQs disabled, calls loongson_canfd_hwts_anchor() ->
timecounter_read() (acquiring regmap->spinlock for an uncached MMIO read
of LOONGSON_CANFD_TS), and calls ktime_get_real_ns(), contending with TX
hardirq and loongson_canfd_start_xmit().  Refreshing the timecounter once
per NAPI poll or from periodic delayed_work would avoid up to 64
redundant MMIO reads and lock pairs per poll.

[ ... ]

> @@ -1727,6 +1963,19 @@ static void loongson_canfd_tx_interrupt(struct net=
_device *ndev)
>  		processed =3D true;
>  		switch (sts) {
>  		case TX_BS_VALID:
> +			skb =3D priv->can.echo_skb[buf_id];
> +
> +			/*
> +			 * The controller does not latch a per-frame TX stamp,
> +			 * so the instant the handler reads the counter is the
> +			 * best estimate of the end of the frame.
> +			 */
> +			if (skb &&
> +			    (skb_shinfo(skb)->tx_flags & SKBTX_IN_PROGRESS) &&
> +			    READ_ONCE(priv->hwts.ready))
> +				skb_hwtstamps(skb)->hwtstamp =3D
> +						loongson_canfd_hwts_now(priv);
> +
>  			dummy_len =3D can_get_echo_skb(ndev, buf_id, NULL);
>  			(void)dummy_len;
>  			stats->tx_bytes +=3D priv->tx_len[buf_id];

[Severity: High]
Can a shared interrupt race loongson_canfd_tx_interrupt() with
can_flush_echo_skb() during bus-off recovery and cause a use-after-free
or double free?

When bus-off and REG_INT_STAT_TXBHCI are both latched in
LOONGSON_CANFD_INT_STAT, loongson_canfd_interrupt() stops the chip and
returns without clearing REG_INT_STAT_TXBHCI.  Because the handler is
registered with IRQF_SHARED and reads raw LOONGSON_CANFD_INT_STAT without
checking loongson_canfd_enabled(priv) or INT_ENA, a shared IRQ from
another device can enter loongson_canfd_tx_interrupt() while
can_restart() flushes echo_skb without priv->tx_lock:

<hardirq>                         kworker
                                  can_restart()
                                    can_flush_echo_skb()
loongson_canfd_interrupt()
  reads stale TXBHCI
  loongson_canfd_tx_interrupt()
    skb =3D echo_skb[buf_id]
                                      kfree_skb(echo_skb[buf_id])
                                      echo_skb[buf_id] =3D NULL
    skb_shinfo(skb)->tx_flags     <-- use-after-free
    can_get_echo_skb()            <-- double free

[Severity: Medium]
Does checking SKBTX_IN_PROGRESS prevent hardware timestamps from being
attached to IFF_ECHO looped-back frames for local listeners?

can_put_echo_skb() only sets SKBTX_IN_PROGRESS when the transmitting
socket enabled SOF_TIMESTAMPING_TX_HARDWARE.  Ordinary senders such as
cansend leave it clear, so local sockets requesting
SOF_TIMESTAMPING_RX_HARDWARE (such as candump -H) receive echoed frames
with hwtstamp =3D=3D 0, contrary to the advertised HWTSTAMP_FILTER_ALL and
other SocketCAN drivers such as rockchip_canfd.

[ ... ]

> @@ -1983,10 +2232,12 @@ static const struct net_device_ops loongson_canfd=
_netdev_ops =3D {
>  	.ndo_open           =3D loongson_canfd_open,
>  	.ndo_stop           =3D loongson_canfd_close,
>  	.ndo_start_xmit     =3D loongson_canfd_start_xmit,
> +	.ndo_hwtstamp_get   =3D can_hwtstamp_get,
> +	.ndo_hwtstamp_set   =3D can_hwtstamp_set,
>  };
> =20
>  static const struct ethtool_ops loongson_canfd_ethtool_ops =3D {
> -	.get_ts_info =3D ethtool_op_get_ts_info,
> +	.get_ts_info =3D can_ethtool_op_get_ts_info_hwts,
>  };

[Severity: Medium]
Should this driver advertise SOF_TIMESTAMPING_TX_HARDWARE and
HWTSTAMP_TX_ON when the hardware does not latch per-frame TX timestamps?

loongson_canfd_tx_interrupt() samples the live counter inside the shared
IRQ handler after interrupt latency, priv->tx_lock acquisition, and
buffer scanning, which matches SOF_TIMESTAMPING_TX_COMPLETION rather than
SOF_TIMESTAMPING_TX_HARDWARE.  Wiring up can_hwtstamp_get()/set() and
can_ethtool_op_get_ts_info_hwts() also rejects HWTSTAMP_TX_OFF with
-ERANGE; CAN drivers with RX-only hardware latching (such as
drivers/net/can/peak_canfd/peak_canfd.c) instead report HWTSTAMP_TX_OFF
and SOF_TIMESTAMPING_TX_SOFTWARE | SOF_TIMESTAMPING_RX_HARDWARE |
SOF_TIMESTAMPING_RAW_HARDWARE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798439360.gi=
t.zhoubinbin@loongson.cn?part=3D2
