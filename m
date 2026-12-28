Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443181;
	b=dJ6Z3Jh85umh4Jy4xet8LsC3f5DSK/tciXA+yYp2eZGLabHppbZU5yahaJMmye1hWCRD
	 VJ6VFiBH8FcQfxMLd8Vwui3H2fT6PdYD+81TkXM8HinL6k1s6kdYpodmFn5pdFON5flDp
	 WnZiDLJ2vhScd6WcwPLqJhi8/tl5temZjNiq+ztuDAPooCyfwKZayF6EU6810MsbFFpAk
	 Sp6tYsqsFn7+VdQwiGsDd+utsaVeRTiq4GNf0ajpPbxV7OiK0H9enmIvlj04L2dAR8AIm
	 utGoEXbvoVUdt0LUetk46d3+5/mbUWBNlfeo6Sfk2jJhdJ1PSD+TxYkUUVGlE9Ax6ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443181;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=msIaJgpYrdPd1VUO/WPnsmcJ2WvYVCkW5uQeQoxNkdw=;
	b=LSPyv7G+D/La4Ty2m4UZvYplBEyv+8Pnyko0sp7s1ZvxIf4TULiv5qOfWQXK+HJlzYSJ
	 2HJoeEsAue+k6VpmkO8WNAfRE1+1F+azkHF9B6j0jnV2b4P/GLeG+EmmV5DqbKzi1TZdI
	 SaOan+viSzeoHSFgpebm81gXO868XXgBO3jHK4Zp2fwxqgbEd1e9X2HxzY4DE9UJmDdBa
	 lRZuYvZguJFkmoJesQnDlswiRO9TUknRKqYvKQMEO+pwksNpL85LQ9Mf1pSVH64peMrr2
	 zg5qLdZ692bMJKhjdW9Ub9JR8rIOd4kBadlkFf4IgyEIlyIFH7OrTQBRgVMayhWSokA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC0C2606A695
	for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 07:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0C2606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.68.129])
	by gateway (Coremail) with SMTP id _____8BxLNKlEDJrbeMsAA--.54846S3;
	Mon, 28 Dec 2026 15:32:53 +0800 (CST)
Received: from kernelserver (unknown [223.64.68.129])
	by front1 (Coremail) with SMTP id qMiowJCxNs2fEDJrpjFDAA--.55129S4;
	Mon, 28 Dec 2026 15:32:52 +0800 (CST)
From: Binbin Zhou <zhoubinbin@loongson.cn>
To: Binbin Zhou <zhoubb.aaron@gmail.com>,
	Huacai Chen <chenhuacai@loongson.cn>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Bingxiong Li <libingxiong@loongson.cn>
Cc: Huacai Chen <chenhuacai@kernel.org>,
	Xuerui Wang <kernel@xen0n.name>,
	loongarch@lists.linux.dev,
	linux-can@vger.kernel.org,
	jeffbai@aosc.io,
	Binbin Zhou <zhoubinbin@loongson.cn>
Subject: [PATCH v10 2/3] can: loongson_canfd: Add hardware timestamping support
Date: Mon, 28 Dec 2026 15:32:33 +0800
Message-ID: <e591a40418a7d39e53b028b74caf42c3e299b490.1798439360.git.zhoubinbin@loongson.cn>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1798439360.git.zhoubinbin@loongson.cn>
References: <cover.1798439360.git.zhoubinbin@loongson.cn>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCxNs2fEDJrpjFDAA--.55129S4
X-CM-SenderInfo: p2kr3uplqex0o6or00hjvr0hdfq/1tbiAgEPCGsx04QYwAAAsR
X-Coremail-Antispam: 1Uk129KBj9fXoW3uw1DXFW8ZFyUXr4kZr1DJwc_yoW8JrWkJo
	W8ZanxXa10g3WUZrWUZF1xJr15Za4UJr1Yv39avw1Uuan0y3WjyrW5CF47JFyrJFy8uFW5
	Z34rWa95GFs7Xr93l-sFpf9Il3svdjkaLaAFLSUrUUUU8b8apTn2vfkv8UJUUUU8wcxFpf
	9Il3svdxBIdaVrn0xqx4xG64xvF2IEw4CE5I8CrVC2j2Jv73VFW2AGmfu7bjvjm3AaLaJ3
	UjIYCTnIWjp_UUUYC7kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI
	8IcIk0rVWrJVCq3wAFIxvE14AKwVWUXVWUAwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xG
	Y2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14
	v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAF
	wI0_Gr1j6F4UJwAaw2AFwI0_Jrv_JF1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2
	xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_
	Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x
	0EwIxGrwCY1x0262kKe7AKxVWUAVWUtwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkE
	bVWUJVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I3I0E74
	80Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0
	I7IYx2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04
	k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7Cj
	xVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07j2MKZUUUUU=

Add hardware RX and TX timestamping support using the controller's
16-bit free-running counter.

The driver configures the timestamp prescaler for a 2 us tick period
(~131 ms wrap window) and extends the 16-bit counter to 64-bit
CLOCK_REALTIME nanoseconds via the kernel's cyclecounter/timecounter
infrastructure. A periodic anchoring mechanism slews minor clock drift
and re-locks the epoch if large jumps occur.

For RX frames, the 16-bit timestamp latched in the frame metadata is
folded into the most recent past window. Since the hardware does not
latch per-frame TX timestamps, TX timestamps are sampled directly from
the counter upon TX completion interrupt.

Signed-off-by: Binbin Zhou <zhoubinbin@loongson.cn>
---
 drivers/net/can/loongson_canfd.c | 254 ++++++++++++++++++++++++++++++-
 1 file changed, 253 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/loongson_canfd.c b/drivers/net/can/loongson_canfd.c
index 7a19a66744ac..5b6371800e08 100644
--- a/drivers/net/can/loongson_canfd.c
+++ b/drivers/net/can/loongson_canfd.c
@@ -11,6 +11,7 @@
 #include <linux/can/dev.h>
 #include <linux/can/error.h>
 #include <linux/cleanup.h>
+#include <linux/clocksource.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/interrupt.h>
@@ -20,6 +21,8 @@
 #include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/skbuff.h>
+#include <linux/timecounter.h>
+#include <linux/timekeeping.h>
 #include <linux/unaligned.h>
 
 #define LOONGSON_CANFD_DEVICE_ID	0x0	/* CANFD controller ID Register */
@@ -350,6 +353,38 @@
 /* Upper bound on the number of ISR drain iterations */
 #define LOONGSON_CANFD_IRQ_LOOP_MAX		10000
 
+/*
+ * 16-bit counter couples resolution and window length:
+ *     window = 2^16 * tick
+ *
+ * A 2 us tick yields ~131 ms, well above the worst case a frame can
+ * stay in the 32 KB RX ring before NAPI dequeues it.
+ */
+#define LOONGSON_CANFD_HWTS_TICK_NS		2000
+#define LOONGSON_CANFD_HWTS_COUNTER_BITS	16
+#define LOONGSON_CANFD_HWTS_SLEW_SHIFT		3
+#define LOONGSON_CANFD_HWTS_SLEW_BAND_NS	2000
+
+/**
+ * struct loongson_canfd_hwts - Hardware timestamp state
+ * @cc: Cycle counter abstracting the 16-bit timestamp counter
+ * @tc: Nanosecond time counter built on @cc, anchored to CLOCK_REALTIME
+ * @lock: Serializes access to @tc (NAPI, TX interrupt, chip start)
+ * @window_ns: Length of the unambiguous window, 2^16 tick periods
+ * @tick_ns: Achieved tick period in nanoseconds
+ * @psc: Prescaler value currently programmed into REG_TS_PSC
+ * @ready: Timestamping is configured and usable
+ */
+struct loongson_canfd_hwts {
+	struct cyclecounter	cc;
+	struct timecounter	tc;
+	spinlock_t		lock;	/* protect the tc context */
+	u64			window_ns;
+	u32			tick_ns;
+	u32			psc;
+	bool			ready;
+};
+
 /**
  * struct loongson_canfd_rx_desc - Parsed on-wire frame descriptor
  * @hdr0: First header word: ID / RTR / XDT / ESI
@@ -376,6 +411,7 @@ struct loongson_canfd_rx_desc {
  * @mem_res: Pointer to the CAN device resource (MMIO region)
  * @tx_len: Payload byte length of each pending TX buffer
  * @tx_lock: Lock for synchronizing TX interrupt handling
+ * @hwts: Hardware timestamp state
  */
 struct loongson_canfd_priv {
 	struct can_priv		can;
@@ -384,6 +420,7 @@ struct loongson_canfd_priv {
 	struct resource		*mem_res;
 	u8			tx_len[LOONGSON_CANFD_TXBUF_NUM];
 	spinlock_t		tx_lock;	/* protect the sending queue */
+	struct loongson_canfd_hwts	hwts;
 };
 
 /**
@@ -522,6 +559,192 @@ static bool loongson_canfd_rx_is_empty_fifo(struct loongson_canfd_priv *priv)
 	return !!(rx_stat & REG_RX_STAT_RXE);
 }
 
+/**
+ * loongson_canfd_hwts_read_cycles() - Read the free-running timestamp counter
+ * @cc: Cycle counter whose read callback is being invoked
+ *
+ * Reads LOONGSON_CANFD_TS and extracts the 16-bit counter field (bits 15:0).
+ * The register is marked volatile in loongson_canfd_volatile_reg(), so
+ * regmap_read() bypasses the cache and returns a live value.
+ *
+ * Return: Current value of the 16-bit timestamp counter.
+ */
+static u64 loongson_canfd_hwts_read_cycles(struct cyclecounter *cc)
+{
+	struct loongson_canfd_hwts *hwts =
+		container_of(cc, struct loongson_canfd_hwts, cc);
+	struct loongson_canfd_priv *priv =
+		container_of(hwts, struct loongson_canfd_priv, hwts);
+	u32 val;
+
+	/* REG_TS is volatile, so this returns a live counter value */
+	regmap_read(priv->regmap, LOONGSON_CANFD_TS, &val);
+
+	return FIELD_GET(REG_TS_TIMESTAMP, val);
+}
+
+/**
+ * loongson_canfd_hwts_anchor() - Refresh the nanosecond epoch
+ * @priv: Driver private data
+ *
+ * Calls timecounter_read() so a single wrap can be followed, then
+ * nudges the epoch toward CLOCK_REALTIME. A deviation of half a window
+ * or more means the epoch is worthless and is re-initialized instead.
+ *
+ * Caller must hold @hwts.lock.
+ */
+static void loongson_canfd_hwts_anchor(struct loongson_canfd_priv *priv)
+{
+	struct loongson_canfd_hwts *hwts = &priv->hwts;
+	u64 real_ns;
+	s64 dev;
+
+	timecounter_read(&hwts->tc);
+
+	if (!hwts->window_ns)
+		return;
+
+	real_ns = ktime_get_real_ns();
+	dev = (s64)real_ns - (s64)hwts->tc.nsec;
+
+	/* Whole windows lost: re-lock only forward so stamps stay monotonic */
+	if (dev >= (s64)hwts->window_ns / 2 ||
+	    dev <= -(s64)hwts->window_ns / 2) {
+		if (real_ns > hwts->tc.nsec)
+			timecounter_init(&hwts->tc, &hwts->cc, real_ns);
+		return;
+	}
+
+	if (dev > -LOONGSON_CANFD_HWTS_SLEW_BAND_NS &&
+	    dev < LOONGSON_CANFD_HWTS_SLEW_BAND_NS)
+		return;
+
+	/* Only slew forward or slow down gently without stepping backward */
+	if (dev > 0)
+		timecounter_adjtime(&hwts->tc, dev >> LOONGSON_CANFD_HWTS_SLEW_SHIFT);
+}
+
+/**
+ * loongson_canfd_hwts_ts() - Convert a raw 16-bit stamp to a ktime_t
+ * @priv: Driver private data
+ * @raw: Raw 16-bit timestamp taken from the frame
+ *
+ * Frames are always stamped before the driver reads them, so the
+ * result is folded into the most recent past window, making the
+ * reconstruction exact for any frame age below one full window.
+ *
+ * Return: ktime_t of @raw, in CLOCK_REALTIME nanoseconds.
+ */
+static ktime_t loongson_canfd_hwts_ts(struct loongson_canfd_priv *priv, u32 raw)
+{
+	struct loongson_canfd_hwts *hwts = &priv->hwts;
+	s64 age, ts;
+
+	guard(spinlock_irqsave)(&hwts->lock);
+
+	loongson_canfd_hwts_anchor(priv);
+
+	ts = (s64)timecounter_cyc2time(&hwts->tc, raw);
+
+	age = (s64)hwts->tc.nsec - ts;
+	if (age < 0)
+		age += (s64)hwts->window_ns;
+
+	return ns_to_ktime((s64)hwts->tc.nsec - age);
+}
+
+/**
+ * loongson_canfd_hwts_now() - Timestamp of the current moment
+ * @priv: Driver private data
+ *
+ * Samples the counter before converting, so the result is never later
+ * than the moment of the call.
+ *
+ * Return: ktime_t of now, in CLOCK_REALTIME nanoseconds.
+ */
+static ktime_t loongson_canfd_hwts_now(struct loongson_canfd_priv *priv)
+{
+	struct loongson_canfd_hwts *hwts = &priv->hwts;
+
+	/* Sample first: the counter is the earlier of the two instants */
+	return loongson_canfd_hwts_ts(priv, (u32)hwts->cc.read(&hwts->cc));
+}
+
+/**
+ * loongson_canfd_hwts_setup() - Program the prescaler and start the epoch
+ * @ndev: Network device
+ *
+ * The 16-bit free-running counter is extended to 64-bit nanoseconds
+ * via a cyclecounter/timecounter pair anchored to CLOCK_REALTIME. On
+ * failure @hwts.ready is left false; the controller can still run,
+ * just without timestamping.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+static int loongson_canfd_hwts_setup(struct net_device *ndev)
+{
+	struct loongson_canfd_priv *priv = netdev_priv(ndev);
+	struct loongson_canfd_hwts *hwts = &priv->hwts;
+	u32 tick_hz, clk = priv->can.clock.freq;
+	u32 mult, shift, psc, tick_ns;
+	u64 frac = 0, div, window_ns;
+	struct cyclecounter cc_tmp = {
+		.read = loongson_canfd_hwts_read_cycles,
+		.mask = CYCLECOUNTER_MASK(LOONGSON_CANFD_HWTS_COUNTER_BITS),
+	};
+	int ret;
+
+	/* Disable timestamping until the new setup succeeds */
+	WRITE_ONCE(hwts->ready, false);
+
+	if (!clk) {
+		netdev_warn(ndev, "Zero clock, HW timestamp unavailable\n");
+		return -EINVAL;
+	}
+
+	/* tick = (psc + 1) / clk, aim for LOONGSON_CANFD_HWTS_TICK_NS */
+	div = DIV_ROUND_CLOSEST_ULL((u64)LOONGSON_CANFD_HWTS_TICK_NS * clk,
+				    NSEC_PER_SEC);
+	div = clamp_t(u64, div, 1, FIELD_MAX(REG_TS_PSC) + 1ULL);
+
+	psc = div - 1;
+	tick_ns = DIV_ROUND_CLOSEST_ULL(div * NSEC_PER_SEC, clk);
+	tick_hz = clk / (u32)div;
+	if (!tick_hz) {
+		netdev_warn(ndev, "Clock too slow for HW timestamp (%u Hz)\n", clk);
+		return -EINVAL;
+	}
+
+	clocks_calc_mult_shift(&mult, &shift, tick_hz, NSEC_PER_SEC, 60);
+	cc_tmp.mult = mult;
+	cc_tmp.shift = shift;
+	window_ns = cyclecounter_cyc2ns(&cc_tmp, cc_tmp.mask + 1, 0, &frac);
+
+	/* Update only the prescaler bits, leave the counter alone */
+	ret = regmap_update_bits(priv->regmap, LOONGSON_CANFD_TS, REG_TS_PSC,
+				 FIELD_PREP(REG_TS_PSC, psc));
+	if (ret) {
+		netdev_err(ndev, "Failed to program TS prescaler: %d\n", ret);
+		return ret;
+	}
+
+	/* Protect cc/window_ns updates alongside timecounter_init() */
+	scoped_guard(spinlock_irqsave, &hwts->lock) {
+		hwts->psc = psc;
+		hwts->tick_ns = tick_ns;
+		hwts->cc = cc_tmp;
+		hwts->window_ns = window_ns;
+		timecounter_init(&hwts->tc, &hwts->cc, ktime_get_real_ns());
+	}
+
+	WRITE_ONCE(hwts->ready, true);
+
+	netdev_dbg(ndev, "HW timestamp: psc=%u, tick=%u ns, window=%llu ns\n",
+		   hwts->psc, hwts->tick_ns, hwts->window_ns);
+
+	return 0;
+}
+
 /**
  * loongson_canfd_reset() - Issue soft reset to controller
  * @ndev: Network device
@@ -767,6 +990,8 @@ static int loongson_canfd_chip_start(struct net_device *ndev)
 
 	int_msk = REG_INT_MASK_SET & ~int_ena;
 
+	loongson_canfd_hwts_setup(ndev);
+
 	priv->can.state = CAN_STATE_ERROR_ACTIVE;
 
 	regmap_update_bits(priv->regmap, LOONGSON_CANFD_CONF, REG_CONF_ENA,
@@ -794,6 +1019,9 @@ static void loongson_canfd_chip_stop(struct net_device *ndev)
 	regmap_update_bits(priv->regmap, LOONGSON_CANFD_CONF, REG_CONF_ENA, 0);
 
 	priv->can.state = CAN_STATE_STOPPED;
+
+	/* The timestamp counter only runs while the controller is enabled */
+	WRITE_ONCE(priv->hwts.ready, false);
 }
 
 /**
@@ -1234,6 +1462,13 @@ static int loongson_canfd_rx_deliver(struct net_device *ndev,
 		stats->rx_bytes += cfd->len;
 	stats->rx_packets++;
 
+	/* Raw 0 is a legal counter sample on the wrap boundary */
+	if (READ_ONCE(priv->hwts.ready)) {
+		u32 raw = FIELD_GET(REG_FRAME_META1_TIMESTAMP, d->hdr1);
+
+		skb_hwtstamps(skb)->hwtstamp = loongson_canfd_hwts_ts(priv, raw);
+	}
+
 	netif_receive_skb(skb);
 
 	return 0;
@@ -1696,6 +1931,7 @@ static void loongson_canfd_tx_interrupt(struct net_device *ndev)
 	bool processed = false, tx_ok = false;
 	u32 tx_frame_cnt, tx_stat, dummy_len;
 	enum loongson_canfd_txbuf_sts sts;
+	struct sk_buff *skb;
 
 	guard(spinlock_irqsave)(&priv->tx_lock);
 
@@ -1727,6 +1963,19 @@ static void loongson_canfd_tx_interrupt(struct net_device *ndev)
 		processed = true;
 		switch (sts) {
 		case TX_BS_VALID:
+			skb = priv->can.echo_skb[buf_id];
+
+			/*
+			 * The controller does not latch a per-frame TX stamp,
+			 * so the instant the handler reads the counter is the
+			 * best estimate of the end of the frame.
+			 */
+			if (skb &&
+			    (skb_shinfo(skb)->tx_flags & SKBTX_IN_PROGRESS) &&
+			    READ_ONCE(priv->hwts.ready))
+				skb_hwtstamps(skb)->hwtstamp =
+						loongson_canfd_hwts_now(priv);
+
 			dummy_len = can_get_echo_skb(ndev, buf_id, NULL);
 			(void)dummy_len;
 			stats->tx_bytes += priv->tx_len[buf_id];
@@ -1983,10 +2232,12 @@ static const struct net_device_ops loongson_canfd_netdev_ops = {
 	.ndo_open           = loongson_canfd_open,
 	.ndo_stop           = loongson_canfd_close,
 	.ndo_start_xmit     = loongson_canfd_start_xmit,
+	.ndo_hwtstamp_get   = can_hwtstamp_get,
+	.ndo_hwtstamp_set   = can_hwtstamp_set,
 };
 
 static const struct ethtool_ops loongson_canfd_ethtool_ops = {
-	.get_ts_info = ethtool_op_get_ts_info,
+	.get_ts_info = can_ethtool_op_get_ts_info_hwts,
 };
 
 static const struct regmap_range loongson_canfd_reg_table_wr_range[] = {
@@ -2129,6 +2380,7 @@ static int loongson_canfd_probe(struct platform_device *pdev)
 
 	priv = netdev_priv(ndev);
 	spin_lock_init(&priv->tx_lock);
+	spin_lock_init(&priv->hwts.lock);
 	priv->regmap = regmap;
 	priv->mem_res = mem_res;
 
-- 
2.52.0

