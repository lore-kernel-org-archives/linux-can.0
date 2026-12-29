Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583456;
	b=rzm+h1pmWNrCQFWLK4ODEiFDmpgwDQ669tO7WqD7suKYQpIwonGx9e+Dc8rald0L/p9V
	 xsjpzkH1k0G80HXl+Kie1Damd8cvNvXSahaG58bsYGfFJVActN3qhNtVdJ5pR2DPmSftt
	 XsHkgbX9nKsJlFmpGqmgQlYcUcLieATQrY2AJ6HuGXnGPB/L1Vp29mAoJqJso4ris5ziQ
	 6mBj2KCACE3h3HaHxgMeCH24K6z+OTKNMIhROgv62huQ7kiOuqh6miUsA7OpDoSu082cg
	 sEq/tbsHDvW7HaJvbC4IAUpof7fG5twRw/61VAE9appFvO/ZChU84WZ8JtjexQpe7LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583456;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kIM3zBHl8CEFod16Xe7sNeDXOY1aN//dfTsRRPNFyzY=;
	b=lo06ZkfhaMnoM5AgVMPI/o5IbLttXqvwlw77PIfxZ9OwnmpsTL1UI7dAr/KlUqjm/W8W
	 kGJ2nKv8pvqR9jH1KHTAWT+0RKFpuULWSJ+g3JuzWNm4f0BBCQWB5tRzrOGq5Wt9lkCvd
	 Jw32R9iX/TZzlPS0HothXocTaB0TU0ZQ9+BFvEnUTmhWWwB6YVjMb0624YmdSePI+jlWG
	 OAfuPN+5W3xHiyh4aqEzwX49U0e+6c/kkSQAsXeT0rPUsIBQgZDwc8hziCWYdsZxTKqtQ
	 zNpU+0+SKnmQwXzb9AM3dW2A3vPwexHqdt/8b1LtdwMh2XiwFMVKUXYJ0p5yNxeiNbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOfEbRjt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7B8606A684;
	Tue, 29 Dec 2026 22:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOfEbRjt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7001F000D9;
	Tue, 29 Dec 2026 22:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798583456;
	bh=kIM3zBHl8CEFod16Xe7sNeDXOY1aN//dfTsRRPNFyzY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eOfEbRjtngsUFT9dKPddeJugo8you9sT5QPEfPbHIl8eCmVaCRpHtaXEr+pyADuNI
	 61Bm7u3j1Gp1J6OHBwyJVIbdwOIxCCeEb9hwdFkmT4a+zsc/qXUTEviPapT9dBGukS
	 TwJjRg8TXe04AVXmf3C1EQObRV9w58R+2y9tkfmjuNvONAq/b7ctZSUTIPiaZWK9oG
	 SvzpTkp0+UORROdORhNCUDCA4taR2zA8LWf4gcBknMbsgNgvMXiApeI3ToKx0pfDjl
	 pri/DlRp+Tjh2cFBZQS8WeFPDoc59KOf6lVcxLVxFifd5JOarXw+xkcBX79wPPEsJZ
	 vAgRi3A1dkpCA==
Subject:
 Re: [PATCH v10 2/3] can: loongson_canfd: Add hardware timestamping support
From: netdev-bot+sashiko@kernel.org
To: zhoubinbin@loongson.cn
Cc: zhoubb.aaron@gmail.com, chenhuacai@loongson.cn, mkl@pengutronix.de,
 mailhol@kernel.org, libingxiong@loongson.cn, chenhuacai@kernel.org,
 kernel@xen0n.name, loongarch@lists.linux.dev, linux-can@vger.kernel.org,
 jeffbai@aosc.io, kuba@kernel.org
Date: Tue, 29 Dec 2026 22:30:55 +0000
Message-ID: <179858345561.3130.1993343550325373640@kernel.org>
In-Reply-To: <e591a40418a7d39e53b028b74caf42c3e299b490.1798439360.git.zhoubinbin@loongson.cn>
References: <e591a40418a7d39e53b028b74caf42c3e299b490.1798439360.git.zhoubinbin@loongson.cn>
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

Thank you for your contribution! Sashiko AI review found 13 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 9 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] loongson_canfd_hwts_anchor() in drivers/net/can/loongson_canfd.c
  corrects the timecounter only when it lags CLOCK_REALTIME.
- [High] can: loongson_canfd: shared IRQ races tx_interrupt() with
  can_flush_echo_skb()
- [High] can: loongson_canfd: chip_stop() overwrites CAN_STATE_BUS_OFF
  state
- [Medium] The commit message describes 'a periodic anchoring mechanism',
  but the patch adds no timer, delayed work or other time-based trigger.
- [Medium] The driver reports HWTSTAMP_FILTER_ALL and
  SOF_TIMESTAMPING_RX_HARDWARE but delivers two classes of skb to local…
- [Medium] The driver advertises SOF_TIMESTAMPING_TX_HARDWARE through
  can_ethtool_op_get_ts_info_hwts(), although the controller does not…
- [Medium] loongson_canfd_hwts_ts() folds every raw 16-bit RX stamp into
  the most recent ~131 ms window and cannot detect older frames.
- [Medium] loongson_canfd_chip_start() calls loongson_canfd_hwts_setup()
  before it sets REG_CONF_ENA, although loongson_canfd_chip_stop()…
- [Medium] hwts.ready is used as a lockless gate around the timestamp
  conversion.
- [Medium] can: loongson_canfd: per-frame lock, MMIO, and ktime read in
  RX NAPI path
- [Medium] can: loongson_canfd: close() stops chip and frees IRQ before
  restart_work
- [Medium] can: loongson_canfd: redundant MMIO read and nested hwts.lock
  in TX hardirq
- [Low] The loongson_canfd_hwts_setup() kernel-doc says that on failure
  the controller still runs 'just without timestamping', and…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  loongson_canfd_close() stops the controller and frees the IRQ before…

--

can: loongson_canfd: Add hardware timestamping support

This commit adds RX and TX hardware timestamping based on the controller's
16-bit free-running counter, extended to 64-bit CLOCK_REALTIME nanoseconds
through the cyclecounter/timecounter infrastructure. RX stamps come from the
frame metadata and are folded into the most recent counter window, while TX
stamps are sampled from the counter in the TX completion interrupt.

> diff --git a/drivers/net/can/loongson_canfd.c b/drivers/net/can/loongson_canfd.c
> index 7a19a66744acd..5b6371800e084 100644
> --- a/drivers/net/can/loongson_canfd.c
> +++ b/drivers/net/can/loongson_canfd.c

[ ... ]

> @@ -350,6 +353,38 @@
>  /* Upper bound on the number of ISR drain iterations */
>  #define LOONGSON_CANFD_IRQ_LOOP_MAX		10000
>  
> +/*
> + * 16-bit counter couples resolution and window length:
> + *     window = 2^16 * tick
> + *
> + * A 2 us tick yields ~131 ms, well above the worst case a frame can
> + * stay in the 32 KB RX ring before NAPI dequeues it.
> + */
> +#define LOONGSON_CANFD_HWTS_TICK_NS		2000

[ ... ]

> @@ -522,6 +559,192 @@ static bool loongson_canfd_rx_is_empty_fifo(struct loongson_canfd_priv *priv)

[ ... ]

> +/**
> + * loongson_canfd_hwts_anchor() - Refresh the nanosecond epoch
> + * @priv: Driver private data
> + *
> + * Calls timecounter_read() so a single wrap can be followed, then
> + * nudges the epoch toward CLOCK_REALTIME. A deviation of half a window
> + * or more means the epoch is worthless and is re-initialized instead.
> + *
> + * Caller must hold @hwts.lock.
> + */
> +static void loongson_canfd_hwts_anchor(struct loongson_canfd_priv *priv)
> +{

[ ... ]

> +	real_ns = ktime_get_real_ns();
> +	dev = (s64)real_ns - (s64)hwts->tc.nsec;
> +
> +	/* Whole windows lost: re-lock only forward so stamps stay monotonic */
> +	if (dev >= (s64)hwts->window_ns / 2 ||
> +	    dev <= -(s64)hwts->window_ns / 2) {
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

[Severity: High]
What brings the epoch back when the timecounter is ahead of CLOCK_REALTIME?

For a negative dev, neither branch of loongson_canfd_hwts_anchor() in
drivers/net/can/loongson_canfd.c appears to apply a correction:

  - dev <= -window/2: real_ns > hwts->tc.nsec is always false, so the function
    returns with the old epoch still in place.

  - -window/2 < dev <= -2000 ns: the only remaining statement is guarded by
    if (dev > 0), and cc.mult is never adjusted.

timecounter_read() only accumulates elapsed cycles, so it does not follow
CLOCK_REALTIME by itself.

With continuous traffic and a counter running 50 ppm fast relative to the
system clock, the stamps gain about 50 us per second. They pass half a window
after about 22 minutes and keep growing. A one hour backward clock step would
leave later RX and TX stamps about one hour in the future.

The truncation in loongson_canfd_hwts_setup() also adds a small bias in this
same direction when clk is not a multiple of div:

	tick_hz = clk / (u32)div;

The commit message says the mechanism "slews minor clock drift and re-locks
the epoch if large jumps occur", the kernel-doc says a large deviation is
"re-initialized instead", and the comment mentions "slow down gently".

Should the negative direction be handled as well, for example by adjusting the
rate for small deviations and re-initializing for large ones?

> +
> +/**
> + * loongson_canfd_hwts_ts() - Convert a raw 16-bit stamp to a ktime_t

[ ... ]

> +static ktime_t loongson_canfd_hwts_ts(struct loongson_canfd_priv *priv, u32 raw)
> +{
> +	struct loongson_canfd_hwts *hwts = &priv->hwts;
> +	s64 age, ts;
> +
> +	guard(spinlock_irqsave)(&hwts->lock);
> +
> +	loongson_canfd_hwts_anchor(priv);

[Severity: Medium]
Is the separate counter read in loongson_canfd_hwts_now() needed?

hwts->cc.read() reads LOONGSON_CANFD_TS once, and
loongson_canfd_hwts_ts() then reads the same register again through
loongson_canfd_hwts_anchor() and timecounter_read(). Each read is an
uncached MMIO access with its own regmap spinlock round trip. After the
anchor, hwts->tc.nsec already holds the current time, so folding the
first sample back against it adds little.

This runs in hardirq context from loongson_canfd_tx_interrupt(), for each
completed buffer with SKBTX_IN_PROGRESS set. With all 8 TX buffers
completed that makes at least 16 counter reads in one pass, all with
priv->tx_lock held.

hwts.lock is also nested inside tx_lock here. The RX path takes hwts.lock
for every frame and holds it across an MMIO read and ktime_get_real_ns(),
so the TX interrupt can spin on it while loongson_canfd_start_xmit() on
another CPU waits for tx_lock.

Sampling first does keep the time spent waiting for hwts.lock out of the
stamp. Is that the reason for the extra read? If not, could
loongson_canfd_hwts_now() take hwts.lock, call
loongson_canfd_hwts_anchor() and return hwts->tc.nsec directly?

Moving the anchoring out of the per-frame RX path would also remove most
of the contention on hwts.lock.

[Severity: Medium]
The commit message describes "A periodic anchoring mechanism", but is anything
periodic here?

This call in loongson_canfd_hwts_ts() is the only caller of
loongson_canfd_hwts_anchor() in drivers/net/can/loongson_canfd.c. It runs only
when an RX frame is delivered, or when a TX completion that requested a
hardware timestamp is handled.

include/linux/timecounter.h requires the time to be read more often than the
cycle counter wraps, which is about every 131 ms here. If the bus is idle for
longer than that, timecounter_read_delta() drops the complete windows:

	cycle_delta = (cycle_now - tc->cycle_last) & tc->cc->mask;

The half-window check repairs a plain idle gap, but can it be fooled when the
clock is adjusted during the gap?

For example, take a 200 ms gap with an 80 ms backward adjustment. The counter
advances 68.928 ms modulo the window and real time advances 120 ms, so dev is
51.072 ms. That is below the threshold, only 1/8 of it is applied, and about
44.7 ms of error remains on that frame.

rockchip_canfd, mcp251xfd and gs_usb use a delayed work that calls
timecounter_read() for this. Would the same approach work here?

> +
> +	ts = (s64)timecounter_cyc2time(&hwts->tc, raw);
> +
> +	age = (s64)hwts->tc.nsec - ts;
> +	if (age < 0)
> +		age += (s64)hwts->window_ns;
> +
> +	return ns_to_ktime((s64)hwts->tc.nsec - age);
> +}

[Severity: Medium]
Can an RX frame be older than one window by the time loongson_canfd_hwts_ts()
in drivers/net/can/loongson_canfd.c converts its stamp?

Ages A and A + 131.072 ms give the same raw value, and the fold always picks
the one inside [0, window). A frame that is really 150 ms old would be
reported as about 18.9 ms old, with no indication that the stamp is ambiguous.

The comment above LOONGSON_CANFD_HWTS_TICK_NS says ~131 ms is "well above the
worst case a frame can stay in the 32 KB RX ring before NAPI dequeues it". At
this commit RX drains the hardware FIFO directly, so there is no such ring.

A 32 KB ring would also hold 2048 classic 8-byte frames of 16 bytes each. That
is about 227 ms of traffic at 1 Mbit/s and about 455 ms at 500 kbit/s. The
later patch "can: loongson_canfd: Add RXDMA support" adds the ring but leaves
this conversion unchanged.

The delay is really set by NAPI latency. With napi_defer_hard_irqs=1 and
gro_flush_timeout=200000000, napi_complete_done() returns false and
loongson_canfd_rx_napi_done() returns without unmasking the RX interrupt:

	if (!napi_complete_done(napi, work_done))
		return;

A frame arriving just after that poll could then wait up to about 200 ms, even
on a quiet bus. Softirq starvation could have the same effect.

Could the comment be corrected, and is there a way to detect or avoid stamps
older than one window?

[ ... ]

> +/**
> + * loongson_canfd_hwts_setup() - Program the prescaler and start the epoch
> + * @ndev: Network device
> + *
> + * The 16-bit free-running counter is extended to 64-bit nanoseconds
> + * via a cyclecounter/timecounter pair anchored to CLOCK_REALTIME. On
> + * failure @hwts.ready is left false; the controller can still run,
> + * just without timestamping.

[Severity: Low]
Is this "just without timestamping" mode reachable?

loongson_canfd_chip_start() in drivers/net/can/loongson_canfd.c ignores the
return value of loongson_canfd_hwts_setup(). The generic can_hwtstamp_get(),
can_hwtstamp_set() and can_ethtool_op_get_ts_info_hwts() callbacks do not look
at hwts.ready, so they would keep reporting TX and RX hardware timestamping in
that mode.

The failure paths themselves look unreachable with this configuration:

  - a zero clock is rejected earlier, during bit timing setup
  - tick_hz is at least 1 for any non-zero clock
  - the MMIO regmap accesses to LOONGSON_CANFD_TS do not fail

What seems to remain is a short period after loongson_canfd_chip_stop() clears
ready, when frames still being drained by NAPI are delivered without a stamp.

Would it be clearer for the kernel-doc to describe that case instead?

[ ... ]

> @@ -767,6 +990,8 @@ static int loongson_canfd_chip_start(struct net_device *ndev)
>  
>  	int_msk = REG_INT_MASK_SET & ~int_ena;
>  
> +	loongson_canfd_hwts_setup(ndev);
> +
>  	priv->can.state = CAN_STATE_ERROR_ACTIVE;
>  
>  	regmap_update_bits(priv->regmap, LOONGSON_CANFD_CONF, REG_CONF_ENA,

[Severity: Medium]
Should loongson_canfd_hwts_setup() run after REG_CONF_ENA is set?

The comment added to loongson_canfd_chip_stop() in
drivers/net/can/loongson_canfd.c says "The timestamp counter only runs while
the controller is enabled". In loongson_canfd_chip_start() the epoch is
captured before the enable:

	loongson_canfd_hwts_setup()
	    timecounter_init(&hwts->tc, &hwts->cc, ktime_get_real_ns());
	    WRITE_ONCE(hwts->ready, true);
	regmap_update_bits(..., REG_CONF_ENA, REG_CONF_ENA);

This pairs a stopped counter value with the current real time, on every ifup
and every bus-off restart.

If the counter resumes from its frozen value, the error is only the short
setup-to-enable delay. If it restarts from 0 on enable and the sampled value
was non-zero, the first timecounter_read() would add a false advance of up to
one window (~131 ms). loongson_canfd_hwts_anchor() does not correct an epoch
that is ahead.

Does the soft reset or the enable clear the counter on this hardware?

> @@ -794,6 +1019,9 @@ static void loongson_canfd_chip_stop(struct net_device *ndev)
>  	regmap_update_bits(priv->regmap, LOONGSON_CANFD_CONF, REG_CONF_ENA, 0);
>  
>  	priv->can.state = CAN_STATE_STOPPED;
> +
> +	/* The timestamp counter only runs while the controller is enabled */
> +	WRITE_ONCE(priv->hwts.ready, false);
>  }
>  
>  /**
> @@ -1234,6 +1462,13 @@ static int loongson_canfd_rx_deliver(struct net_device *ndev,
>  		stats->rx_bytes += cfd->len;
>  	stats->rx_packets++;
>  
> +	/* Raw 0 is a legal counter sample on the wrap boundary */
> +	if (READ_ONCE(priv->hwts.ready)) {
> +		u32 raw = FIELD_GET(REG_FRAME_META1_TIMESTAMP, d->hdr1);
> +
> +		skb_hwtstamps(skb)->hwtstamp = loongson_canfd_hwts_ts(priv, raw);
> +	}

[Severity: Medium]
Can hwts.ready, and the controller itself, be turned back on after
loongson_canfd_close() has called loongson_canfd_chip_stop()?

loongson_canfd_close() stops the chip and frees the interrupt before it
cancels the bus-off restart work:

	loongson_canfd_chip_stop(ndev);
	free_irq(ndev->irq, ndev);

	cancel_delayed_work_sync(&priv->can.restart_work);
	napi_disable(&priv->napi);

With restart_ms > 0, can_restart_work() may already be running, or may
start before the cancel. It does not take RTNL, and it ends up in
loongson_canfd_do_set_mode(), which calls loongson_canfd_chip_start() and
then netif_wake_queue(). cancel_delayed_work_sync() only waits for that
to finish, and nothing stops the chip again afterwards.

The device would then be closed with:

  - REG_CONF_ENA set, so the controller is active on the bus
  - its interrupts enabled and unmasked with no handler installed, which
    can end in an interrupt storm or in the shared line being disabled
  - the TX queue woken and can.state set to CAN_STATE_ERROR_ACTIVE
  - hwts.ready set to true, against the rule stated in the comment above

The ordering comes from the earlier patch "can: Add Loongson CAN-FD
controller driver"; this patch adds hwts.ready to the state left behind.

Cancelling the work first is not enough by itself if a bus-off interrupt
can still queue it again before the chip is stopped. Would it work to
disable the interrupts first, then cancel the work, and only then call
loongson_canfd_chip_stop()?

[Severity: High]
This was not introduced by this patch but by the earlier patch "can: Add
Loongson CAN-FD controller driver". Does this assignment break manual
bus-off recovery?

On a bus-off transition, loongson_canfd_report_state_change() does:

	can_change_state(ndev, cf, tx_state, rx_state);

	if (new_state == CAN_STATE_BUS_OFF) {
		netif_stop_queue(ndev);
		loongson_canfd_chip_stop(ndev);
		can_bus_off(ndev);
	}

can_change_state() sets priv->can.state to CAN_STATE_BUS_OFF, and
loongson_canfd_chip_stop() then overwrites it with CAN_STATE_STOPPED.

With the default restart_ms == 0, the user has to restart the controller
through IFLA_CAN_RESTART, but can_restart_now() in
drivers/net/can/dev/dev.c rejects that:

	if (priv->state != CAN_STATE_BUS_OFF)
		return -EBUSY;

So the manual restart always fails after a bus-off, and the interface has
to be taken down and up again to recover. Netlink also reports the state
as STOPPED instead of BUS-OFF.

Could the CAN_STATE_STOPPED assignment move out of
loongson_canfd_chip_stop() and into the callers that really stop the
interface, such as loongson_canfd_close()?

[Severity: Medium]
Does the timecounter need to be re-anchored for every received frame?

Each call to loongson_canfd_hwts_ts() from loongson_canfd_rx_deliver()
currently does all of the following:

  - takes hwts.lock with interrupts disabled
  - reads LOONGSON_CANFD_TS through timecounter_read(), which is an
    uncached MMIO access that also takes the regmap spinlock
  - calls ktime_get_real_ns()

loongson_canfd_rx_napi() can deliver up to 64 frames per poll, so this is
repeated up to 64 times although the counter only wraps about every
131 ms. It happens whenever hwts.ready is set, whether or not anyone
asked for timestamps. Both locks are also shared with the TX interrupt,
and the regmap lock with loongson_canfd_start_xmit().

The same per-frame cost remains after the later patch "can:
loongson_canfd: Add RXDMA support", where it takes away part of what the
DMA path is meant to save.

The commit message describes the anchoring as periodic. Could it be done
from a delayed work, as rockchip_canfd does, or once per NAPI poll, so
that only the timecounter_cyc2time() conversion is left per frame?

Note that the "age < 0" fold in loongson_canfd_hwts_ts() relies on the
anchor being newer than the frame. With a less frequent anchor, a frame
stamped after it would be moved back by a whole window, so that logic
would have to change as well.

[Severity: Medium]
Can this lockless check of hwts.ready in loongson_canfd_rx_deliver() race with
loongson_canfd_chip_stop() in drivers/net/can/loongson_canfd.c?

The stop path clears the flag without hwts.lock, and only after the counter
has been stopped. loongson_canfd_hwts_ts() does not check it again after
taking the lock:

CPU0 (NAPI)                          CPU1 (close or bus-off interrupt)
loongson_canfd_rx_deliver()
  READ_ONCE(hwts.ready) == true
                                     loongson_canfd_chip_stop()
                                       clear REG_CONF_ENA
                                       WRITE_ONCE(hwts.ready, false)
  loongson_canfd_hwts_ts()
    lock hwts.lock
    timecounter_read()

loongson_canfd_close() calls loongson_canfd_chip_stop() before napi_disable(),
so NAPI can still be polling at that point.

If the stopped counter simply holds its value, the error is small. If it reads
back as 0 or another discontinuous value, the epoch would jump forward by up
to one window and the frames being drained would get wrong stamps. The next
loongson_canfd_chip_start() re-initializes the timecounter, so this would not
outlast a restart.

Would it be safer to clear ready under hwts.lock before dropping REG_CONF_ENA,
and to test it inside loongson_canfd_hwts_ts() with the lock held?

> +
>  	netif_receive_skb(skb);
>  
>  	return 0;

[ ... ]

> @@ -1727,6 +1963,19 @@ static void loongson_canfd_tx_interrupt(struct net_device *ndev)
>  		processed = true;
>  		switch (sts) {
>  		case TX_BS_VALID:
> +			skb = priv->can.echo_skb[buf_id];
> +
> +			/*
> +			 * The controller does not latch a per-frame TX stamp,
> +			 * so the instant the handler reads the counter is the
> +			 * best estimate of the end of the frame.
> +			 */
> +			if (skb &&
> +			    (skb_shinfo(skb)->tx_flags & SKBTX_IN_PROGRESS) &&
> +			    READ_ONCE(priv->hwts.ready))

[Severity: High]
Can loongson_canfd_tx_interrupt() run while can_restart() is freeing the
same echo skbs?

The race comes from the earlier patch "can: Add Loongson CAN-FD
controller driver", but the skb_shinfo(skb)->tx_flags test added here is
one more dereference inside the racy window.

When a bus-off error and REG_INT_STAT_TXBHCI are latched together,
loongson_canfd_interrupt() acks only the REG_INT_STAT_ERRORI bits, stops
the chip through loongson_canfd_report_state_change() and returns.
TXBHCI stays set in LOONGSON_CANFD_INT_STAT, because
loongson_canfd_disable_interrupts() only writes INT_ENA and INT_MASK.

The line is requested with IRQF_SHARED, and the handler acts on the raw
INT_STAT value without checking that the controller is enabled. With
restart_ms > 0, an interrupt from another device on that line could then
lead to:

CPU0 (restart work)                  CPU1 (shared interrupt)
can_restart()
  can_flush_echo_skb()
                                     loongson_canfd_tx_interrupt()
                                       skb = priv->can.echo_skb[buf_id]
    kfree_skb(priv->echo_skb[i])
                                       skb_shinfo(skb)->tx_flags
                                       can_get_echo_skb()
    priv->echo_skb[i] = NULL

can_flush_echo_skb() does not take priv->tx_lock, so the lock held by the
interrupt handler does not help. The result would be a use-after-free or
a double free of the echo skb.

Even without the overlap, handling the stale bit may unmask TXBHCI and
call netif_wake_queue() while the controller is still in bus-off.

Should loongson_canfd_interrupt() return IRQ_NONE when the controller is
disabled, or ignore sources that are not set in INT_ENA? Would it also
make sense to clear the latched status in loongson_canfd_chip_stop()?

[Severity: Medium]
Will local receivers see echo frames without a hardware timestamp because of
the SKBTX_IN_PROGRESS test in loongson_canfd_tx_interrupt()?

can_put_echo_skb() in drivers/net/can/dev/skb.c sets that flag only when the
sender asked for a TX hardware timestamp:

	if (skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP)
		skb_shinfo(skb)->tx_flags |= SKBTX_IN_PROGRESS;

For an ordinary sender the stamp is skipped, and can_get_echo_skb() loops the
skb back with hwtstamp == 0. The driver reports HWTSTAMP_FILTER_ALL and
SOF_TIMESTAMPING_RX_HARDWARE, so a local logger would get stamps on remote
frames but not on frames sent by this host.

The error frames in drivers/net/can/loongson_canfd.c are not stamped either.
They come from alloc_can_err_skb() in these functions:

	loongson_canfd_rx_overrun_event()
	loongson_canfd_report_state_change()
	loongson_canfd_report_bus_error()
	loongson_canfd_report_arb_lost()

mcp251xfd and rockchip_canfd stamp the echo skb whenever it exists, and both
wrap alloc_can_err_skb() to stamp error frames. Could this driver do the same?

> +				skb_hwtstamps(skb)->hwtstamp =
> +						loongson_canfd_hwts_now(priv);

[Severity: Medium]
Is it right to advertise this value as SOF_TIMESTAMPING_TX_HARDWARE?

The stamp is the live counter read by software in
loongson_canfd_tx_interrupt(), so it includes interrupt latency and any
earlier work in the handler. This patch also switches get_ts_info in
drivers/net/can/loongson_canfd.c to can_ethtool_op_get_ts_info_hwts(), which
reports the TX hardware capability unconditionally.

If several TX buffers complete before the handler runs, each one gets its own
later sample in buffer index order:

	for (unsigned int buf_id = 0; buf_id < LOONGSON_CANFD_TXBUF_NUM; buf_id++) {

The differences between those stamps would then reflect loop time rather than
transmission times.

Documentation/networking/timestamping.rst describes TX_HARDWARE as "tx
timestamps generated by the network adapter". It describes completion
timestamps as reflecting "the timing of the report and not actual tx time",
which looks closer to what is delivered here.

With SKBTX_IN_PROGRESS set, __skb_tstamp_tx() also suppresses the software
stamp unless SOF_TIMESTAMPING_OPT_TX_SWHW is set, so the requester may see
only this estimate.

The commit message mentions the sampling method, but could the capability
reporting, or at least the documented accuracy and ordering limits, reflect it
too?

> +
>  			dummy_len = can_get_echo_skb(ndev, buf_id, NULL);
>  			(void)dummy_len;
>  			stats->tx_bytes += priv->tx_len[buf_id];
> @@ -1983,10 +2232,12 @@ static const struct net_device_ops loongson_canfd_netdev_ops = {
>  	.ndo_open           = loongson_canfd_open,
>  	.ndo_stop           = loongson_canfd_close,

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can the
bus-off restart work re-enable the controller while loongson_canfd_close() is
running?

drivers/net/can/loongson_canfd.c:loongson_canfd_close() {
	...
	loongson_canfd_chip_stop(ndev);
	free_irq(ndev->irq, ndev);

	cancel_delayed_work_sync(&priv->can.restart_work);
	napi_disable(&priv->napi);
	...
}

If restart_ms is non-zero and the work is already running, or fires between
loongson_canfd_chip_stop() and cancel_delayed_work_sync(), this path runs
without RTNL and without checking whether the device is closing:

	can_restart_work()
	  can_restart()
	    loongson_canfd_do_set_mode()
	      loongson_canfd_chip_start()

cancel_delayed_work_sync() waits for the work but does not undo it, and the
chip is not stopped again afterwards. The interface would end up closed with
the controller enabled on the bus, its interrupts unmasked and no handler
installed. The line is requested with IRQF_SHARED, so another device sharing
it could be affected as well.

The ordering comes from the earlier patch "can: Add Loongson CAN-FD controller
driver". The only thing this patch adds to the state left behind is hwts.ready
being set back to true.

Would cancelling the restart work before stopping the chip, or stopping the
chip again after the cancel, close this window?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1798439360.git.zhoubinbin%40loongson.cn
