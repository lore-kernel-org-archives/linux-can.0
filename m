Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444451;
	b=C7fnXoL5eW0PnU91eDQF7Bauyk7c0GIXEGe2ghZK2LQc/naWgAiPEseyk3l9FiOHOzB2
	 VgyTEtPt8fAvUsQzQXQDOAaaEjlXHiBS+zPI5Q9pwRvvvVX0zkPMvKxzkuhg0ZMYIm4kn
	 /yV+J2iPdeDFG8ZVCRvNW76gVNsiYACmhHXPNrxkBymgraHtZIx16GXknbIfZnM+ZkOn5
	 b4B0lFn20FgUbN8EfIv0RzUADWQtShWCjIp7tVC3z+ViBo857MpWHy498kUMvU9k8Mmza
	 rypelbbWFsp9XlDYzoKfMS3FUsUOuSjFPdikbYxTvJAqVZMX+TH/+lhtDZywrV+dS9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444451;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IBvoSn6Y6jH8RtQbTDpg3dKVgwfCWF5Zl2MRJUxSyy4=;
	b=lDzYKU1TOgEpA6X6nLulmDtXN05YN5F4kwiWHwY22r6iSkaRyC3VWTtcpEF3/VeEiftF
	 zY3R7lzQ/9j7Msl2EMpTM4GUgzZsdOfALXPWiaVKAh954vu531pR41Dm+MqPGswLvXMSo
	 kv9uZbDNYZRWgXcn2n0JxPTdhNivJAtlz6Z8kbKfAjygpsXWwz/hJsypI/zWTTDPfV6Ca
	 uPkD4Z2xdPPn5V0aQ6S5vUphrEVuBL02SmETYkdATJA1rq/Tild8Ua3y3Dt3G4NXqsWuS
	 vDK5v5qzpON0SJImbMTkIPAfCO08uS226M1ujuanMHVUPXHq3IX461mmgsrCWS3NwOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRIbcD7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862EA606A31F
	for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 07:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRIbcD7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 164111F000D9;
	Mon, 28 Dec 2026 07:54:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444451;
	bh=IBvoSn6Y6jH8RtQbTDpg3dKVgwfCWF5Zl2MRJUxSyy4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZRIbcD7HOWzrLqL6/LtusnSqwelBQKd6ctoevKdkQIf2bgXUaRdWEIXOwTPsF9FyE
	 zgWRfMcksizXMbLcr9T1CAiwHVrSh2G8f16lNewsTcQaGbTeR6hCP0UVukcAxMLPE+
	 ide9xH+MN+dHLdnDuO1OSzvIWggVCihNZ5IPYZNvOxsFhizBsGHemU91kKPtpOmRb9
	 CUk9bhpzaTx0lBg85gOZxWugWymbPQUorf52LF7zlToXQYgh9igD9BGj4qFX7ja8ZG
	 3NUKk2iZm5vFYY96lelY0fesTkjTLik+XCq2vb0Nhp36VPSPicHhk7KD3da7KHOoMU
	 BE0178yYxjLVw==
Message-ID: <sashiko-outbox-290136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/3] can: Add Loongson CAN-FD controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Binbin Zhou" <zhoubinbin@loongson.cn>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <b0903d70f606f8b7e97f48a6307827149c62fddd.1798439360.git.zhoubinbin@loongson.cn>
References: <cover.1798439360.git.zhoubinbin@loongson.cn>
 <b0903d70f606f8b7e97f48a6307827149c62fddd.1798439360.git.zhoubinbin@loongson.cn>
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
Date: Mon, 28 Dec 2026 07:54:10 +0000

Thank you for your contribution! Sashiko AI review found 21 potential
issues to consider:
- [High] can: loongson_canfd: bus-off overwrites state with
  CAN_STATE_STOPPED
- [Medium] can: loongson_canfd: close() cancels restart_work after
  stopping chip
- [Medium] can: loongson_canfd: REG_INT_STAT_DOI is never unmasked after
  first overrun
- [Medium] can: loongson_canfd: chip_start() enables chip before
  configuring IRQs
- [Medium] can: loongson_canfd: state mismatch in
  loongson_canfd_report_state_change()
- [Medium] can: loongson_canfd: probe() skips chip reset and zero
  clock-frequency check
- [Medium] can: loongson_canfd: nominal brp_max capped at 15 despite
  8-bit BRP field
- [Medium] can: loongson_canfd: NAPI starves RX overrun and misses error
  skb budget
- [Medium] can: loongson_canfd: TX path honors CAN_RTR_FLAG on CAN-FD
  frames
- [Medium] can: loongson_canfd: stale INT_STAT bits handled on shared
  IRQ after Bus-Off
- [Medium] can: loongson_canfd: close() teardown race deadlocks
  napi_synchronize()
- [Medium] can: loongson_canfd: TOCTOU on priv->can.state in
  update_state_after_rxtx()
- [Medium] can: loongson_canfd: napi_synchronize() in do_set_mode()
  races with NAPI
- [Medium] can: loongson_canfd: start_xmit() lacks state check under
  tx_lock on Bus-Off
- [Medium] can: loongson_canfd: unlocked concurrent RMW on ndev->stats
  counters
- [Medium] can: loongson_canfd: unlocked chip_stop() in close() races
  err_interrupt()
- [Medium] can: loongson_canfd: stale TX buffer bytes sent on
  non-canonical FD lengths
- [Medium] can: loongson_canfd: oversized FIFO drain in
  loongson_canfd_rx_note_bad()
- [Medium] can: loongson_canfd: unratelimited netdev_info() under
  tx_lock in IRQ
- [Medium] can: loongson_canfd: CAN_CTRLMODE_PRESUME_ACK mapped to
  REG_MODE_ACF
- [Low] can: loongson_canfd: redundant TX_STAT MMIO reads in TX submit
  and IRQ
--

commit bc9f157dc3ecd47c4dde5031235a7d4a8660704b
Author: Binbin Zhou <zhoubinbin@loongson.cn>

can: Add Loongson CAN-FD controller driver

This commit adds a platform driver for the CAN-FD controller on Loongson-2K
SoCs, supporting Classic CAN and CAN-FD with NAPI RX polling, TX echo
handling, and error state reporting.

> diff --git a/drivers/net/can/loongson_canfd.c b/drivers/net/can/loongson_=
canfd.c
> new file mode 100644
> index 0000000000000..7a19a66744acd
> --- /dev/null
> +++ b/drivers/net/can/loongson_canfd.c

[ ... ]

> +static const struct can_bittiming_const loongson_canfd_bit_timing =3D {
> +	.name		=3D DEV_NAME,
> +	.tseg1_min	=3D 2,
> +	.tseg1_max	=3D 190,
> +	.tseg2_min	=3D 2,
> +	.tseg2_max	=3D 63,
> +	.sjw_max	=3D 31,
> +	.brp_min	=3D 1,
> +	.brp_max	=3D 15,
> +	.brp_inc	=3D 1,
> +};

[Severity: Medium]
Should nominal brp_max be 255 instead of 15?

REG_BTR_BRP is an 8-bit field identical to REG_BTR_FD_BRP, and
loongson_canfd_bit_timing_data already sets brp_max =3D 255.  Capping the
nominal prescaler at 15 causes can_calc_bittiming() to reject standard low
nominal bitrates (such as 10 kbps or 20 kbps on a 100 MHz clock) with
-EINVAL.

[ ... ]

> +	mode &=3D ~(REG_MODE_BMM | REG_MODE_FDE | REG_MODE_ACF | REG_MODE_TSTM);
> +	mode |=3D REG_MODE_ITSM | REG_MODE_RTSOP;
> +	mode |=3D LOONGSON_CANFD_FIELD_IF(ctrlmode & CAN_CTRLMODE_LISTENONLY,
> +					REG_MODE_BMM);
> +	mode |=3D LOONGSON_CANFD_FIELD_IF(ctrlmode & CAN_CTRLMODE_FD,
> +					REG_MODE_FDE);
> +	mode |=3D LOONGSON_CANFD_FIELD_IF(ctrlmode & CAN_CTRLMODE_PRESUME_ACK,
> +					REG_MODE_ACF);

[Severity: Medium]
Should CAN_CTRLMODE_PRESUME_ACK set REG_MODE_STM instead of REG_MODE_ACF?

The MODE register layout matches the CTU CAN FD IP core, where REG_MODE_ACF
forbids ACKing received frames while REG_MODE_STM (self-test mode) lets
transmitted frames complete without an external ACK, as fixed in commit
c31a435933f1 ("can: ctucanfd: use self-test mode for PRESUME_ACK").

[ ... ]

> +	regmap_update_bits(priv->regmap, LOONGSON_CANFD_CONF, REG_CONF_ENA,
> +			   REG_CONF_ENA);
> +
> +	/* Clear stale mask/ena bits left by disable_interrupts() */
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK, REG_INT_MASK_CLR);
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_ENA, REG_INT_ENA_CLR);
> +
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK, int_msk);
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_ENA, int_ena);

[Severity: Medium]
Can asserting REG_CONF_ENA before configuring interrupts miss early RX
frames and stall reception?

RBNEI fires on the RX FIFO empty-to-non-empty edge, so a frame arriving in
the preemptible window between enabling the controller and writing
LOONGSON_CANFD_INT_ENA misses the edge and sits in the FIFO until overflow
or restart.  Writing REG_INT_MASK_CLR before REG_INT_ENA_CLR without
clearing stale INT_STAT flags also briefly exposes stale interrupts;
programming and clearing the interrupt registers before setting
REG_CONF_ENA avoids both.

[ ... ]

> +	case CAN_MODE_START:
> +		napi_synchronize(&priv->napi);
> +
> +		scoped_guard(spinlock_irqsave, &priv->tx_lock)
> +			loongson_canfd_reset(ndev);
> +
> +		ret =3D loongson_canfd_chip_start(ndev);

[Severity: Medium]
Can napi_synchronize() return while loongson_canfd_rx_napi_done() is still
accessing the hardware or rescheduling NAPI?

CPU0                                 CPU1
loongson_canfd_do_set_mode()         loongson_canfd_rx_napi_done()
  napi_synchronize(&priv->napi)        napi_complete_done()
                                         [clears NAPI_STATE_SCHED]
  loongson_canfd_reset()
    write REG_MODE_RST                 write LOONGSON_CANFD_INT_MASK
                                       loongson_canfd_rx_is_empty_fifo()
                                       napi_schedule(napi)  <-- races reset
  loongson_canfd_chip_start()

napi_synchronize() only waits while NAPI_STATE_SCHED is set (and is a
barrier() on !CONFIG_SMP), so it does not serialize against the INT_MASK
write, RX_STAT check, and conditional napi_schedule() after
napi_complete_done().  Wrapping the reset and chip start in
napi_disable()/napi_enable() prevents concurrent NAPI polling and MMIO
access.

[ ... ]

> +	if (cf->can_id & CAN_RTR_FLAG)
> +		frame_hdr0 |=3D REG_FRAME_META0_RTR;
> +
> +	if (isfdf) {
> +		frame_hdr1 =3D REG_FRAME_META1_FDF;
> +		if (cf->flags & CANFD_BRS)
> +			frame_hdr1 |=3D REG_FRAME_META1_BRS;
> +		frame_hdr1 |=3D FIELD_PREP(REG_FRAME_META1_DLC,
> +					 can_fd_len2dlc(cf->len));
> +	} else {
> +		/*
> +		 * Classic CAN: can_get_cc_dlc() honours CC_LEN8_DLC so
> +		 * len8_dlc can request DLC 9..15 for len =3D=3D 8.
> +		 */
> +		struct can_frame *ccf =3D (struct can_frame *)cf;
> +
> +		frame_hdr1 |=3D FIELD_PREP(REG_FRAME_META1_DLC,
> +					 can_get_cc_dlc(ccf, priv->can.ctrlmode));
> +	}
> +
> +	ret =3D regmap_write(priv->regmap, LOONGSON_CANFD_TX_SEL, buf);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_write(priv->regmap,
> +			   LOONGSON_CANFD_TX_DATA_1 + LOONGSON_CANFD_FRAME_META0,
> +			   frame_hdr0);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_write(priv->regmap,
> +			   LOONGSON_CANFD_TX_DATA_1 + LOONGSON_CANFD_FRAME_META1,
> +			   frame_hdr1);
> +	if (ret)
> +		return ret;
> +
> +	/* RTR frames carry no payload */
> +	if (cf->can_id & CAN_RTR_FLAG)
> +		return 0;

[Severity: Medium]
Can a CAN-FD frame with CAN_RTR_FLAG set program an invalid header and skip
writing the TX payload?

can_is_canfd_skb() does not reject CAN_RTR_FLAG on CAN-FD frames, so
loongson_canfd_insert_frame() combines REG_FRAME_META1_FDF with
REG_FRAME_META0_RTR and returns before writing payload words (leaving stale
data from a prior frame in the TX buffer), while loongson_canfd_start_xmit()
zeroes priv->tx_len[buf_id].  The cast to struct can_frame * also
unnecessarily drops const from cf, and the local u8 buf[] array below
shadows the buf parameter.

> +
> +	for (unsigned int i =3D 0; i < cf->len; i +=3D LOONGSON_CANFD_DW_BYTE) {
> +		unsigned int remain =3D cf->len - i;
> +		u32 word;
> +
> +		if (remain >=3D LOONGSON_CANFD_DW_BYTE) {
> +			word =3D get_unaligned_le32(cf->data + i);
> +		} else {
> +			u8 buf[LOONGSON_CANFD_DW_BYTE] =3D { 0 };
> +
> +			memcpy(buf, cf->data + i, remain);
> +			word =3D get_unaligned_le32(buf);
> +		}
> +
> +		ret =3D regmap_write(priv->regmap,
> +				   LOONGSON_CANFD_TX_DATA_1 +
> +				   LOONGSON_CANFD_FRAME_DB_1 + i,
> +				   word);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does this payload loop transmit stale TX buffer bytes for non-canonical
CAN-FD lengths?

can_is_canfd_skb() accepts any cf->len up to 64, while can_fd_len2dlc()
rounds lengths such as 25, 33, or 49 up to 32, 48, or 64 wire bytes.
Because the loop stops at cf->len, up to 12 trailing bytes from a previous
frame in the same TX buffer slot are sent on the wire instead of zero
padding; zero-filling up to canfd_sanitize_len(cf->len) avoids this.

[ ... ]

> +static void loongson_canfd_rx_note_bad(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +	u32 guard =3D LOONGSON_CANFD_RXBUF_WORDS;
> +	u32 data;
> +
> +	ndev->stats.rx_dropped++;
> +
> +	while (guard-- && !loongson_canfd_rx_is_empty_fifo(priv))
> +		regmap_read(priv->regmap, LOONGSON_CANFD_RX_DATA, &data);
> +}

[Severity: Medium]
Should the FIFO drain bound use the 80-byte hardware FIFO depth instead of
LOONGSON_CANFD_RXBUF_WORDS?

LOONGSON_CANFD_RXBUF_WORDS is 8192 (the 32 KiB DMA ring size), and
loongson_canfd_rx_one_frame_fifo() charges the entire drain as 1 unit of
NAPI quota.  If RX_STAT stays non-empty or the stream stays desynchronized,
one NAPI poll can execute tens of thousands of regmap MMIO reads in softirq,
causing latency stalls and dropping newly arriving frames.

[ ... ]

> +	netdev_info(ndev, "state changes from %s to %s\n",
> +		    can_get_state_str(old_state), can_get_state_str(new_state));

[Severity: Medium]
Can this unratelimited netdev_info() stall hardirq and TX submission on a
noisy bus?

All callers invoke loongson_canfd_report_state_change() under
spin_lock_irqsave(&priv->tx_lock) from hardirq or NAPI context, so error
counters oscillating across warning or passive thresholds can flood the
console with IRQs disabled.  can_change_state() already logs state
transitions at netdev_dbg() level.

> +
> +	skb =3D alloc_can_err_skb(ndev, &cf);
> +
> +	tx_state =3D loongson_canfd_bec_to_state(new_state, bec->txerr);
> +	rx_state =3D loongson_canfd_bec_to_state(new_state, bec->rxerr);
> +
> +	/* Updates priv->can.state, can_stats, and populates cf even if skb is =
NULL */
> +	can_change_state(ndev, cf, tx_state, rx_state);

[Severity: Medium]
Can the separate ERC read in callers disagree with new_state and cause
can_change_state() to abort?

Callers read FSTAT, ERL, and ERC in loongson_canfd_get_fault_state() and
then read ERC again in loongson_canfd_get_bec(), while
loongson_canfd_bec_to_state() uses hardcoded thresholds instead of
REG_ERL_EW.  If the counters change between reads or REG_ERL_EW differs from
96, max(tx_state, rx_state) can equal old_state, causing can_change_state()
to warn and return early while loongson_canfd_report_state_change() still
emits an inconsistent error frame.

> +
> +	if (new_state =3D=3D CAN_STATE_BUS_OFF) {
> +		netif_stop_queue(ndev);
> +		loongson_canfd_chip_stop(ndev);
> +		can_bus_off(ndev);
> +	} else {

[Severity: High]
Does loongson_canfd_chip_stop() overwrite CAN_STATE_BUS_OFF with
CAN_STATE_STOPPED here?

can_change_state() sets priv->can.state to CAN_STATE_BUS_OFF, and
loongson_canfd_chip_stop() immediately sets it to CAN_STATE_STOPPED before
can_bus_off() runs.  As a result, IFLA_CAN_STATE reports STOPPED while the
interface is up in bus-off and manual recovery via can_restart_now() always
fails with -EBUSY.

[ ... ]

> +	enum can_state cur =3D READ_ONCE(priv->can.state);
> +	struct can_berr_counter bec;
> +	enum can_state hw_state;
> +
> +	if (cur !=3D CAN_STATE_ERROR_WARNING && cur !=3D CAN_STATE_ERROR_PASSIV=
E)
> +		return;
> +
> +	guard(spinlock_irqsave)(&priv->tx_lock);
> +
> +	hw_state =3D loongson_canfd_get_fault_state(ndev);
> +	if (hw_state < priv->can.state) {
> +		loongson_canfd_get_bec(priv, &bec);
> +		loongson_canfd_report_state_change(ndev, hw_state, &bec);
> +	}

[Severity: Medium]
Can priv->can.state change before tx_lock is acquired and make
hw_state < priv->can.state re-trigger bus-off?

CPU0 (NAPI)                           CPU1 (hardirq)
loongson_canfd_update_state_after_rxtx()
  cur =3D READ_ONCE(priv->can.state)
  [sees ERROR_PASSIVE]
                                      loongson_canfd_err_interrupt()
                                        lock(&priv->tx_lock)
                                        report_state_change(BUS_OFF)
                                          chip_stop() [state =3D STOPPED (4=
)]
                                        unlock(&priv->tx_lock)
  lock(&priv->tx_lock)
  hw_state =3D get_fault_state()
  [returns BUS_OFF (3)]
  if (hw_state < priv->can.state)     <-- 3 < 4, re-enters bus-off
    report_state_change(BUS_OFF)

Re-checking that priv->can.state is still ERROR_WARNING or ERROR_PASSIVE
after acquiring priv->tx_lock prevents duplicate bus-off reporting or
corrupting state during restart.  Also, READ_ONCE(priv->can.state) is
paired with plain stores in chip_start() and chip_stop().

[ ... ]

> +	if (!can_complete)
> +		return;
> +
> +	/*
> +	 * Flush any RX overrun latched while DOI was masked during NAPI.
> +	 * DOR is sticky and the handler is idempotent.
> +	 */
> +	loongson_canfd_rx_overrun_event(ndev);

[Severity: Medium]
Does skipping loongson_canfd_rx_overrun_event() when quota is exhausted
starve RX overrun reporting, and does it violate the NAPI budget when it
runs?

Under a sustained RX flood where NAPI keeps hitting quota, can_complete
stays false so REG_STAT_DOR is never cleared and overflow errors are
suppressed until the FIFO drains.  When can_complete is true,
loongson_canfd_rx_overrun_event() passes an error skb to
netif_receive_skb() without counting it toward work_done.

[ ... ]

> +	/* Quiescent: unmask RBNEI for the next empty -> non-empty edge */
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK,
> +		     FIELD_PREP(REG_INT_MASK_CLR, REG_INT_STAT_RBNEI));

[Severity: Medium]
Is REG_INT_STAT_DOI ever unmasked after the first RX overrun?

loongson_canfd_interrupt() masks REG_INT_STAT_DOI when deferring overrun
handling to NAPI, but loongson_canfd_rx_napi_done() only clears the mask
bit for REG_INT_STAT_RBNEI.  After the first FIFO overflow, DOI remains
permanently masked until a full chip restart.

[ ... ]

> +static void loongson_canfd_report_bus_error(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +	struct net_device_stats *stats =3D &ndev->stats;
> +	struct can_frame *cf;
> +	struct sk_buff *skb;
> +
> +	priv->can.can_stats.bus_error++;
> +	stats->rx_errors++;

[Severity: Medium]
Can unlocked updates to ndev->stats.rx_errors and ndev->stats.tx_dropped
race across hardirq and softirq contexts?

loongson_canfd_report_bus_error() increments stats->rx_errors from hardirq
with no lock held while loongson_canfd_rx_overrun_event() increments it
from NAPI softirq.  Likewise, can_dev_dropped_skb() in
loongson_canfd_start_xmit() increments tx_dropped outside priv->tx_lock
while loongson_canfd_tx_interrupt() updates it under priv->tx_lock from
hardirq; using DEV_STATS_INC() avoids lost increments.

[ ... ]

> +	if (isr & (REG_INT_STAT_FCSI | REG_INT_STAT_EWLI)) {
> +		enum can_state state;
> +
> +		guard(spinlock_irqsave)(&priv->tx_lock);
> +
> +		state =3D loongson_canfd_get_fault_state(ndev);
> +		loongson_canfd_get_bec(priv, &bec);
> +
> +		/*
> +		 * FCSI is latched on reset -> Error Active, but that is
> +		 * not a protocol-visible transition: filter it out.
> +		 */
> +		if (priv->can.state !=3D state)
> +			loongson_canfd_report_state_change(ndev, state, &bec);
> +	}

[Severity: Medium]
Can an in-flight error interrupt overwrite CAN_STATE_STOPPED during
loongson_canfd_close()?

CPU0                                  CPU1 (hardirq)
loongson_canfd_close()                loongson_canfd_err_interrupt()
  loongson_canfd_chip_stop()
    priv->can.state =3D STOPPED
    [without priv->tx_lock]
                                        lock(&priv->tx_lock)
                                        state =3D get_fault_state()
                                        if (priv->can.state !=3D state)
                                          report_state_change()  <-- overwr=
ites
                                        unlock(&priv->tx_lock)
  free_irq(ndev->irq, ndev)

Because loongson_canfd_close() calls loongson_canfd_chip_stop() unlocked
before free_irq() and loongson_canfd_err_interrupt() does not check for
CAN_STATE_STOPPED under priv->tx_lock, a racing IRQ can leave
priv->can.state in a running state after close completes.

[ ... ]

> +	regmap_read(priv->regmap, LOONGSON_CANFD_TX_STAT, &tx_stat);
> +
> +	for (unsigned int buf_id =3D 0; buf_id < LOONGSON_CANFD_TXBUF_NUM; buf_=
id++) {
> +		sts =3D loongson_canfd_get_txbuf_sts(priv, buf_id);

[Severity: Low]
Are the repeated LOONGSON_CANFD_TX_STAT reads in the TX hot path necessary?

tx_stat already contains all 8 BS fields, so calling
loongson_canfd_get_txbuf_sts() inside the loop issues 8 extra regmap_read()
MMIO accesses and regmap spinlock cycles with IRQs disabled.  Similarly,
loongson_canfd_start_xmit() calls loongson_canfd_txbuf_freed() right before
loongson_canfd_find_free_txbuf(), and loongson_canfd_insert_frame() re-reads
TX_STAT twice more in loongson_canfd_txbuf_is_writable() under the same
tx_lock.

[ ... ]

> +		imask =3D isr & REG_INT_STAT_ERRORI;
> +		if (imask) {
> +			loongson_canfd_irq_mask_ack(priv, imask);
> +			loongson_canfd_err_interrupt(ndev, isr);
> +
> +			if (!loongson_canfd_enabled(priv))
> +				return IRQ_HANDLED;
> +
> +			regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK,
> +				     FIELD_PREP(REG_INT_MASK_CLR, imask));
> +		}

[Severity: Medium]
Can stale INT_STAT bits left by Bus-Off be handled later on a shared IRQ
line?

When FCSI (Bus-Off) and TXBHCI or RBNEI/DOI are latched together,
loongson_canfd_chip_stop() disables interrupts without clearing
LOONGSON_CANFD_INT_STAT, and this early return leaves the co-pending bits
set.  Because the ISR is registered with IRQF_SHARED and does not check
loongson_canfd_enabled() at entry, a later interrupt from another device on
the same line will process those stale bits, waking the TX queue or
scheduling NAPI and unmasking interrupts on a stopped controller.

[ ... ]

> +	guard(spinlock_irqsave)(&priv->tx_lock);
> +
> +	if (unlikely(!loongson_canfd_txbuf_freed(priv))) {
> +		netif_stop_queue(ndev);
> +		netdev_dbg(ndev, "No free TX buffer while queue was awake!\n");
> +		return NETDEV_TX_BUSY;
> +	}
> +
> +	buf_id =3D loongson_canfd_find_free_txbuf(priv);
> +	if (buf_id < 0) {
> +		netif_stop_queue(ndev);
> +		netdev_dbg(ndev, "No writable TX buffer, stopping queue\n");
> +		return NETDEV_TX_BUSY;
> +	}
> +
> +	ret =3D loongson_canfd_insert_frame(priv, cf, buf_id, can_is_canfd_skb(=
skb));
> +	if (ret) {
> +		netdev_err(ndev, "Failed to insert frame into TX buffer: %d\n", ret);
> +		dev_kfree_skb_any(skb);
> +		ndev->stats.tx_dropped++;
> +		return NETDEV_TX_OK;
> +	}
> +
> +	priv->tx_len[buf_id] =3D (cf->can_id & CAN_RTR_FLAG) ? 0 : cf->len;
> +	can_put_echo_skb(skb, ndev, buf_id, 0);
> +
> +	ret =3D loongson_canfd_set_txbuf_cmd(ndev, TXT_CMD_ADD, buf_id);

[Severity: Medium]
Can an in-flight start_xmit() queue a frame into a stopped Bus-Off
controller and race with can_flush_echo_skb()?

CPU0 (TX)                             CPU1 (hardirq / kworker)
loongson_canfd_start_xmit()
  [spinning on priv->tx_lock]         report_state_change(BUS_OFF)
                                        lock(&priv->tx_lock)
                                        netif_stop_queue(ndev)
                                        loongson_canfd_chip_stop(ndev)
                                        can_bus_off(ndev)
                                        unlock(&priv->tx_lock)
  lock(&priv->tx_lock)
  loongson_canfd_insert_frame()       can_restart()
  can_put_echo_skb()                    can_flush_echo_skb()  <-- races ech=
o_skb
  TXT_CMD_ADD  <-- sent while stopped

netif_stop_queue() does not wait for a caller already entering
start_xmit(), and start_xmit() never checks priv->can.state or
loongson_canfd_enabled() after acquiring priv->tx_lock.  This strands the
echo_skb on a disabled controller or races with unlocked
can_flush_echo_skb() during bus-off restart.

[ ... ]

> +	loongson_canfd_chip_stop(ndev);
> +	free_irq(ndev->irq, ndev);
> +
> +	cancel_delayed_work_sync(&priv->can.restart_work);

[Severity: Medium]
Can a racing restart_work re-enable the controller and interrupts after
loongson_canfd_chip_stop() and free_irq()?

CPU0                                  CPU1 (kworker)
loongson_canfd_close()
  loongson_canfd_chip_stop(ndev)
  free_irq(ndev->irq, ndev)
                                      can_restart_work()
                                        loongson_canfd_do_set_mode(START)
                                          chip_start()  <-- re-enables chip=
/IRQs
                                          netif_wake_queue(ndev)
  cancel_delayed_work_sync(...)

Because restart_work is cancelled only after stopping the chip and freeing
the IRQ, and chip_stop() is not called again afterward, the controller and
its interrupts can stay active on a closed device or even after
free_candev() during remove.

> +	napi_disable(&priv->napi);
> +
> +	close_candev(ndev);

[Severity: Medium]
Can cancelling restart_work before napi_disable() deadlock close_candev()
against napi_synchronize()?

CPU0                                  CPU1 (NAPI / kworker)
loongson_canfd_close()
  chip_stop() [state =3D STOPPED (4)]
  cancel_delayed_work_sync(...)
                                      update_state_after_rxtx()
                                        hw_state (BUS_OFF=3D3) < STOPPED (4)
                                        can_bus_off() -> schedule restart_w=
ork
  napi_disable(&priv->napi)
    [leaves NAPIF_STATE_SCHED set]
                                      can_restart_work()
                                        do_set_mode(CAN_MODE_START)
                                          napi_synchronize()  <-- spins for=
ever
  close_candev(ndev)
    cancel_delayed_work_sync(...)  <-- blocks forever under rtnl_lock

Because napi_disable() leaves NAPIF_STATE_SCHED permanently set, any
restart_work scheduled by NAPI before napi_disable() completes will spin
forever in napi_synchronize() while close_candev() waits for it under
rtnl_lock.

[ ... ]

> +	ret =3D device_property_read_u32(dev, "clock-frequency", &clk_rate);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Missing clock-frequency property");

[ ... ]

> +	ret =3D register_candev(ndev);
> +	if (ret) {
> +		dev_err(dev, "register_candev failed with %d", ret);
> +		goto err_candev_free;
> +	}

[Severity: Medium]
Should probe() reject a zero clock-frequency and reset the controller before
register_candev()?

If firmware or kexec leaves REG_CONF_ENA set, pre-open netlink CAN-FD setup
writes LOONGSON_CANFD_BTR_FD and then fails with -EBUSY in
loongson_canfd_set_secondary_sample_point() before open() ever resets the
chip.  A zero clock-frequency is also accepted and registers an unusable
device whose bit-timing calculations all fail with -EINVAL, and
LOONGSON_CANFD_ID is defined but never verified in probe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798439360.gi=
t.zhoubinbin@loongson.cn?part=3D1
