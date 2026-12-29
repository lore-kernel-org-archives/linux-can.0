Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583455;
	b=bH8xzfEd4EdQ9hBE3zPpQk0jEvmMM6gvQLzQWsW2KBuZKwHSd4eLgz4yLOvQC4VkdHPe
	 K06/i7NumHSlb3exkHuYgHmpr3geBUeA3fL9X40jr8F1N0TT+Zr90byykV++ebF7t8gvp
	 TftE5tGN+ciIdVAWmshzjaY62E8pReQCfjLp2C7gfcU555R3aPJ6F8u7qQUy5q1wVVvsG
	 FeE7Af/uBSKEw6ZC6tI8/Lzo+fLH2I8eqNUJ6Kc35DNiMa+eHlLg97vqqFTjZb22TuY6n
	 QtB/PyyvoJcqQu0/3AfGWAdbMaVW/+2bx+T1z9R0Zn7pX0unBXmsq6lJX6RgnTzWKMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583455;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tj03dzCRFCh8M7dSi1C7PJw09CsBSufqMNLnjSheDj4=;
	b=QTBIL6zqucBkGG1leJlm4f0L2jbar4kHiOOePAcuQGY2o/wDf/f81s/fczRdvMAy3Due
	 wciuAb3GglbpLUN/HFuX6gvXjBmhfY5PtZfEe5uIDpy0u5uLgWekb/Q0K6jbB6H+qBWC4
	 WhL9aMz6s/kVwWNR+nhBQj1XdEbzAGMbAYilNLceU72FLOruJVon9g+ONNvDwgQrkbCMO
	 IRbJxSbGqDuHm48qzAWrz3ZyG1ZoyNE3ss1DZR7bclpTxDFuLNiV/Gb80NxMfeiOBlNlj
	 pyxgLAU/4eRWc4ZnnSymGWuslhCuhOh7ccPl7wemxkDKKDUJLFIm7RrU90NNPUkh62Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OW6e8o6N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DDE606A69A;
	Tue, 29 Dec 2026 22:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OW6e8o6N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB981F000D9;
	Tue, 29 Dec 2026 22:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798583455;
	bh=tj03dzCRFCh8M7dSi1C7PJw09CsBSufqMNLnjSheDj4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OW6e8o6NWQGX/ShHLUtFtCLk2O+yXAPnPp+YNwK4Sf59vEOfHkRAWoKZKqE1Bbi3s
	 PiC7rSmGzw+mVCDCLlIlRf8nfgkw0Pvr2llOgUJkIJmXhwCr40qKrSTef581c807zf
	 cqdpIyXFwvsYMMY5JPRYpxx9EVqw6Sq1JZ02cGhR0kw84JL9SBrC+cb2SKtZdRNpWj
	 dAtV6T9JrVib5nLyQNHbdE2Nq9kSgFHqfKZK55UJqlo8mZv4u6ykJVsSOSS01m9C3l
	 58awCTjiRQIX1h8VMsLnQiJ5UL7jAthES14n3eiqzS5mnZQkPHPJXbTeAuZdkegZoA
	 GZiFAPRI7O8fA==
Subject: Re: [PATCH v10 1/3] can: Add Loongson CAN-FD controller driver
From: netdev-bot+sashiko@kernel.org
To: zhoubinbin@loongson.cn
Cc: zhoubb.aaron@gmail.com, chenhuacai@loongson.cn, mkl@pengutronix.de,
 mailhol@kernel.org, libingxiong@loongson.cn, chenhuacai@kernel.org,
 kernel@xen0n.name, loongarch@lists.linux.dev, linux-can@vger.kernel.org,
 jeffbai@aosc.io, kuba@kernel.org
Date: Tue, 29 Dec 2026 22:30:54 +0000
Message-ID: <179858345414.3130.4267053909722801021@kernel.org>
In-Reply-To: <b0903d70f606f8b7e97f48a6307827149c62fddd.1798439360.git.zhoubinbin@loongson.cn>
References: <b0903d70f606f8b7e97f48a6307827149c62fddd.1798439360.git.zhoubinbin@loongson.cn>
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

Thank you for your contribution! Sashiko AI review found 36 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 21 · Low: 12

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] On bus-off, loongson_canfd_report_state_change() records
  CAN_STATE_BUS_OFF through can_change_state() and then calls…
- [High] loongson_canfd_insert_frame() programs a CAN FD DLC rounded up
  from cf->len, but writes payload words only up to cf->len.
- [High] loongson_canfd_close() stops the controller and frees the IRQ
  before cancelling priv->can.restart_work.
- [Medium] loongson_canfd_interrupt() masks and acknowledges the RX
  overrun interrupt (DOI) and defers it to NAPI, but…
- [Medium] loongson_canfd_apply_ctrlmode() maps CAN_CTRLMODE_PRESUME_ACK
  to REG_MODE_ACF ('No ACK Mode') instead of REG_MODE_STM ('Self-Test…
- [Medium] loongson_canfd_report_state_change() decides a transition from
  new_state (derived from FSTAT and ERL) but passes can_change_state() a…
- [Medium] ndev->stats.rx_errors is incremented without a common lock
  from hardirq context in loongson_canfd_report_bus_error() and from…
- [Medium] loongson_canfd_insert_frame() accepts a CAN FD frame with
  CAN_RTR_FLAG set in can_id.
- [Medium] loongson_canfd_interrupt() loops until the raw INT_STAT value
  is zero but acknowledges only ERRORI, RBNEI, TXBHCI and DOI.
- [Medium] loongson_canfd_update_state_after_rxtx() checks for WARNING or
  PASSIVE before taking tx_lock, then under the lock tests only…
- [Medium] loongson_canfd_interrupt() masks and acknowledges FCSI/EWLI
  and TXBHCI, samples hardware state once, then unmasks without re-…
- [Medium] loongson_canfd_rx_napi_done() reconciles a recovered fault
  state only when a poll both completes and processed frames.
- [Medium] loongson_canfd_interrupt() can loop up to 10000 times in
  hardirq context while INT_STAT is non-zero, then disables all…
- [Medium] On bus-off, loongson_canfd_interrupt() returns without
  acknowledging TXBHCI or RBNEI bits from the same snapshot, and the…
- [Medium] loongson_canfd_close() calls loongson_canfd_chip_stop()
  without tx_lock while the IRQ handler and NAPI are still active.
- [Medium] loongson_canfd_start_xmit() does not re-check the controller
  state after taking tx_lock.
- [Medium] loongson_canfd_start_xmit() calls can_dev_dropped_skb() before
  taking tx_lock.
- [Medium] loongson_canfd_report_state_change() calls netdev_info()
  without rate limiting on every CAN state transition, with tx_lock held…
- [Medium] loongson_canfd_chip_start() sets CONF.ENA before programming
  INT_MASK and INT_ENA and does not re-check the RX FIFO afterwards.
- [Medium] loongson_canfd_find_free_txbuf() always picks the lowest free
  TX buffer, and loongson_canfd_start_xmit() issues the add command…
- [Medium] can: loongson_canfd: oversized FIFO drain in
  loongson_canfd_rx_note_bad()
- [Medium] can: loongson_canfd: probe() skips chip reset and zero clock-
  frequency check
- [Medium] can: loongson_canfd: napi_synchronize() in do_set_mode() races
  with NAPI
- [Medium] can: loongson_canfd: NAPI starves RX overrun and misses error
  skb budget
- [Low] At this commit the CAN_LOONGSON_CANFD help text advertises
  'hardware timestamping, and optional RX DMA transfers', and kernel-doc…
- [Low] drivers/net/can/loongson_canfd.c carries unused or unreachable
  code.
- [Low] The commit message claims 'full error reporting', but
  loongson_canfd_report_bus_error() and loongson_canfd_report_arb_lost()…
- [Low] The commit message and Kconfig claim support for the Loongson-2K
  series, but loongson_canfd_driver binds only through ACPI HID LOON0015.
- [Low] Two comments in drivers/net/can/loongson_canfd.c misstate core
  helper behaviour.
- [Low] loongson_canfd_chip_start() calls
  loongson_canfd_set_data_bittiming() even in Classical CAN mode.
- [Low] loongson_canfd_bit_timing limits the nominal brp_max to 15,
  although REG_BTR_BRP is an 8-bit field.
- [Low] The kernel-doc for loongson_canfd_txbuf_freed() says a buffer is
  free when its BRP bit is not pending.
- [Low] The dev_err_probe() and dev_err() messages in
  loongson_canfd_probe() have no trailing newline.
- [Low] loongson_canfd_set_btr() redistributes PROP and PHASE_SEG1 to fit
  the hardware fields but only in local variables.
- [Low] loongson_canfd_tx_interrupt() counts a TX_BS_FAIL completion
  (retry limit exceeded) only in tx_dropped and never in tx_errors.
- [Low] can: loongson_canfd: redundant TX_STAT MMIO reads in TX submit
  and IRQ

--

can: Add Loongson CAN-FD controller driver

This adds a SocketCAN driver for the CAN-FD controller found in Loongson-2K
SoCs, supporting Classic CAN and CAN FD (ISO and non-ISO). It implements
NAPI-based RX, eight TX buffers with echo handling, automatic TDC, and error
and state reporting. The device is matched through ACPI.

> The driver implements NAPI-based RX polling, TX echo handling, and full
> error reporting (warning, passive, bus-off, arbitration lost, and bus
> errors), along with loopback, listen-only, and one-shot modes.

[Severity: Low]
Is "full error reporting" accurate for bus errors and arbitration loss?

In drivers/net/can/loongson_canfd.c, loongson_canfd_err_interrupt() reads
the ERR_CAPT and ALC capture registers, but only uses them in a rate-limited
log line. The error frames always carry unspecified details:

loongson_canfd_report_bus_error():
	cf->data[2] = CAN_ERR_PROT_UNSPEC;
	cf->data[3] = CAN_ERR_PROT_LOC_UNSPEC;

loongson_canfd_report_arb_lost():
	cf->data[0] = CAN_ERR_LOSTARB_UNSPEC;

Both events are also only enabled with CAN_CTRLMODE_BERR_REPORTING, which the
message does not mention. Could the captured type and position be passed on in
the error frames, or the commit message be adjusted?

> diff --git a/drivers/net/can/Kconfig b/drivers/net/can/Kconfig
> index a8fad6fe53020..b4aedd9442b3d 100644
> --- a/drivers/net/can/Kconfig
> +++ b/drivers/net/can/Kconfig
> @@ -186,6 +186,21 @@ config CAN_KVASER_PCIEFD

[ ... ]

> +	  This driver supports both Classic CAN (CAN 2.0A/B) and CAN-FD
> +	  protocols with bit rate switching (BRS), hardware timestamping,
> +	  and optional RX DMA transfers.

[Severity: Low]
This isn't a runtime bug, but should the CAN_LOONGSON_CANFD help text in
drivers/net/can/Kconfig mention hardware timestamping and RX DMA in this
patch?

At this commit loongson_canfd_ethtool_ops only has ethtool_op_get_ts_info,
and there is no DMA code. The kernel-doc in loongson_canfd.c is ahead of the
code in the same way:

  - loongson_canfd_hdr_plausible() mentions a "DMA resync probe"
  - loongson_canfd_tx_interrupt() mentions an "optional HW TX timestamp"

The text becomes accurate later in the series, with "can: loongson_canfd: Add
hardware timestamping support" and "can: loongson_canfd: Add RXDMA support".
Could these parts move into those patches?

> diff --git a/drivers/net/can/loongson_canfd.c b/drivers/net/can/loongson_canfd.c
> new file mode 100644
> index 0000000000000..7a19a66744acd
> --- /dev/null
> +++ b/drivers/net/can/loongson_canfd.c
> @@ -0,0 +1,2192 @@

[ ... ]

> +#define DEV_NAME			"loongson_canfd"
> +#define LOONGSON_CANFD_ID		0xBABE

[Severity: Low]
Is LOONGSON_CANFD_ID meant to be checked somewhere? loongson_canfd_probe() in
loongson_canfd.c never compares it with the LOONGSON_CANFD_DEVICE_ID
register, and it is still unused at the end of the series.

Two other pieces look unused at this commit:

  - The CAN_CTRLMODE_TDC_MANUAL branch in
    loongson_canfd_set_secondary_sample_point() cannot be reached, because
    ctrlmode_supported only has CAN_CTRLMODE_TDC_AUTO. The branch also
    ignores tdc.tdcv.

  - priv->mem_res is stored in loongson_canfd_probe() but never read. The
    later RXDMA patch does use it.

[ ... ]

> +static const struct can_bittiming_const loongson_canfd_bit_timing = {
> +	.name		= DEV_NAME,
> +	.tseg1_min	= 2,
> +	.tseg1_max	= 190,
> +	.tseg2_min	= 2,
> +	.tseg2_max	= 63,
> +	.sjw_max	= 31,
> +	.brp_min	= 1,
> +	.brp_max	= 15,

[Severity: Low]
Is the nominal brp_max of 15 in loongson_canfd_bit_timing intentional?

REG_BTR_BRP is GENMASK(26, 19), an 8-bit field, and
loongson_canfd_bit_timing_data uses 255 for the data-phase field of the same
size.

With at most 254 time quanta per bit, a limit of 15 puts the lowest nominal
bitrate at about 26 kbit/s for a 100 MHz clock, and can_calc_bittiming()
would reject anything lower. If this is a hardware limit, could a comment say
so?

> +	.brp_inc	= 1,
> +};

[ ... ]

> +static int loongson_canfd_set_btr(struct net_device *ndev,
> +				  struct can_bittiming *bt, bool nominal)
> +{

[ ... ]

> +	/* PROP is 7 bits but PH1 only 6; move the excess into PROP */
> +	if (phase1 > ph1_max) {
> +		prop += phase1 - ph1_max;
> +		phase1 = ph1_max;
> +	}

[Severity: Low]
Should loongson_canfd_set_btr() in loongson_canfd.c write the adjusted values
back to bt->prop_seg and bt->phase_seg1?

When phase_seg1 is above 63, for example an 80/80 split, the hardware is
programmed with 97/63. priv->can.bittiming still holds 80/80, and
can_fill_info() reports that to user space. The sum, bitrate and sample point
remain correct.

ctucan_set_btr() does the same redistribution and stores the result:

	bt->prop_seg = prop_seg;
	bt->phase_seg1 = phase_seg1;

[ ... ]

> +static void loongson_canfd_apply_ctrlmode(struct loongson_canfd_priv *priv)
> +{

[ ... ]

> +	mode |= LOONGSON_CANFD_FIELD_IF(ctrlmode & CAN_CTRLMODE_PRESUME_ACK,
> +					REG_MODE_ACF);

[Severity: Medium]
Is REG_MODE_ACF the right bit for CAN_CTRLMODE_PRESUME_ACK in
loongson_canfd_apply_ctrlmode() (loongson_canfd.c)?

The uAPI describes this mode as "Ignore missing CAN ACKs", while the driver
describes ACF as "No ACK Mode" and STM as "Self-Test Mode".

The low MODE bits have the same names and positions as in the CTU CAN FD
core, where ctucan_set_mode() uses REG_MODE_STM for this ctrlmode. sja1000
also uses its self-test mode, MOD_STM.

If ACF has the same meaning here as in the CTU core, would "presume-ack on"
stop this node from acknowledging other nodes' frames, while its own
transmissions still fail when no ACK arrives? The patch doesn't document the
ACF semantics on this hardware, so could they be confirmed?

[ ... ]

> +static int loongson_canfd_chip_start(struct net_device *ndev)
> +{

[ ... ]

> +	/* Programs BTR_FD and SSP_CFG together */
> +	ret = loongson_canfd_set_data_bittiming(ndev);
> +	if (ret < 0)
> +		return ret;

[Severity: Low]
Should this call in loongson_canfd_chip_start() (loongson_canfd.c) depend on
CAN_CTRLMODE_FD?

When the interface is brought up without FD, fd.data_bittiming is zero,
either because it was never set or because can_ctrlmode_changelink() cleared
it. loongson_canfd_set_btr() only checks upper limits, so BTR_FD is written
with a BRP of 0 and zero-length segments. That is below the minimums in
loongson_canfd_bit_timing_data.

Does the controller ignore BTR_FD while MODE.FDE is clear? ctucanfd also
programs the data timing unconditionally, so this may be harmless.

[ ... ]

> +	priv->can.state = CAN_STATE_ERROR_ACTIVE;
> +
> +	regmap_update_bits(priv->regmap, LOONGSON_CANFD_CONF, REG_CONF_ENA,
> +			   REG_CONF_ENA);

[Severity: Medium]
Can RX stall if a frame arrives right after this enable in
loongson_canfd_chip_start() (loongson_canfd.c)?

The controller can receive from this point, but RBNEI is only armed by the
final INT_MASK and INT_ENA writes. This runs in preemptible process context,
so the gap can exceed a frame time on a busy bus.

The comment above this function describes RBNEI as firing on the empty to
non-empty edge. If that edge happens while RBNEI is still masked or disabled,
nothing would schedule NAPI until the FIFO overflows and DOI fires.

loongson_canfd_rx_napi_done() re-checks the FIFO after unmasking for this
kind of race, but chip_start() does not. Would it work to program the
interrupts before setting REG_CONF_ENA, as ctucanfd does?

> +
> +	/* Clear stale mask/ena bits left by disable_interrupts() */
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK, REG_INT_MASK_CLR);
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_ENA, REG_INT_ENA_CLR);
> +
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK, int_msk);
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_ENA, int_ena);

[Severity: Medium]
Could an unused source such as RXI latch in INT_STAT between the
REG_INT_MASK_CLR write and the int_msk write in loongson_canfd_chip_start()?

The controller is already enabled and every source is briefly unmasked.
INT_STAT is not cleared afterwards.

loongson_canfd_interrupt() in loongson_canfd.c only leaves its loop normally
when the raw status is zero:

	regmap_read(priv->regmap, LOONGSON_CANFD_INT_STAT, &isr);
	if (!isr) {

It acknowledges only the ERRORI sources, RBNEI, TXBHCI and DOI. A latched RXI
would never be cleared, so the next interrupt would loop
LOONGSON_CANFD_IRQ_LOOP_MAX times and then call
loongson_canfd_disable_interrupts(). RX and TX completion would stop until
ifdown/ifup.

This assumes a source that is unmasked but not enabled still latches in
INT_STAT, which the patch doesn't document. Later in the series only DMADI
gains an acknowledge.

Would it be safer to mask isr with the enabled sources, and to clear INT_STAT
before enabling the controller?

[ ... ]

> +static int loongson_canfd_find_free_txbuf(struct loongson_canfd_priv *priv)
> +{

[ ... ]

> +	for_each_clear_bit(i, &tx_brp, LOONGSON_CANFD_TXBUF_NUM) {
> +		u32 mask = 0x3 << (i * 2);
> +
> +		if (!(tx_bs & mask)) {
> +			if (priv->can.echo_skb[i])
> +				continue;
> +			return i;
> +		}
> +	}

[Severity: Medium]
How does the hardware choose between several pending TX buffers?

loongson_canfd_find_free_txbuf() in loongson_canfd.c always returns the
lowest free index, and loongson_canfd_start_xmit() issues TXT_CMD_ADD without
programming any order or priority.

If buffers 0-7 are queued, buffer 0 completes, and it is refilled while 1-7
are still pending, can the newer frame in buffer 0 be sent first? That would
reorder frames for protocols such as ISO-TP.

The CTU CAN FD documentation describes this problem, and ctucanfd rotates
TX_PRIORITY to emulate a FIFO. If REG_MODE_BUFM or the add command guarantees
request order, could a comment say so?

> +
> +	return -1;
> +}
> +
> +/**
> + * loongson_canfd_txbuf_freed() - Check if at least one TX buffer is free
> + * @priv: Driver private data
> + *
> + * Examines the TX buffer pending status (BRP bits). If any of the 8 buffers
> + * is not pending, it indicates a free buffer.

[Severity: Low]
This isn't a runtime bug, but the kernel-doc for loongson_canfd_txbuf_freed()
in loongson_canfd.c doesn't match the code. The function calls
loongson_canfd_find_free_txbuf(), which also requires the BS field to be idle
and priv->can.echo_skb[i] to be NULL.

It also makes the two back-to-back availability checks in
loongson_canfd_start_xmit() redundant. Could the comment be updated?

[ ... ]

> +static int loongson_canfd_insert_frame(struct loongson_canfd_priv *priv,
> +				       const struct canfd_frame *cf, u8 buf,
> +				       bool isfdf)
> +{

[ ... ]

> +	if (cf->can_id & CAN_RTR_FLAG)
> +		frame_hdr0 |= REG_FRAME_META0_RTR;

[Severity: Medium]
What happens in loongson_canfd_insert_frame() (loongson_canfd.c) when isfdf
is true and can_id has CAN_RTR_FLAG set?

can_dev_dropped_skb() doesn't check for this combination, so a CAN_RAW socket
can send it. The header then has FDF=1, RTR=1 and a non-zero DLC, and the
payload is skipped further down:

	/* RTR frames carry no payload */
	if (cf->can_id & CAN_RTR_FLAG)
		return 0;

At minimum the payload is silently dropped, and tx_len is recorded as 0. If
the controller ignores RTR for FD frames, would it send up to 64 bytes left
over in the TX buffer from earlier frames?

The driver rejects the same combination on receive in
loongson_canfd_hdr_plausible(). Should RTR be ignored here when isfdf is set?

> +
> +	if (isfdf) {
> +		frame_hdr1 = REG_FRAME_META1_FDF;
> +		if (cf->flags & CANFD_BRS)
> +			frame_hdr1 |= REG_FRAME_META1_BRS;
> +		frame_hdr1 |= FIELD_PREP(REG_FRAME_META1_DLC,
> +					 can_fd_len2dlc(cf->len));

[ ... ]

> +	for (unsigned int i = 0; i < cf->len; i += LOONGSON_CANFD_DW_BYTE) {
> +		unsigned int remain = cf->len - i;
> +		u32 word;

[Severity: High]
Can this loop in loongson_canfd_insert_frame() (loongson_canfd.c) leave stale
TX buffer words that are then sent on the bus?

The DLC is rounded up by can_fd_len2dlc(), but the loop stops at cf->len.
can_is_canfd_skb() accepts any length up to 64, so a CAN_RAW socket can send
len = 33:

	can_fd_len2dlc(33) = 14, which is 48 bytes on the wire
	the loop writes 36 bytes
	the last 3 words of the buffer are not written

The same applies to lengths 25-28, 33-44 and 49-60, with one to three words
left unwritten. Assuming the buffer RAM keeps its contents, those bytes come
from an earlier frame in that slot, possibly from another process.

Should the loop run up to can_fd_dlc2len(can_fd_len2dlc(cf->len)) for FD
frames and write zeroes past cf->len?

[ ... ]

> +static bool loongson_canfd_rx_overrun_event(struct net_device *ndev)
> +{

[ ... ]

> +	stats->rx_over_errors++;
> +	stats->rx_errors++;

[Severity: Medium]
Can this rx_errors increment race with the one in
loongson_canfd_report_bus_error()?

loongson_canfd_rx_overrun_event() in loongson_canfd.c runs in NAPI context
with interrupts enabled. With CAN_CTRLMODE_BERR_REPORTING set, a BEI
interrupt can increment the same counter from hardirq context, on this CPU or
another one. Neither path holds tx_lock for the increment, so an update can
be lost.

The comment about no concurrency with the ISR covers DOI, but not this shared
counter. Would DEV_STATS_INC() fit here?

[ ... ]

> +static void loongson_canfd_report_state_change(struct net_device *ndev,
> +					       enum can_state new_state,
> +					       const struct can_berr_counter *bec)
> +{

[ ... ]

> +	netdev_info(ndev, "state changes from %s to %s\n",
> +		    can_get_state_str(old_state), can_get_state_str(new_state));

[Severity: Medium]
Can this netdev_info() in loongson_canfd_report_state_change()
(loongson_canfd.c) flood the log?

It is not rate limited, and it runs with tx_lock held and interrupts
disabled. If a node on the bus keeps REC around the warning limit, a
corrupted frame gives an active to warning message, and the next good frame
gives warning to active through loongson_canfd_update_state_after_rxtx().
There is no hysteresis, so each pair of frames can print two lines.

can_change_state() already logs the transition with netdev_dbg(). Could this
one be dropped or put behind net_ratelimit()?

> +
> +	skb = alloc_can_err_skb(ndev, &cf);
> +
> +	tx_state = loongson_canfd_bec_to_state(new_state, bec->txerr);
> +	rx_state = loongson_canfd_bec_to_state(new_state, bec->rxerr);
> +
> +	/* Updates priv->can.state, can_stats, and populates cf even if skb is NULL */

[Severity: Low]
This isn't a runtime bug, but is this comment in
loongson_canfd_report_state_change() correct? If the skb allocation fails, cf
is NULL, and can_change_state() returns after updating the state and
statistics:

	if (!cf)
		return;

A comment in loongson_canfd_rx_deliver() (also loongson_canfd.c) looks
inaccurate too. It says the length clamp keeps "uninitialized skb bytes" from
being exposed, but alloc_can_skb() and alloc_canfd_skb() zero the frame with
skb_put_zero().

> +	can_change_state(ndev, cf, tx_state, rx_state);

[Severity: Medium]
Can max(tx_state, rx_state) differ from new_state here in
loongson_canfd_report_state_change() (loongson_canfd.c)?

new_state comes from loongson_canfd_get_fault_state(), which uses FSTAT, the
ERL warning limit and its own ERC read. tx_state and rx_state come from a
second ERC read, compared with the fixed 96 and 128 thresholds.

They can disagree if a counter crosses a threshold between the two reads, or
if FSTAT hits the default case and returns CAN_STATE_ERROR_PASSIVE with low
counters.

can_change_state() derives the state itself:

	enum can_state new_state = max(tx_state, rx_state);

	if (unlikely(new_state == priv->state)) {
		netdev_warn(dev, "%s: oops, state did not change", __func__);
		return;
	}

So priv->can.state could be set to a different state, or not updated at all,
while the code below still sends an error frame built from new_state. Could
both be derived from a single sample?

> +
> +	if (new_state == CAN_STATE_BUS_OFF) {
> +		netif_stop_queue(ndev);
> +		loongson_canfd_chip_stop(ndev);
> +		can_bus_off(ndev);

[Severity: High]
Does the loongson_canfd_chip_stop() call here break manual bus-off recovery?

can_change_state() has just recorded CAN_STATE_BUS_OFF, but
loongson_canfd_chip_stop() in loongson_canfd.c overwrites it:

	priv->can.state = CAN_STATE_STOPPED;

can_bus_off() doesn't restore it. can_restart_now() in
drivers/net/can/dev/dev.c then refuses the restart:

	if (priv->state != CAN_STATE_BUS_OFF)
		return -EBUSY;

With the default restart_ms of 0 no automatic restart is scheduled either, so
after any bus-off the interface looks unrecoverable without ifdown/ifup. User
space sees STOPPED instead of BUS-OFF, and pending echo skbs are held until
then.

Could the state assignment move out of loongson_canfd_chip_stop() and into
loongson_canfd_close()?

[ ... ]

> +static void loongson_canfd_update_state_after_rxtx(struct net_device *ndev)
> +{

[ ... ]

> +	if (cur != CAN_STATE_ERROR_WARNING && cur != CAN_STATE_ERROR_PASSIVE)
> +		return;
> +
> +	guard(spinlock_irqsave)(&priv->tx_lock);
> +
> +	hw_state = loongson_canfd_get_fault_state(ndev);
> +	if (hw_state < priv->can.state) {

[Severity: Medium]
Should loongson_canfd_update_state_after_rxtx() in loongson_canfd.c re-check
for warning or passive once tx_lock is held?

CAN_STATE_STOPPED is greater than every fault state, so this comparison is
always true on a stopped controller:

CPU A (NAPI)                       CPU B (bus-off interrupt)
cur is CAN_STATE_ERROR_WARNING
                                   takes tx_lock
                                   loongson_canfd_chip_stop()
                                     state = CAN_STATE_STOPPED
                                   releases tx_lock
takes tx_lock
hw_state is CAN_STATE_BUS_OFF,
  which is < CAN_STATE_STOPPED
loongson_canfd_report_state_change()

Would bus-off then be counted and reported twice? loongson_canfd_close() can
open the same window, which could leave a down interface reporting an active
state.

loongson_canfd_err_interrupt() has a similar gap, since it only tests
priv->can.state != state.

> +		loongson_canfd_get_bec(priv, &bec);
> +		loongson_canfd_report_state_change(ndev, hw_state, &bec);
> +	}
> +}

[ ... ]

> +static void loongson_canfd_rx_napi_done(struct napi_struct *napi,
> +					bool can_complete, int work_done)
> +{

[ ... ]

> +	if (!can_complete)
> +		return;

[ ... ]

> +	if (work_done > 0)
> +		loongson_canfd_update_state_after_rxtx(ndev);

[Severity: Medium]
Can loongson_canfd_rx_napi_done() in loongson_canfd.c miss a state recovery
when a burst ends exactly on the quota?

If the last frame is also the quota-th frame, can_complete stays false and
this function returns early. The next poll finds an empty FIFO, so
can_complete is true but work_done is 0, and the state check is skipped
again.

The comment above loongson_canfd_update_state_after_rxtx() says the hardware
raises no interrupt when counters decay. On a quiet bus, would SocketCAN keep
reporting ERROR-WARNING or ERROR-PASSIVE until more traffic arrives?

> +
> +	if (!napi_complete_done(napi, work_done))
> +		return;
> +
> +	/* Quiescent: unmask RBNEI for the next empty -> non-empty edge */
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK,
> +		     FIELD_PREP(REG_INT_MASK_CLR, REG_INT_STAT_RBNEI));

[Severity: Medium]
Should REG_INT_STAT_DOI be unmasked here in loongson_canfd_rx_napi_done()
(loongson_canfd.c) as well?

loongson_canfd_interrupt() masks DOI and hands it to NAPI:

	loongson_canfd_irq_mask_ack(priv, REG_INT_STAT_DOI);
	napi_schedule(&priv->napi);

Only RBNEI is re-armed here, so after the first overrun DOI looks masked
until loongson_canfd_chip_start() runs again. The overflow "safety net" from
the loongson_canfd_chip_start() comment would then work only once per ifup or
restart.

Later overruns are normally still reported, because each completed poll
checks the sticky DOR flag. The wake-up from DOI itself would be lost,
though.

[ ... ]

> +static void loongson_canfd_tx_interrupt(struct net_device *ndev)
> +{

[ ... ]

> +		case TX_BS_FAIL:
> +			regmap_read(priv->regmap, LOONGSON_CANFD_TX_FR_CNT, &tx_frame_cnt);
> +			netdev_dbg(ndev, "TX buffer in FAIL state, TX frame count: %d\n",
> +				   tx_frame_cnt);
> +			can_free_echo_skb(ndev, buf_id, NULL);
> +			stats->tx_dropped++;
> +			break;

[Severity: Low]
Should the TX_BS_FAIL case in loongson_canfd_tx_interrupt()
(loongson_canfd.c) also increment tx_errors?

In one-shot mode a failed attempt completes here and is only counted in
tx_dropped. if_link.h describes tx_errors as the "Total number of transmit
problems".

In-tree practice is mixed: sja1000 counts a failed one-shot transmission in
tx_errors, while ctucanfd counts it in tx_dropped.

[ ... ]

> +static irqreturn_t loongson_canfd_interrupt(int irq, void *dev_id)
> +{

[ ... ]

> +		imask = isr & REG_INT_STAT_ERRORI;
> +		if (imask) {
> +			loongson_canfd_irq_mask_ack(priv, imask);
> +			loongson_canfd_err_interrupt(ndev, isr);
> +
> +			if (!loongson_canfd_enabled(priv))
> +				return IRQ_HANDLED;

[Severity: Medium]
Can TXBHCI or RBNEI stay latched after this bus-off return in
loongson_canfd_interrupt() (loongson_canfd.c)?

If the same isr snapshot has both FCSI and TXBHCI, the function returns
without acknowledging TXBHCI. The handler stays registered with IRQF_SHARED,
and it doesn't check for a stopped controller before servicing TX.

If INT_STAT still shows latched bits after INT_ENA is cleared, which the
patch doesn't document, could another device's interrupt on the shared line
lead to this?

CPU A (restart work)               CPU B (shared interrupt)
can_restart()
  can_flush_echo_skb()             loongson_canfd_tx_interrupt()
    kfree_skb(echo_skb[i])           can_get_echo_skb() or
    echo_skb[i] = NULL               can_free_echo_skb() on slot i

can_flush_echo_skb() takes no lock and relies on the device being quiescent,
so the same echo skb could be freed twice.

Later in the series loongson_canfd_do_set_mode() disables interrupts first,
but that is after can_flush_echo_skb() has run, and INT_STAT is still not
cleared.

> +
> +			regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK,
> +				     FIELD_PREP(REG_INT_MASK_CLR, imask));
> +		}

[ ... ]

> +		if (isr & REG_INT_STAT_TXBHCI) {
> +			loongson_canfd_irq_mask_ack(priv, REG_INT_STAT_TXBHCI);
> +
> +			loongson_canfd_tx_interrupt(ndev);
> +			regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK,
> +				     FIELD_PREP(REG_INT_MASK_CLR, REG_INT_STAT_TXBHCI));
> +		}

[Severity: Medium]
Does INT_STAT still latch a source while it is masked in INT_MASK? If not,
can loongson_canfd_interrupt() in loongson_canfd.c lose events in both the
error and the TX branches?

For errors, FCSI and EWLI are masked and loongson_canfd_err_interrupt()
samples FSTAT once. If TEC reaches bus-off after that sample but before the
unmask, there would be no can_bus_off() and no restart, and the queue would
keep running.

For TX, loongson_canfd_tx_interrupt() makes a single pass over the buffers. A
slot that completes after being visited, but before the unmask, would keep
its echo skb until another frame completes.

The RX path re-checks its FIFO after unmasking RBNEI for this kind of race.
Would a similar re-check be needed here?

[ ... ]

> +	netdev_err(ndev, "Interrupt loop timeout, state: 0x%x\n", isr);

[ ... ]

> +	loongson_canfd_disable_interrupts(priv);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
How does the interface recover once this timeout path in
loongson_canfd_interrupt() (loongson_canfd.c) has disabled all interrupts?

The path doesn't change can.state, stop the queue, drop the carrier or
schedule a restart. The interface would look healthy while RX and TX
completion are dead, until ifdown/ifup.

Getting here needs INT_STAT to read non-zero for LOONGSON_CANFD_IRQ_LOOP_MAX
(10000) iterations in hardirq context. The clearest way is a latched bit that
no branch acknowledges. Bus traffic alone seems unlikely to sustain it at CAN
bit rates.

> +static netdev_tx_t loongson_canfd_start_xmit(struct sk_buff *skb, struct net_device *ndev)
> +{

[ ... ]

> +	if (can_dev_dropped_skb(ndev, skb))
> +		return NETDEV_TX_OK;

[Severity: Medium]
Can a tx_dropped update be lost here in loongson_canfd_start_xmit()
(loongson_canfd.c)?

When can_dev_dropped_skb() rejects a frame, it does a plain tx_dropped++
before tx_lock is taken. loongson_canfd_tx_interrupt() can increment the same
counter under tx_lock at the same time, for a buffer that completed with
TX_BS_FAIL or TX_BS_CANCEL.

> +
> +	guard(spinlock_irqsave)(&priv->tx_lock);
> +
> +	if (unlikely(!loongson_canfd_txbuf_freed(priv))) {

[Severity: Medium]
Should loongson_canfd_start_xmit() in loongson_canfd.c check the controller
state after taking tx_lock?

netif_stop_queue() doesn't wait for a transmit call that is already running:

CPU A                              CPU B (bus-off interrupt)
loongson_canfd_start_xmit()
  waits for tx_lock                holds tx_lock
                                   netif_stop_queue()
                                   loongson_canfd_chip_stop()
                                   can_bus_off()
                                   releases tx_lock
  finds a free buffer
  can_put_echo_skb()
  TXT_CMD_ADD

The frame is then queued on a stopped controller, and its echo skb is held
until restart or ifdown. It also breaks the quiescence that
can_flush_echo_skb() relies on during a restart.

[ ... ]

> +static int loongson_canfd_close(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +
> +	netif_stop_queue(ndev);
> +
> +	loongson_canfd_chip_stop(ndev);

[Severity: Medium]
Is it safe for loongson_canfd_close() in loongson_canfd.c to call
loongson_canfd_chip_stop() without tx_lock while the interrupt handler and
NAPI can still run?

If loongson_canfd_err_interrupt() has already sampled the fault state under
tx_lock, chip_stop() can write CAN_STATE_STOPPED, and can_change_state() then
overwrites it with the older state. free_irq() waits for the handler but
doesn't restore STOPPED, so a closed interface could report an active or
warning state until the next open.

An outstanding TX completion can also call netif_wake_queue() from
loongson_canfd_tx_interrupt() after the queue was stopped above.

> +	free_irq(ndev->irq, ndev);
> +
> +	cancel_delayed_work_sync(&priv->can.restart_work);

[Severity: High]
Can the bus-off restart work re-enable the controller after
loongson_canfd_close() (loongson_canfd.c) has stopped it?

With restart_ms set and a restart pending from bus-off:

CPU A (ifdown)                     CPU B (restart work)
loongson_canfd_chip_stop()
free_irq()
                                   can_restart()
                                     loongson_canfd_do_set_mode()
                                       loongson_canfd_chip_start()
                                         sets REG_CONF_ENA
                                         writes INT_ENA
cancel_delayed_work_sync()
  waits for the work to finish
napi_disable()
close_candev()

can_restart() doesn't check whether the interface is still up, and nothing
stops the hardware again after the cancel.

The controller would stay active on the bus with interrupts enabled and no
handler. As the line is requested with IRQF_SHARED, received traffic could
then cause unhandled interrupts and get the line disabled for other devices.
At the end of the series the same path also restarts RX DMA.

Could restart_work be cancelled before loongson_canfd_chip_stop(), in a way
that also keeps a late bus-off interrupt from scheduling it again?

> +	napi_disable(&priv->napi);
> +
> +	close_candev(ndev);
> +
> +	return 0;
> +}

[ ... ]

> +static int loongson_canfd_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	ret = device_property_read_u32(dev, "clock-frequency", &clk_rate);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Missing clock-frequency property");

[Severity: Low]
This is only cosmetic, but the dev_err_probe() and dev_err() messages in
loongson_canfd_probe() (loongson_canfd.c) are missing a trailing newline. The
later RXDMA patch adds more messages without one.

Two format specifiers also don't match their unsigned arguments:

  - loongson_canfd_tx_interrupt() prints the u32 tx_frame_cnt with %d
  - loongson_canfd_interrupt() prints the unsigned index i with %d in the
    "TX buf %d status" message

[ ... ]

> +static const struct acpi_device_id loongson_canfd_acpi_match[] = {
> +	{ .id = "LOON0015" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(acpi, loongson_canfd_acpi_match);

[Severity: Low]
Is ACPI-only support intended here? loongson_canfd_acpi_match in
loongson_canfd.c is the only match table, and there is no of_match_table or
devicetree binding.

The commit message and the Kconfig help text describe support for the
Loongson-2K series in general. The in-tree 2k0500, 2k1000 and 2k2000 board
files are devicetree based, so the driver can't bind on systems booted that
way.

loongson_canfd_probe() also fails without a "clock-frequency" property, which
isn't documented in the series. If ACPI-only is intended, could the commit
message and help text say so and mention the property?

[ ... ]

> @@ -0,0 +1,2192 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * LOONGSON CANFD controller driver
> + *
> + * Copyright (C) 2024-2026 Loongson Technology Corporation Limited
> + */
> +
> +#include <linux/acpi.h>
> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>
> +#include <linux/can/dev.h>
> +#include <linux/can/error.h>
> +#include <linux/cleanup.h>
> +#include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/interrupt.h>
> +#include <linux/module.h>
> +#include <linux/netdevice.h>
> +#include <linux/platform_device.h>
> +#include <linux/property.h>
> +#include <linux/regmap.h>
> +#include <linux/skbuff.h>
> +#include <linux/unaligned.h>
> +
> +#define LOONGSON_CANFD_DEVICE_ID	0x0	/* CANFD controller ID Register */
> +#define LOONGSON_CANFD_MODE		0x4	/* Mode Configuration Register */
> +#define LOONGSON_CANFD_CONF		0x8	/* Configure Register */
> +#define LOONGSON_CANFD_STAT		0xc	/* Status Register */
> +#define LOONGSON_CANFD_CMD		0x10	/* Command Register */
> +#define LOONGSON_CANFD_INT_STAT		0x14	/* Interrupt Status Register */
> +#define LOONGSON_CANFD_INT_ENA		0x18	/* Interrupt Enable Register */
> +#define LOONGSON_CANFD_INT_MASK		0x1c	/* Interrupt Mask Register */
> +#define LOONGSON_CANFD_BTR_NORM		0x20	/* Normal Rate Configuration Register */
> +#define LOONGSON_CANFD_BTR_FD		0x24	/* FD Data Rate Configuration Register */
> +#define LOONGSON_CANFD_ERL		0x28	/* Error Threshold Configuration Register */
> +#define LOONGSON_CANFD_FSTAT		0x2c	/* Error Status Register */
> +#define LOONGSON_CANFD_ERC		0x30	/* Error Count Register */
> +#define LOONGSON_CANFD_BRE		0x34	/* Rate Error Count Register */
> +#define LOONGSON_CANFD_CTR_PRES		0x38	/* Error Count Debug Register */
> +#define LOONGSON_CANFD_ERR_CAPT		0x3c	/* Error Capture Status Register */
> +#define LOONGSON_CANFD_RETX_CNT		0x40	/* Retransmission Count Register */
> +#define LOONGSON_CANFD_ALC		0x44	/* Lost Arbitration Capture Register */
> +#define LOONGSON_CANFD_TRV_DLY		0x48	/* Transmission Delay Measurement Register */
> +#define LOONGSON_CANFD_SSP_CFG		0x4c	/* Second Sampling Point Configuration Register */
> +#define LOONGSON_CANFD_RX_FR_CNT	0x50	/* Receive Message Count Register */
> +#define LOONGSON_CANFD_TX_FR_CNT	0x54	/* Transmit Message Count Register */
> +#define LOONGSON_CANFD_DEBUG		0x58	/* Debug Register */
> +#define LOONGSON_CANFD_TS		0x5c	/* Timestamp Register */
> +#define LOONGSON_CANFD_TX_FRM_TST	0x60	/* Transmit Message Debug Register */
> +#define LOONGSON_CANFD_FRC_DIV		0x64	/* Fractional Divider Ratio Register */
> +#define LOONGSON_CANFD_FLT_A_MASK	0x68	/* Filter A Mask Register */
> +#define LOONGSON_CANFD_FLT_A_VAL	0x6c	/* Filter A value Register */
> +#define LOONGSON_CANFD_FLT_B_MASK	0x70	/* Filter B Mask Register */
> +#define LOONGSON_CANFD_FLT_B_VAL	0x74	/* Filter B value Register */
> +#define LOONGSON_CANFD_FLT_C_MASK	0x78	/* Filter C Mask Register */
> +#define LOONGSON_CANFD_FLT_C_VAL	0x7c	/* Filter C value Register */
> +#define LOONGSON_CANFD_FLT_R_LOW	0x80	/* Range Filter Low Threshold Register */
> +#define LOONGSON_CANFD_FLT_R_HI		0x84	/* Range Filter High Threshold Register */
> +#define LOONGSON_CANFD_FLT_CTRL		0x88	/* Filter Control Register */
> +#define LOONGSON_CANFD_RX_MEM_INFO	0x8c	/* Receive Buffer Information Register */
> +#define LOONGSON_CANFD_RX_PRT		0x90	/* Receive Buffer Pointer Register */
> +#define LOONGSON_CANFD_RX_STAT		0x94	/* Receive Buffer Status Register */
> +#define LOONGSON_CANFD_RX_DATA		0x98	/* Receive Data Register */
> +#define LOONGSON_CANFD_TX_STAT		0x9c	/* Transmit Buffer Status Register */
> +#define LOONGSON_CANFD_TX_CMD		0xa0	/* Transmit Command Register */
> +#define LOONGSON_CANFD_TX_SEL		0xa4	/* Transmit Buffer Selection Register */
> +#define LOONGSON_CANFD_TX_DATA_1	0xb0
> +#define LOONGSON_CANFD_TX_DATA_18	0xf4
> +
> +/* Bitfields of CANFD controller ID register */
> +#define REG_ID_MASK			GENMASK(15, 0)
> +#define REG_ID_VER_MIN			GENMASK(23, 16)
> +#define REG_ID_VER_MAJ			GENMASK(31, 24)
> +
> +/* Bitfields of Mode Configuration register */
> +#define REG_MODE_RST			BIT(0)	/* Soft Reset */
> +#define REG_MODE_BMM			BIT(1)	/* Bus Monitoring Mode */
> +#define REG_MODE_STM			BIT(2)	/* Self-Test Mode */
> +#define REG_MODE_AFM			BIT(3)	/* Receive Filter Mode */
> +#define REG_MODE_FDE			BIT(4)	/* CANFD Enabled */
> +#define REG_MODE_TTTM			BIT(5)	/* Timed Transmission Mode */
> +#define REG_MODE_ROM			BIT(6)	/* Restricted Operation Mode */
> +#define REG_MODE_ACF			BIT(7)	/* No ACK Mode*/
> +#define REG_MODE_TSTM			BIT(8)	/* Test Mode */
> +#define REG_MODE_RXBAM			BIT(9)	/* Receive Buffer Auto Mode */
> +#define REG_MODE_ITSM			BIT(10)	/* Internal Timestamp Mode */
> +#define REG_MODE_RTSOP			BIT(12)	/* Receive Buffer Timestamp Addition Mode */
> +#define REG_MODE_BUFM			BIT(13)	/* Transmit Buffer Mode */
> +
> +/* Bitfields of Configure register */
> +#define REG_CONF_RTRLE			BIT(0)	/* Retransmission Threshold Enable */
> +#define REG_CONF_RTRTH			GENMASK(4, 1)	/* Retransmission Threshold */
> +#define REG_CONF_ILBP			BIT(5)	/* Internal Loopback Mode */
> +#define REG_CONF_ENA			BIT(6)	/* Controller Enable */
> +#define REG_CONF_NISOFD			BIT(7)	/* NON-ISO CANFD Protocol Enable */
> +#define REG_CONF_PEX			BIT(8)	/* Protocol Exception Handling */
> +#define REG_CONF_FDRF			BIT(10)	/* Ignore Remote Frame Enable */
> +
> +/* Bitfields of Status register */
> +#define REG_STAT_RXNE			BIT(0)	/* Receive Buffer Not Empty Status */
> +#define REG_STAT_DOR			BIT(1)	/* Receive Data Overflow Status */
> +#define REG_STAT_EFT			BIT(3)	/* Error Frame Flag */
> +#define REG_STAT_RXS			BIT(4)	/* Receive Status Flag */
> +#define REG_STAT_TXS			BIT(5)	/* Transmission Status Flag */
> +#define REG_STAT_EWL			BIT(6)	/* Transmission Error Threshold Flag */
> +#define REG_STAT_IDLE			BIT(7)	/* Bus Idle Flag */
> +#define REG_STAT_PEXS			BIT(8)	/* Protocol Exception Status */
> +#define REG_STAT_STCNT			BIT(16)	/* Transmission Count Support */
> +
> +/* Bitfields of Command register */
> +#define REG_CMD_RXRPMV			BIT(1)	/* Receive Buffer Read-to-Move */
> +#define REG_CMD_RRB			BIT(2)	/* Receive Buffer Release */
> +#define REG_CMD_CDO			BIT(3)	/* Received Data Overflow Status Clear */
> +#define REG_CMD_ERCRST			BIT(4)	/* Error Count Clear */
> +#define REG_CMD_RXFCRST			BIT(5)	/* Receive Frame Count Clear */
> +#define REG_CMD_TXFCRST			BIT(6)	/* Transmit Frame Count Clear */
> +#define REG_CMD_CPEXS			BIT(7)	/* Exception Status Clear */
> +
> +/* Bitfields of Interrupt Status register */
> +#define REG_INT_STAT_RXI		BIT(0)	/* Message Reception Interrupt */
> +#define REG_INT_STAT_TXI		BIT(1)	/* Message Transmission Interrupt */
> +#define REG_INT_STAT_EWLI		BIT(2)	/* Error Warning Threshold Interrupt */
> +#define REG_INT_STAT_DOI		BIT(3)	/* Receive Data Overflow Interrupt */
> +#define REG_INT_STAT_FCSI		BIT(4)	/* Fault State Change Interrupt */
> +#define REG_INT_STAT_ALI		BIT(5)	/* Arbitration Loss Interrupt */
> +#define REG_INT_STAT_BEI		BIT(6)	/* Bus Error Interrupt */
> +#define REG_INT_STAT_RXFI		BIT(7)	/* Receive Buffer Full Interrupt */
> +#define REG_INT_STAT_BSI		BIT(8)	/* Rate Switching Interrupt */
> +#define REG_INT_STAT_RBNEI		BIT(9)	/* Receive Buffer Not Empty Interrupt */
> +#define REG_INT_STAT_TXBHCI		BIT(10)	/* Transmit Buffer Hardware Command Interrupt */
> +#define REG_INT_STAT_OFI		BIT(11)	/* Overload Frame Transmission Interrupt */
> +#define REG_INT_STAT_DMADI		BIT(12)	/* Message DMA Transfer Complete Interrupt */
> +
> +#define REG_INT_STAT_ERRORI		(REG_INT_STAT_EWLI | REG_INT_STAT_FCSI |\
> +					 REG_INT_STAT_ALI | REG_INT_STAT_BEI)
> +
> +/* Bitfields of Interrupt Enable register */
> +#define REG_INT_ENA_SET			GENMASK(12, 0)
> +#define REG_INT_ENA_CLR			GENMASK(28, 16)
> +
> +/* Bitfields of Interrupt Mask register */
> +#define REG_INT_MASK_SET		GENMASK(12, 0)
> +#define REG_INT_MASK_CLR		GENMASK(28, 16)
> +
> +/* Bitfields of Normal Rate Configuration register */
> +#define REG_BTR_PROP			GENMASK(6, 0)
> +#define REG_BTR_PH1			GENMASK(12, 7)
> +#define REG_BTR_PH2			GENMASK(18, 13)
> +#define REG_BTR_BRP			GENMASK(26, 19)
> +#define REG_BTR_SJW			GENMASK(31, 27)
> +
> +/* Bitfields of FD Data Rate Configuration register */
> +#define REG_BTR_FD_PROP			GENMASK(6, 0)
> +#define REG_BTR_FD_PH1			GENMASK(12, 7)
> +#define REG_BTR_FD_PH2			GENMASK(18, 13)
> +#define REG_BTR_FD_BRP			GENMASK(26, 19)
> +#define REG_BTR_FD_SJW			GENMASK(31, 27)
> +
> +/* Bitfields of Error Threshold Configuration register */
> +#define REG_ERL_ERP			GENMASK(7, 0)
> +#define REG_ERL_EW			GENMASK(23, 16)
> +
> +/* Bitfields of Error Status register */
> +#define REG_FSTAT_ERA			BIT(0)
> +#define REG_FSTAT_ERP			BIT(1)
> +#define REG_FSTAT_BOF			BIT(2)
> +
> +#define REG_FSTAT_MASK			GENMASK(2, 0)
> +
> +/* Bitfields of Error Count register */
> +#define REG_ERC_TEC			GENMASK(8, 0)
> +#define REG_ERC_REC			GENMASK(24, 16)
> +
> +/* Bitfields of Rate Error Count register */
> +#define REG_BRE_NORM			GENMASK(15, 0)
> +#define REG_BRE_FD_DATA			GENMASK(31, 16)
> +
> +/* Bitfields of Error Count Debug register */
> +#define REG_CTR_PRES_CTPV		GENMASK(8, 0)
> +#define REG_CTR_PRES_PTX		BIT(9)
> +#define REG_CTR_PRES_PRX		BIT(10)
> +
> +/* Bitfields of Error Capture Status register */
> +#define REG_ERR_CAPT_POS		GENMASK(4, 0)
> +#define REG_ERR_CAPT_TYPE		GENMASK(7, 5)
> +
> +/* Bitfields of Retransmission Count register */
> +#define REG_RETX_CNT_VAL		GENMASK(3, 0)
> +
> +/* Bitfields of Lost Arbitration Capture register */
> +#define REG_ALC_BIT_POS			GENMASK(4, 0)
> +#define REG_ALC_ID_FIELD		GENMASK(7, 5)
> +
> +/* Bitfields of Transmission Delay Measurement register */
> +#define REG_TRV_DLY_VAL			GENMASK(6, 0)
> +
> +/* Bitfields of Second Sampling Point Configuration register */
> +#define REG_SSP_CFG_OFF			GENMASK(7, 0)
> +#define REG_SSP_CFG_SRC			GENMASK(9, 8)
> +#define REG_SSP_CFG_SAT			BIT(10)
> +
> +/* Bitfields of Receive Message Count register */
> +#define REG_RX_FR_CNT_VAL		GENMASK(31, 0)
> +
> +/* Bitfields of Transmit Message Count register */
> +#define REG_TX_FR_CNT_VAL		GENMASK(31, 0)
> +
> +/* Bitfields of Debug register */
> +#define REG_DEBUG_STF_CNT		GENMASK(2, 0)
> +#define REG_DEBUG_DSTF_CNT		GENMASK(5, 3)
> +#define REG_DEBUG_PC_ARB		BIT(6)
> +#define REG_DEBUG_PC_CON		BIT(7)
> +#define REG_DEBUG_PC_DAT		BIT(8)
> +#define REG_DEBUG_PC_STC		BIT(9)
> +#define REG_DEBUG_PC_CRC		BIT(10)
> +#define REG_DEBUG_PC_CRCD		BIT(11)
> +#define REG_DEBUG_PC_ACK		BIT(12)
> +#define REG_DEBUG_PC_ACKD		BIT(13)
> +#define REG_DEBUG_PC_EOF		BIT(14)
> +#define REG_DEBUG_PC_INT		BIT(15)
> +#define REG_DEBUG_PC_SUSP		BIT(16)
> +#define REG_DEBUG_PC_OVR		BIT(17)
> +#define REG_DEBUG_PC_SOF		BIT(18)
> +
> +/* Bitfields of Timestamp register */
> +#define REG_TS_TIMESTAMP		GENMASK(15, 0)
> +#define REG_TS_PSC			GENMASK(24, 16)
> +
> +/* Bitfields of Fractional Divider Ratio register */
> +#define REG_FRC_FRC_DBT			GENMASK(15, 8)
> +#define REG_FRC_FRC_NBT			GENMASK(7, 0)
> +
> +/* Bitfields of Filter A Mask register */
> +#define REG_FIL_A_MASK			GENMASK(28, 0)
> +
> +/* Bitfields of Filter A value register */
> +#define REG_FIL_A_VAL			GENMASK(28, 0)
> +
> +/* Bitfields of Filter B Mask register */
> +#define REG_FIL_B_MASK			GENMASK(28, 0)
> +
> +/* Bitfields of Filter B value register */
> +#define REG_FIL_B_VAL			GENMASK(28, 0)
> +
> +/* Bitfields of Filter C Mask register */
> +#define REG_FIL_C_MASK			GENMASK(28, 0)
> +
> +/* Bitfields of Filter C value register */
> +#define REG_FIL_C_VAL			GENMASK(28, 0)
> +
> +/* Bitfields of Range Filter Low Threshold register */
> +#define REG_FIL_R_LOW_VAL		GENMASK(28, 0)
> +
> +/* Bitfields of Range Filter High Threshold register */
> +#define REG_FIL_R_HI_VAL		GENMASK(28, 0)
> +
> +/* Bitfields of Filter Control register */
> +#define REG_FIL_CTRL_FANB		BIT(0)
> +#define REG_FIL_CTRL_FANE		BIT(1)
> +#define REG_FIL_CTRL_FAFB		BIT(2)
> +#define REG_FIL_CTRL_FAFE		BIT(3)
> +#define REG_FIL_CTRL_FBNB		BIT(4)
> +#define REG_FIL_CTRL_FBNE		BIT(5)
> +#define REG_FIL_CTRL_FBFB		BIT(6)
> +#define REG_FIL_CTRL_FBFE		BIT(7)
> +#define REG_FIL_CTRL_FCNB		BIT(8)
> +#define REG_FIL_CTRL_FCNE		BIT(9)
> +#define REG_FIL_CTRL_FCFB		BIT(10)
> +#define REG_FIL_CTRL_FCFE		BIT(11)
> +#define REG_FIL_CTRL_FRNB		BIT(12)
> +#define REG_FIL_CTRL_FRNE		BIT(13)
> +#define REG_FIL_CTRL_FRFB		BIT(14)
> +#define REG_FIL_CTRL_FRFE		BIT(15)
> +#define REG_FIL_CTRL_SFA		BIT(16)
> +#define REG_FIL_CTRL_SFB		BIT(17)
> +#define REG_FIL_CTRL_SFC		BIT(18)
> +#define REG_FIL_CTRL_SFR		BIT(19)
> +
> +/* Bitfields of Receive Buffer Information register */
> +#define REG_RX_MEM_INFO_BUFF_SIZE	GENMASK(12, 0)
> +#define REG_RX_MEM_INFO_MEM_FREE	GENMASK(28, 16)
> +
> +/* Bitfields of Receive Buffer Pointer register */
> +#define REG_RX_PTR_WPP			GENMASK(11, 0)
> +#define REG_RX_PTR_RPP			GENMASK(27, 16)
> +
> +/* Bitfields of Receive Buffer Status register */
> +#define REG_RX_STAT_RXE			BIT(0)
> +#define REG_RX_STAT_RXF			BIT(1)
> +#define REG_RX_STAT_RXMOF		BIT(2)
> +#define REG_RX_STAT_RXFRC		GENMASK(14, 4)
> +#define REG_RX_STAT_RTSOP		BIT(16)
> +
> +/* Bitfields of Receive Data register */
> +#define REG_RX_DATA_VAL			GENMASK(31, 0)
> +
> +/* Bitfields of Transmit Buffer Status register */
> +#define REG_TX_STAT_BRP			GENMASK(7, 0)
> +#define REG_TX_STAT_TXS			GENMASK(10, 8)
> +#define REG_TX_STAT_BS			GENMASK(31, 16)
> +
> +#define REG_TX_STAT_BS_TX_MASK_BASE	GENMASK(17, 16)
> +
> +/* Bitfields of Transmit Command register */
> +#define REG_TX_CMD_BAR			GENMASK(7, 0)
> +#define REG_TX_CMD_BCR			GENMASK(15, 8)
> +#define REG_TX_CMD_BSC			GENMASK(23, 16)
> +
> +/* Bitfields of Transmit Buffer Selection register */
> +#define REG_TX_SEL_BUF_SEL		GENMASK(3, 0)
> +#define REG_TX_SEL_BUF_CNT		GENMASK(7, 4)
> +
> +/* Loongson CANFD Frame format */
> +#define LOONGSON_CANFD_FRAME_META0	0x0
> +#define LOONGSON_CANFD_FRAME_META1	0x4
> +#define LOONGSON_CANFD_FRAME_DB_1	0x8
> +
> +/* Bitfields of FRAME META0 */
> +#define REG_FRAME_META0_ID_EXT		GENMASK(17, 0)
> +#define REG_FRAME_META0_ID_BASE		GENMASK(28, 18)
> +#define REG_FRAME_META0_RTR		BIT(29)	/* Remote Transmission Request, only in CAN2.0 */
> +/* Extended Identifier Type. 1: 29 bits ID, 0: 11 bits ID. */
> +#define REG_FRAME_META0_XDT		BIT(30)
> +#define REG_FRAME_META0_ESI		BIT(31)	/* Error State Indicator, only in CAN-FD */
> +
> +/* Bitfields of FRAME META1 */
> +#define REG_FRAME_META1_TIMESTAMP	GENMASK(15, 0)
> +#define REG_FRAME_META1_DLC		GENMASK(19, 16)	/* Data Length Code */
> +#define REG_FRAME_META1_BRS		BIT(20)	/* Bit Rate Shift, Only in CANFD */
> +/* Flexible Data-rate Format. 1: CANFD, 0: CAN2.0 */
> +#define REG_FRAME_META1_FDF		BIT(21)
> +#define REG_FRAME_META1_RWCNT		GENMASK(28, 24)	/* Read Word Counter */
> +
> +/* Bitfields of FRAME TEST */
> +#define REG_FRAME_TEST_FSTC		BIT(0)
> +#define REG_FRAME_TEST_FCRC		BIT(1)
> +#define REG_FRAME_TEST_SDLC		BIT(2)
> +#define REG_FRAME_TEST_TPRM		GENMASK(12, 8)
> +
> +#define DEV_NAME			"loongson_canfd"
> +#define LOONGSON_CANFD_ID		0xBABE
> +
> +#define LOONGSON_CANFD_DW_BYTE		4
> +
> +#define LOONGSON_CANFD_RXBUF_SZ		SZ_32K
> +#define LOONGSON_CANFD_RXBUF_WORDS	(LOONGSON_CANFD_RXBUF_SZ / LOONGSON_CANFD_DW_BYTE)
> +
> +#define LOONGSON_CANFD_TXBUF_NUM	8
> +
> +/* Upper bound on the number of ISR drain iterations */
> +#define LOONGSON_CANFD_IRQ_LOOP_MAX		10000
> +
> +/**
> + * struct loongson_canfd_rx_desc - Parsed on-wire frame descriptor
> + * @hdr0: First header word: ID / RTR / XDT / ESI
> + * @hdr1: Second header word: timestamp / DLC / BRS / FDF / RWCNT
> + * @rwcnt: Total 32-bit words the frame occupies in the ring
> + * @dbcnt: Payload size in bytes, (rwcnt - 2) * 4
> + * @is_can_fd: True if the FDF bit is set
> + * @is_rtr: True if the RTR bit is set (Classic CAN only)
> + */
> +struct loongson_canfd_rx_desc {
> +	u32	hdr0;
> +	u32	hdr1;
> +	u32	rwcnt;
> +	u32	dbcnt;
> +	bool	is_can_fd;
> +	bool	is_rtr;
> +};
> +
> +/**
> + * struct loongson_canfd_priv - Driver private data
> + * @can: CAN private data structure (must be first member)
> + * @napi: NAPI structure
> + * @regmap: Regmap of the CAN device
> + * @mem_res: Pointer to the CAN device resource (MMIO region)
> + * @tx_len: Payload byte length of each pending TX buffer
> + * @tx_lock: Lock for synchronizing TX interrupt handling
> + */
> +struct loongson_canfd_priv {
> +	struct can_priv		can;
> +	struct napi_struct	napi;
> +	struct regmap		*regmap;
> +	struct resource		*mem_res;
> +	u8			tx_len[LOONGSON_CANFD_TXBUF_NUM];
> +	spinlock_t		tx_lock;	/* protect the sending queue */
> +};
> +
> +/**
> + * enum loongson_canfd_txbuf_sts - Status of TX buffer
> + * @TX_BS_IDLE: No transmission or processed.
> + * @TX_BS_VALID: Transmission successful.
> + * @TX_BS_FAIL: Transmission failed (retry limit exceeded).
> + * @TX_BS_CANCEL: Transmission cancelled.
> + */
> +enum loongson_canfd_txbuf_sts {
> +	TX_BS_IDLE	= 0x0,
> +	TX_BS_VALID	= 0x1,
> +	TX_BS_FAIL	= 0x2,
> +	TX_BS_CANCEL	= 0x3
> +};
> +
> +/**
> + * enum loongson_canfd_txbuf_cmd - Commands for TX buffer
> + * @TXT_CMD_ADD: Add buffer request (start transmission)
> + * @TXT_CMD_CANCEL: Cancel buffer request
> + * @TXT_CMD_SR_CLEAN: Clear send completion record
> + */
> +enum loongson_canfd_txbuf_cmd {
> +	TXT_CMD_ADD		= 0x01,
> +	TXT_CMD_CANCEL		= 0x02,
> +	TXT_CMD_SR_CLEAN	= 0x03
> +};
> +
> +static const struct can_bittiming_const loongson_canfd_bit_timing = {
> +	.name		= DEV_NAME,
> +	.tseg1_min	= 2,
> +	.tseg1_max	= 190,
> +	.tseg2_min	= 2,
> +	.tseg2_max	= 63,
> +	.sjw_max	= 31,
> +	.brp_min	= 1,
> +	.brp_max	= 15,
> +	.brp_inc	= 1,
> +};
> +
> +static const struct can_bittiming_const loongson_canfd_bit_timing_data = {
> +	.name		= DEV_NAME,
> +	.tseg1_min	= 2,
> +	.tseg1_max	= 190,
> +	.tseg2_min	= 2,
> +	.tseg2_max	= 63,
> +	.sjw_max	= 31,
> +	.brp_min	= 1,
> +	.brp_max	= 255,
> +	.brp_inc	= 1,
> +};
> +
> +static const struct can_tdc_const loongson_canfd_tdc_data = {
> +	.tdcv_min	= 0,
> +	.tdcv_max	= 0,
> +	.tdco_min	= 0,
> +	.tdco_max	= 255,
> +	.tdcf_min	= 0,
> +	.tdcf_max	= 0,
> +};
> +
> +/* Return @field when @cond is true, 0 otherwise. */
> +#define LOONGSON_CANFD_FIELD_IF(cond, field) (-(!!(cond)) & (field))
> +
> +/**
> + * loongson_canfd_enabled() - Check if controller is enabled
> + * @priv: Driver private data
> + *
> + * Return: true if enabled, false otherwise.
> + */
> +static bool loongson_canfd_enabled(struct loongson_canfd_priv *priv)
> +{
> +	return !!regmap_test_bits(priv->regmap, LOONGSON_CANFD_CONF, REG_CONF_ENA);
> +}
> +
> +/**
> + * loongson_canfd_disable_interrupts() - Disable all interrupts
> + * @priv: Driver private data
> + *
> + * Clear all ENA bits, then set all MASK bits.
> + */
> +static void loongson_canfd_disable_interrupts(struct loongson_canfd_priv *priv)
> +{
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_ENA, REG_INT_ENA_CLR);
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK, REG_INT_MASK_SET);
> +}
> +
> +/**
> + * loongson_canfd_irq_mask_ack() - Mask and acknowledge interrupt sources
> + * @priv: Driver private data
> + * @bits: Bitmask of interrupt sources to mask and clear
> + *
> + * Masks the specified interrupt sources in INT_MASK before clearing their
> + * latched status flags in INT_STAT (write-1-to-clear).
> + */
> +static void loongson_canfd_irq_mask_ack(struct loongson_canfd_priv *priv, u32 bits)
> +{
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK, bits);
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_STAT, bits);
> +}
> +
> +/**
> + * loongson_canfd_read_rx_word_fifo() - Read RX data in poll mode
> + * @priv: Driver private data
> + *
> + * Return: The next 32-bit data word from the RX data register.
> + */
> +static u32 loongson_canfd_read_rx_word_fifo(struct loongson_canfd_priv *priv)
> +{
> +	u32 data;
> +
> +	regmap_read(priv->regmap, LOONGSON_CANFD_RX_DATA, &data);
> +	return data;
> +}
> +
> +/**
> + * loongson_canfd_rx_is_empty_fifo() - Poll mode: hardware FIFO empty check
> + * @priv: Driver private data
> + *
> + * Uses both RXE and RXFRC so a transient RXE during FIFO refill is not
> + * mistaken for an empty FIFO.
> + *
> + * Return: true if no frame is pending and RXE is set.
> + */
> +static bool loongson_canfd_rx_is_empty_fifo(struct loongson_canfd_priv *priv)
> +{
> +	u32 rx_stat, framecnt;
> +
> +	regmap_read(priv->regmap, LOONGSON_CANFD_RX_STAT, &rx_stat);
> +	framecnt = FIELD_GET(REG_RX_STAT_RXFRC, rx_stat);
> +
> +	if (framecnt)
> +		return false;
> +
> +	/* RXE may transiently assert while the FIFO is being refilled */
> +	return !!(rx_stat & REG_RX_STAT_RXE);
> +}
> +
> +/**
> + * loongson_canfd_reset() - Issue soft reset to controller
> + * @ndev: Network device
> + *
> + * The reset bit does not self-clear on this silicon; assert RST briefly
> + * and then overwrite MODE with the normal operating configuration.
> + */
> +static void loongson_canfd_reset(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +
> +	regmap_write(priv->regmap, LOONGSON_CANFD_MODE, REG_MODE_RST);
> +
> +	udelay(10);
> +	regmap_write(priv->regmap, LOONGSON_CANFD_MODE, REG_MODE_RXBAM | REG_MODE_BUFM);
> +}
> +
> +/**
> + * loongson_canfd_set_btr() - Set CAN bit timing registers
> + * @ndev: Network device
> + * @bt: Bit timing structure
> + * @nominal: true for nominal timing, false for data timing
> + *
> + * Return: 0 on success, -EINVAL if timing parameters exceed field limits.
> + */
> +static int loongson_canfd_set_btr(struct net_device *ndev,
> +				  struct can_bittiming *bt, bool nominal)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	u32 prop = bt->prop_seg, phase1 = bt->phase_seg1;
> +	const u32 prop_max = FIELD_MAX(REG_BTR_PROP);
> +	const u32 ph1_max = FIELD_MAX(REG_BTR_PH1);
> +	u32 btr;
> +
> +	/* PROP is 7 bits but PH1 only 6; move the excess into PROP */
> +	if (phase1 > ph1_max) {
> +		prop += phase1 - ph1_max;
> +		phase1 = ph1_max;
> +	}
> +
> +	if (prop > prop_max) {
> +		phase1 += prop - prop_max;
> +		prop = prop_max;
> +	}
> +
> +	if (phase1 > ph1_max)
> +		return -EINVAL;
> +
> +	if (nominal) {
> +		btr = FIELD_PREP(REG_BTR_PROP, prop) |
> +		      FIELD_PREP(REG_BTR_PH1, phase1) |
> +		      FIELD_PREP(REG_BTR_PH2, bt->phase_seg2) |
> +		      FIELD_PREP(REG_BTR_BRP, bt->brp) |
> +		      FIELD_PREP(REG_BTR_SJW, bt->sjw);
> +
> +		regmap_write(priv->regmap, LOONGSON_CANFD_BTR_NORM, btr);
> +	} else {
> +		btr = FIELD_PREP(REG_BTR_FD_PROP, prop) |
> +		      FIELD_PREP(REG_BTR_FD_PH1, phase1) |
> +		      FIELD_PREP(REG_BTR_FD_PH2, bt->phase_seg2) |
> +		      FIELD_PREP(REG_BTR_FD_BRP, bt->brp) |
> +		      FIELD_PREP(REG_BTR_FD_SJW, bt->sjw);
> +
> +		regmap_write(priv->regmap, LOONGSON_CANFD_BTR_FD, btr);
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * loongson_canfd_set_bittiming() - Set nominal bit timing
> + * @ndev: Network device
> + *
> + * Return: 0 on success, negative on error.
> + */
> +static int loongson_canfd_set_bittiming(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	struct can_bittiming *bt = &priv->can.bittiming;
> +
> +	return loongson_canfd_set_btr(ndev, bt, true);
> +}
> +
> +/**
> + * loongson_canfd_set_secondary_sample_point() - Configure secondary sample point
> + * @ndev: Network device
> + *
> + * Return: 0 on success, -EBUSY if the controller is enabled.
> + */
> +static int loongson_canfd_set_secondary_sample_point(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	u32 ctrlmode = priv->can.ctrlmode;
> +	u32 ssp_cfg;
> +
> +	if (loongson_canfd_enabled(priv)) {
> +		netdev_err(ndev, "Cannot set SSP while CAN is enabled\n");
> +		return -EBUSY;
> +	}
> +
> +	if (ctrlmode & CAN_CTRLMODE_TDC_MANUAL)
> +		/* Manual TDC: 2'd2, delay = SSP_OFF */
> +		ssp_cfg = FIELD_PREP(REG_SSP_CFG_SRC, 2) |
> +			  FIELD_PREP(REG_SSP_CFG_OFF, priv->can.fd.tdc.tdco);
> +	else if (ctrlmode & CAN_CTRLMODE_TDC_AUTO)
> +		/* Auto TDC: 2'd0, delay = TRV_DLY + SSP_OFF */
> +		ssp_cfg = FIELD_PREP(REG_SSP_CFG_SRC, 0) |
> +			  FIELD_PREP(REG_SSP_CFG_OFF, priv->can.fd.tdc.tdco);
> +	else
> +		/* TDC Disabled: 2'd1, use standard sample point */
> +		ssp_cfg = FIELD_PREP(REG_SSP_CFG_SRC, 1) |
> +			  FIELD_PREP(REG_SSP_CFG_OFF, 0);
> +
> +	return regmap_write(priv->regmap, LOONGSON_CANFD_SSP_CFG, ssp_cfg);
> +}
> +
> +/**
> + * loongson_canfd_set_data_bittiming() - Set data bit timing and SSP
> + * @ndev: Network device
> + *
> + * BTR_FD and SSP_CFG are refreshed together because the SSP position
> + * depends on the data bit time.
> + *
> + * Return: 0 on success, negative on error.
> + */
> +static int loongson_canfd_set_data_bittiming(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	struct can_bittiming *dbt = &priv->can.fd.data_bittiming;
> +	int ret;
> +
> +	ret = loongson_canfd_set_btr(ndev, dbt, false);
> +	if (ret < 0)
> +		return ret;
> +
> +	return loongson_canfd_set_secondary_sample_point(ndev);
> +}
> +
> +/**
> + * loongson_canfd_get_auto_tdcv() - Get transmitter delay compensation value
> + * @ndev: Network device
> + * @tdcv: Pointer to store TDCV value
> + *
> + * Return: 0 on success, -EOPNOTSUPP if CAN_CTRLMODE_TDC_AUTO is not set,
> + *         or -EAGAIN if the hardware delay measurement is not yet ready.
> + */
> +static int loongson_canfd_get_auto_tdcv(const struct net_device *ndev, u32 *tdcv)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	u32 val;
> +
> +	if (!(priv->can.ctrlmode & CAN_CTRLMODE_TDC_AUTO))
> +		return -EOPNOTSUPP;
> +
> +	regmap_read(priv->regmap, LOONGSON_CANFD_TRV_DLY, &val);
> +	*tdcv = FIELD_GET(REG_TRV_DLY_VAL, val);
> +
> +	/* Hardware measurement is complete only when TRV_DLY is not 0 */
> +	if (!*tdcv)
> +		return -EAGAIN;
> +
> +	return 0;
> +}
> +
> +/**
> + * loongson_canfd_apply_ctrlmode() - Apply CAN ctrlmode to MODE/CONF
> + * @priv: Driver private data
> + *
> + * Maps SocketCAN ctrlmode bits to MODE/CONF register fields.
> + *
> + * SocketCAN mapping:
> + *   CAN_CTRLMODE_ONE_SHOT set     -> RTRLE=1, RTRTH=0   (single attempt)
> + *   CAN_CTRLMODE_ONE_SHOT clear   -> RTRLE=0, RTRTH=0   (unlimited)
> + */
> +static void loongson_canfd_apply_ctrlmode(struct loongson_canfd_priv *priv)
> +{
> +	u32 ctrlmode = priv->can.ctrlmode;
> +	u32 mode, conf;
> +
> +	regmap_read(priv->regmap, LOONGSON_CANFD_MODE, &mode);
> +
> +	mode &= ~(REG_MODE_BMM | REG_MODE_FDE | REG_MODE_ACF | REG_MODE_TSTM);
> +	mode |= REG_MODE_ITSM | REG_MODE_RTSOP;
> +	mode |= LOONGSON_CANFD_FIELD_IF(ctrlmode & CAN_CTRLMODE_LISTENONLY,
> +					REG_MODE_BMM);
> +	mode |= LOONGSON_CANFD_FIELD_IF(ctrlmode & CAN_CTRLMODE_FD,
> +					REG_MODE_FDE);
> +	mode |= LOONGSON_CANFD_FIELD_IF(ctrlmode & CAN_CTRLMODE_PRESUME_ACK,
> +					REG_MODE_ACF);
> +
> +	regmap_write(priv->regmap, LOONGSON_CANFD_MODE, mode);
> +
> +	regmap_read(priv->regmap, LOONGSON_CANFD_CONF, &conf);
> +
> +	/* Clear all fields this function owns before re-populating */
> +	conf &= ~(REG_CONF_ILBP | REG_CONF_NISOFD |
> +		  REG_CONF_RTRLE | REG_CONF_RTRTH);
> +
> +	conf |= LOONGSON_CANFD_FIELD_IF(ctrlmode & CAN_CTRLMODE_ONE_SHOT,
> +					REG_CONF_RTRLE);
> +	conf |= LOONGSON_CANFD_FIELD_IF(ctrlmode & CAN_CTRLMODE_LOOPBACK,
> +					REG_CONF_ILBP);
> +	conf |= LOONGSON_CANFD_FIELD_IF(ctrlmode & CAN_CTRLMODE_FD_NON_ISO,
> +					REG_CONF_NISOFD);
> +
> +	regmap_write(priv->regmap, LOONGSON_CANFD_CONF, conf);
> +}
> +
> +/**
> + * loongson_canfd_chip_start() - Start the CAN controller
> + * @ndev: Network device
> + *
> + * Interrupt sources used by the RX path:
> + *   RBNEI  Primary wake-up on FIFO empty -> non-empty edge; the only
> + *          source that fires on a quiet bus.
> + *   DOI    Safety net when the hardware FIFO overflows.
> + *
> + * Return: 0 on success, negative error on failure.
> + */
> +static int loongson_canfd_chip_start(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	u32 int_ena, int_msk;
> +	int ret;
> +
> +	ret = loongson_canfd_set_bittiming(ndev);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Programs BTR_FD and SSP_CFG together */
> +	ret = loongson_canfd_set_data_bittiming(ndev);
> +	if (ret < 0)
> +		return ret;
> +
> +	loongson_canfd_apply_ctrlmode(priv);
> +
> +	int_ena = REG_INT_STAT_RBNEI | REG_INT_STAT_TXBHCI |
> +		  REG_INT_STAT_EWLI  | REG_INT_STAT_FCSI   |
> +		  REG_INT_STAT_DOI;
> +
> +	if (priv->can.ctrlmode & CAN_CTRLMODE_BERR_REPORTING)
> +		int_ena |= REG_INT_STAT_ALI | REG_INT_STAT_BEI;
> +
> +	int_msk = REG_INT_MASK_SET & ~int_ena;
> +
> +	priv->can.state = CAN_STATE_ERROR_ACTIVE;
> +
> +	regmap_update_bits(priv->regmap, LOONGSON_CANFD_CONF, REG_CONF_ENA,
> +			   REG_CONF_ENA);
> +
> +	/* Clear stale mask/ena bits left by disable_interrupts() */
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK, REG_INT_MASK_CLR);
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_ENA, REG_INT_ENA_CLR);
> +
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK, int_msk);
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_ENA, int_ena);
> +
> +	return 0;
> +}
> +
> +/**
> + * loongson_canfd_chip_stop() - Stop the controller
> + * @ndev: Network device
> + */
> +static void loongson_canfd_chip_stop(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +
> +	loongson_canfd_disable_interrupts(priv);
> +	regmap_update_bits(priv->regmap, LOONGSON_CANFD_CONF, REG_CONF_ENA, 0);
> +
> +	priv->can.state = CAN_STATE_STOPPED;
> +}
> +
> +/**
> + * loongson_canfd_do_set_mode() - Change operation mode
> + * @ndev: Network device
> + * @mode: Mode to set
> + *
> + * Return: 0 on success, negative error on failure.
> + */
> +static int loongson_canfd_do_set_mode(struct net_device *ndev, enum can_mode mode)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	int ret;
> +
> +	switch (mode) {
> +	case CAN_MODE_START:
> +		napi_synchronize(&priv->napi);

[Severity: Medium]
Is napi_synchronize() enough here in loongson_canfd_do_set_mode()
(loongson_canfd.c)?

It only waits for NAPI_STATE_SCHED to clear, and it does not stop NAPI
from being scheduled again. loongson_canfd_rx_napi_done() still touches
the hardware after napi_complete_done() has cleared that bit:

CPU A (restart)                    CPU B (NAPI)
napi_synchronize()
                                   napi_complete_done()
                                     clears NAPI_STATE_SCHED
  returns
loongson_canfd_reset()             unmasks RBNEI in INT_MASK
                                   reads RX_STAT
                                   napi_schedule()
loongson_canfd_chip_start()        loongson_canfd_rx_napi()
                                     reads RX_STAT and RX_DATA

The poll side doesn't take tx_lock for these accesses, and
loongson_canfd_chip_start() runs without it too. RX_STAT and RX_DATA can
therefore be read during the reset, and the INT_MASK write can land in
the middle of the chip_start() sequence. On !CONFIG_SMP,
napi_synchronize() is only a barrier(), so it doesn't wait at all.

The later RXDMA patch adds DMA stop and start to this path, which gives
a concurrent poll more state to race with.

Would napi_disable() before the reset and napi_enable() after
loongson_canfd_chip_start(), including on its error path, work here?

> +
> +		scoped_guard(spinlock_irqsave, &priv->tx_lock)
> +			loongson_canfd_reset(ndev);
> +
> +		ret = loongson_canfd_chip_start(ndev);
> +		if (ret < 0) {
> +			netdev_err(ndev, "Failed to start chip\n");
> +			return ret;
> +		}
> +
> +		netif_wake_queue(ndev);
> +		break;
> +	default:
> +		ret = -EOPNOTSUPP;
> +		break;
> +	}
> +
> +	return ret;
> +}
> +
> +/**
> + * loongson_canfd_find_free_txbuf() - Find a TX buffer ready for immediate write
> + * @priv: Driver private data
> + *
> + * The hardware requires both conditions to be met for a buffer to accept
> + * a new frame:
> + *   - its BRP bit indicates the buffer is not pending (tx_brp bit clear)
> + *   - its 2-bit BS field indicates the previous frame finished (tx_bs bits clear)
> + *
> + * Return: buffer index 0..LOONGSON_CANFD_TXBUF_NUM-1, or -1 if none free.
> + */
> +static int loongson_canfd_find_free_txbuf(struct loongson_canfd_priv *priv)
> +{
> +	unsigned long tx_brp;
> +	u32 tx_stat, i;
> +	u16 tx_bs;
> +
> +	regmap_read(priv->regmap, LOONGSON_CANFD_TX_STAT, &tx_stat);
> +	tx_brp = FIELD_GET(REG_TX_STAT_BRP, tx_stat);
> +	tx_bs = FIELD_GET(REG_TX_STAT_BS, tx_stat);
> +
> +	/* Need both BRP clear and BS idle; skip slots still echoing */
> +	for_each_clear_bit(i, &tx_brp, LOONGSON_CANFD_TXBUF_NUM) {
> +		u32 mask = 0x3 << (i * 2);
> +
> +		if (!(tx_bs & mask)) {
> +			if (priv->can.echo_skb[i])
> +				continue;
> +			return i;
> +		}
> +	}
> +
> +	return -1;
> +}
> +
> +/**
> + * loongson_canfd_txbuf_freed() - Check if at least one TX buffer is free
> + * @priv: Driver private data
> + *
> + * Examines the TX buffer pending status (BRP bits). If any of the 8 buffers
> + * is not pending, it indicates a free buffer.
> + *
> + * Return: true if at least one TX buffer is free, false if all pending.
> + */
> +static bool loongson_canfd_txbuf_freed(struct loongson_canfd_priv *priv)
> +{
> +	return loongson_canfd_find_free_txbuf(priv) >= 0;
> +}
> +
> +/**
> + * loongson_canfd_get_txbuf_sts() - Get status of a TX buffer
> + * @priv: Driver private data
> + * @buf_id: Buffer index (0-based, 0..7)
> + *
> + * Reads the 2-bit BS field for @buf_id from TX_STAT. The field is located
> + * at bits (16 + 2 * buf_id) .. (17 + 2 * buf_id).
> + *
> + * Return: Status of the specified TX buffer as an enum value.
> + */
> +static enum loongson_canfd_txbuf_sts
> +loongson_canfd_get_txbuf_sts(struct loongson_canfd_priv *priv, u8 buf_id)
> +{
> +	u32 sts, mask;
> +
> +	/* BS field for buf_id lives at bits (16 + 2 * buf_id):(17 + 2 * buf_id) */
> +	mask = REG_TX_STAT_BS_TX_MASK_BASE << (2 * buf_id);
> +	regmap_read(priv->regmap, LOONGSON_CANFD_TX_STAT, &sts);
> +
> +	return field_get(mask, sts);
> +}
> +
> +/**
> + * loongson_canfd_txbuf_is_writable() - Check if a TX buffer is writable
> + * @priv: Driver private data
> + * @buf_id: Buffer index (0-based)
> + *
> + * A buffer accepts a new frame only if:
> + *   - its BRP bit is clear (not pending), and
> + *   - its 2-bit BS field is TX_BS_IDLE (previous frame finished).
> + *
> + * Return: true if the buffer is in a writable state, false otherwise.
> + */
> +static bool loongson_canfd_txbuf_is_writable(struct loongson_canfd_priv *priv, u8 buf_id)
> +{
> +	enum loongson_canfd_txbuf_sts bs;
> +
> +	/* Writable only if BS is idle and BRP bit is clear */
> +	bs = loongson_canfd_get_txbuf_sts(priv, buf_id);
> +	if (bs)
> +		return false;
> +
> +	return !regmap_test_bits(priv->regmap, LOONGSON_CANFD_TX_STAT, BIT(buf_id));
> +}
> +
> +/**
> + * loongson_canfd_set_txbuf_cmd() - Apply command on TX buffer
> + * @ndev: Network device
> + * @cmd: Command to apply (TXT_CMD_ADD, TXT_CMD_CANCEL, TXT_CMD_SR_CLEAN)
> + * @buf_id: Buffer index (0-based)
> + *
> + * Writes the appropriate command bit (BAR, BCR, or BSC) for @buf_id into
> + * the TX_CMD register. Each command field is 8 bits wide, so the buffer
> + * index is encoded as BIT(buf_id).
> + *
> + * Return: 0 on success, negative error code on failure.
> + */
> +static int loongson_canfd_set_txbuf_cmd(struct net_device *ndev,
> +					enum loongson_canfd_txbuf_cmd cmd, u8 buf_id)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	u32 mask;
> +
> +	switch (cmd) {
> +	case TXT_CMD_ADD:
> +		mask = REG_TX_CMD_BAR;
> +		break;
> +	case TXT_CMD_CANCEL:
> +		mask = REG_TX_CMD_BCR;
> +		break;
> +	case TXT_CMD_SR_CLEAN:
> +		mask = REG_TX_CMD_BSC;
> +		break;
> +	default:
> +		netdev_err(ndev, "Unknown command id: %x\n", cmd);
> +		return -EINVAL;
> +	}
> +
> +	/* Each command field is 8 bits wide: buffer index is BIT(buf_id) */
> +	return regmap_write(priv->regmap, LOONGSON_CANFD_TX_CMD,
> +			    field_prep(mask, BIT(buf_id)));
> +}
> +
> +/**
> + * loongson_canfd_insert_frame() - Insert a frame into TX buffer
> + * @priv: Driver private data
> + * @cf: CAN frame to transmit
> + * @buf: Buffer index (0-based)
> + * @isfdf: true for CAN FD frame, false for CAN 2.0
> + *
> + * Writes the frame header (META0, META1) and payload into the selected
> + * TX buffer. For RTR frames, no payload is written.
> + *
> + * Return: 0 on success, negative error code on failure.
> + */
> +static int loongson_canfd_insert_frame(struct loongson_canfd_priv *priv,
> +				       const struct canfd_frame *cf, u8 buf,
> +				       bool isfdf)
> +{
> +	u32 frame_hdr0, frame_hdr1 = 0;
> +	int ret;
> +
> +	if (buf >= LOONGSON_CANFD_TXBUF_NUM)
> +		return -EINVAL;
> +
> +	if (!loongson_canfd_txbuf_is_writable(priv, buf))
> +		return -EBUSY;
> +
> +	if (cf->can_id & CAN_EFF_FLAG) {
> +		frame_hdr0 = cf->can_id & CAN_EFF_MASK;
> +		frame_hdr0 |= REG_FRAME_META0_XDT;
> +	} else {
> +		frame_hdr0 = FIELD_PREP(REG_FRAME_META0_ID_BASE,
> +					cf->can_id & CAN_SFF_MASK);
> +	}
> +
> +	if (cf->can_id & CAN_RTR_FLAG)
> +		frame_hdr0 |= REG_FRAME_META0_RTR;
> +
> +	if (isfdf) {
> +		frame_hdr1 = REG_FRAME_META1_FDF;
> +		if (cf->flags & CANFD_BRS)
> +			frame_hdr1 |= REG_FRAME_META1_BRS;
> +		frame_hdr1 |= FIELD_PREP(REG_FRAME_META1_DLC,
> +					 can_fd_len2dlc(cf->len));
> +	} else {
> +		/*
> +		 * Classic CAN: can_get_cc_dlc() honours CC_LEN8_DLC so
> +		 * len8_dlc can request DLC 9..15 for len == 8.
> +		 */
> +		struct can_frame *ccf = (struct can_frame *)cf;
> +
> +		frame_hdr1 |= FIELD_PREP(REG_FRAME_META1_DLC,
> +					 can_get_cc_dlc(ccf, priv->can.ctrlmode));
> +	}
> +
> +	ret = regmap_write(priv->regmap, LOONGSON_CANFD_TX_SEL, buf);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_write(priv->regmap,
> +			   LOONGSON_CANFD_TX_DATA_1 + LOONGSON_CANFD_FRAME_META0,
> +			   frame_hdr0);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_write(priv->regmap,
> +			   LOONGSON_CANFD_TX_DATA_1 + LOONGSON_CANFD_FRAME_META1,
> +			   frame_hdr1);
> +	if (ret)
> +		return ret;
> +
> +	/* RTR frames carry no payload */
> +	if (cf->can_id & CAN_RTR_FLAG)
> +		return 0;
> +
> +	for (unsigned int i = 0; i < cf->len; i += LOONGSON_CANFD_DW_BYTE) {
> +		unsigned int remain = cf->len - i;
> +		u32 word;
> +
> +		if (remain >= LOONGSON_CANFD_DW_BYTE) {
> +			word = get_unaligned_le32(cf->data + i);
> +		} else {
> +			u8 buf[LOONGSON_CANFD_DW_BYTE] = { 0 };
> +
> +			memcpy(buf, cf->data + i, remain);
> +			word = get_unaligned_le32(buf);
> +		}
> +
> +		ret = regmap_write(priv->regmap,
> +				   LOONGSON_CANFD_TX_DATA_1 +
> +				   LOONGSON_CANFD_FRAME_DB_1 + i,
> +				   word);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * loongson_canfd_hdr_plausible() - Decide whether a header pair is real
> + * @hdr0: META0 word
> + * @hdr1: META1 word
> + *
> + * Cross-checks META0/META1 field widths against protocol limits and
> + * validates RWCNT against the frame type. The RTR check must stay
> + * here: this is also used as a DMA resync probe and needs the full
> + * discriminator to avoid mistaking a payload word for a header.
> + *
> + * Return: true if the pair is consistent with a real frame header.
> + */
> +static bool loongson_canfd_hdr_plausible(u32 hdr0, u32 hdr1)
> +{
> +	u32 rwcnt  = FIELD_GET(REG_FRAME_META1_RWCNT, hdr1);
> +	u32 dlc    = FIELD_GET(REG_FRAME_META1_DLC,   hdr1);
> +	bool isfd  = !!(hdr1 & REG_FRAME_META1_FDF);
> +	bool isrtr = !!(hdr0 & REG_FRAME_META0_RTR);
> +	u32 payload_len, expected_rwcnt;
> +
> +	/* 2 header words + payload, within CAN FD limits */
> +	if (rwcnt < 2 || rwcnt > 2 + CANFD_MAX_DLEN / LOONGSON_CANFD_DW_BYTE)
> +		return false;
> +
> +	/* RTR is a Classic CAN concept */
> +	if (isfd && isrtr)
> +		return false;
> +
> +	/* Standard ID fits in 11 bits */
> +	if (!(hdr0 & REG_FRAME_META0_XDT) &&
> +	    FIELD_GET(REG_FRAME_META0_ID_EXT, hdr0))
> +		return false;
> +
> +	/* RTR frames carry no payload */
> +	if (isrtr)
> +		return rwcnt == 2;
> +
> +	/*
> +	 * RWCNT and DLC are independent fields; a real data frame always
> +	 * satisfies rwcnt == 2 + DIV_ROUND_UP(payload_len, 4).
> +	 */
> +	if (isfd)
> +		payload_len = can_fd_dlc2len(dlc);
> +	else
> +		payload_len = min_t(u32, dlc, CAN_MAX_DLEN);
> +
> +	expected_rwcnt = 2 + DIV_ROUND_UP(payload_len, LOONGSON_CANFD_DW_BYTE);
> +	return rwcnt == expected_rwcnt;
> +}
> +
> +/**
> + * loongson_canfd_rx_note_bad() - Account a malformed frame and resync the FIFO
> + * @ndev: Network device
> + *
> + * When a header fails validation in FIFO poll mode, its RWCNT field cannot
> + * be trusted. Drain the hardware FIFO until it reports empty so the next
> + * frame starts cleanly at a header boundary.
> + */
> +static void loongson_canfd_rx_note_bad(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	u32 guard = LOONGSON_CANFD_RXBUF_WORDS;
> +	u32 data;
> +
> +	ndev->stats.rx_dropped++;
> +
> +	while (guard-- && !loongson_canfd_rx_is_empty_fifo(priv))
> +		regmap_read(priv->regmap, LOONGSON_CANFD_RX_DATA, &data);
> +}
> +
> +/**
> + * loongson_canfd_rx_hdr_valid() - Validate a frame header pair
> + * @ndev: Network device
> + * @d: Output descriptor, filled with all parsed fields
> + *
> + * Reads and sanity-checks the two header words. On failure, the caller
> + * is responsible for resynchronizing the RX stream.
> + *
> + * Return: true if the header is valid, false otherwise.
> + */
> +static bool loongson_canfd_rx_hdr_valid(struct net_device *ndev,
> +					struct loongson_canfd_rx_desc *d)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +
> +	d->hdr0 = loongson_canfd_read_rx_word_fifo(priv);
> +	d->hdr1 = loongson_canfd_read_rx_word_fifo(priv);
> +
> +	d->rwcnt = FIELD_GET(REG_FRAME_META1_RWCNT, d->hdr1);
> +	if (d->rwcnt < 2)
> +		return false;
> +
> +	d->dbcnt = (d->rwcnt - 2) * LOONGSON_CANFD_DW_BYTE;
> +	if (d->dbcnt > CANFD_MAX_DLEN)
> +		return false;
> +
> +	d->is_can_fd = !!(d->hdr1 & REG_FRAME_META1_FDF);
> +	d->is_rtr = !!(d->hdr0 & REG_FRAME_META0_RTR);
> +
> +	/* Classic CAN cannot exceed 8 bytes; oversized dbcnt would overflow */
> +	if (!d->is_can_fd && d->dbcnt > CAN_MAX_DLEN)
> +		return false;
> +
> +	/* Reject payload words that happen to sit at a header boundary */
> +	if (!loongson_canfd_hdr_plausible(d->hdr0, d->hdr1))
> +		return false;
> +
> +	return true;
> +}
> +
> +/**
> + * loongson_canfd_rx_deliver() - Build and deliver the skb for one frame
> + * @ndev: Network device
> + * @d: Validated frame descriptor
> + *
> + * Return: 0 on success, -ENOMEM if skb allocation failed.
> + */
> +static int loongson_canfd_rx_deliver(struct net_device *ndev,
> +				     const struct loongson_canfd_rx_desc *d)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	struct net_device_stats *stats = &ndev->stats;
> +	struct canfd_frame *cfd;
> +	struct can_frame *ccf;
> +	struct sk_buff *skb;
> +	u32 dlc, i;
> +
> +	if (d->is_can_fd) {
> +		skb = alloc_canfd_skb(ndev, &cfd);
> +	} else {
> +		skb = alloc_can_skb(ndev, &ccf);
> +		cfd = (struct canfd_frame *)ccf;
> +	}
> +
> +	if (unlikely(!skb))
> +		return -ENOMEM;
> +
> +	if (d->hdr0 & REG_FRAME_META0_XDT)
> +		cfd->can_id = (d->hdr0 & CAN_EFF_MASK) | CAN_EFF_FLAG;
> +	else
> +		cfd->can_id = FIELD_GET(REG_FRAME_META0_ID_BASE, d->hdr0) &
> +			      CAN_SFF_MASK;
> +
> +	if (d->is_can_fd) {
> +		if (d->hdr1 & REG_FRAME_META1_BRS)
> +			cfd->flags |= CANFD_BRS;
> +		if (d->hdr0 & REG_FRAME_META0_ESI)
> +			cfd->flags |= CANFD_ESI;
> +	} else if (d->is_rtr) {
> +		cfd->can_id |= CAN_RTR_FLAG;
> +	}
> +
> +	dlc = FIELD_GET(REG_FRAME_META1_DLC, d->hdr1);
> +	if (d->is_can_fd)
> +		cfd->len = can_fd_dlc2len(dlc);
> +	else
> +		can_frame_set_cc_len(ccf, dlc, priv->can.ctrlmode);
> +
> +	/*
> +	 * dbcnt is authoritative. Clamp len to it so uninitialized skb
> +	 * bytes are never exposed; RTR frames carry no payload and are
> +	 * the exception.
> +	 */
> +	if (!d->is_rtr && unlikely(cfd->len > d->dbcnt))
> +		cfd->len = d->dbcnt;
> +
> +	for (i = 0; i < d->dbcnt; i += LOONGSON_CANFD_DW_BYTE)
> +		put_unaligned_le32(loongson_canfd_read_rx_word_fifo(priv),
> +				   cfd->data + i);
> +
> +	if (!d->is_rtr)
> +		stats->rx_bytes += cfd->len;
> +	stats->rx_packets++;
> +
> +	netif_receive_skb(skb);
> +
> +	return 0;
> +}
> +
> +/**
> + * loongson_canfd_rx_one_frame_fifo() - Process one RX step in FIFO mode
> + * @ndev: Network device
> + *
> + * Reads one frame header, validates it, and delivers the frame.
> + * Malformed frames are dropped and accounted internally.
> + *
> + * Return: 1 - one frame consumed (delivered or dropped on purpose)
> + */
> +static int loongson_canfd_rx_one_frame_fifo(struct net_device *ndev)
> +{
> +	struct loongson_canfd_rx_desc d;
> +	int ret;
> +
> +	if (!loongson_canfd_rx_hdr_valid(ndev, &d)) {
> +		loongson_canfd_rx_note_bad(ndev);
> +		return 1;
> +	}
> +
> +	ret = loongson_canfd_rx_deliver(ndev, &d);
> +	if (ret == -ENOMEM) {
> +		struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +		u32 words = d.dbcnt / LOONGSON_CANFD_DW_BYTE;
> +		u32 data;
> +
> +		ndev->stats.rx_dropped++;
> +		while (words-- && !loongson_canfd_rx_is_empty_fifo(priv))
> +			regmap_read(priv->regmap, LOONGSON_CANFD_RX_DATA, &data);
> +	}
> +
> +	return 1;
> +}
> +
> +/**
> + * loongson_canfd_rx_overrun_event() - Account and clear a hardware RX overrun
> + * @ndev: Network device
> + *
> + * Called from NAPI context (DOI is masked in the hard IRQ and deferred
> + * here), so there is no concurrency with the ISR and error frames can be
> + * delivered directly via netif_receive_skb(). DOR is sticky and cleared
> + * with REG_CMD_CDO.
> + *
> + * Return: true if DOR was latched and has been cleared, false if
> + *         this was a stale DOI (no live DOR).
> + */
> +static bool loongson_canfd_rx_overrun_event(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	struct net_device_stats *stats = &ndev->stats;
> +	struct can_frame *cf;
> +	struct sk_buff *skb;
> +	u32 stat;
> +
> +	/* DOR is the authoritative sticky flag, DOI is only a hint */
> +	regmap_read(priv->regmap, LOONGSON_CANFD_STAT, &stat);
> +	if (!(stat & REG_STAT_DOR))
> +		return false;
> +
> +	stats->rx_over_errors++;
> +	stats->rx_errors++;
> +
> +	if (net_ratelimit())
> +		netdev_err(ndev, "Rx Overflow\n");
> +
> +	/*
> +	 * Overrun is a controller condition, not a bus error: report it
> +	 * as CAN_ERR_CRTL/CAN_ERR_CRTL_RX_OVERFLOW. A failed allocation
> +	 * only loses the notification.
> +	 */
> +	skb = alloc_can_err_skb(ndev, &cf);
> +	if (skb) {
> +		cf->can_id |= CAN_ERR_CRTL;
> +		cf->data[1] = CAN_ERR_CRTL_RX_OVERFLOW;
> +
> +		/* NAPI context: deliver directly, no backlog detour */
> +		netif_receive_skb(skb);
> +	}
> +
> +	regmap_write(priv->regmap, LOONGSON_CANFD_CMD, REG_CMD_CDO);
> +
> +	return true;
> +}
> +
> +/**
> + * loongson_canfd_get_fault_state() - Read fault confinement state
> + * @ndev: Network device
> + *
> + * Return: Current CAN state (ACTIVE, WARNING, PASSIVE, BUS_OFF).
> + */
> +static enum can_state loongson_canfd_get_fault_state(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	enum can_state sts = CAN_STATE_ERROR_PASSIVE;
> +	u32 fstat, ewl, erl, rec_tec, max_tec;
> +
> +	regmap_read(priv->regmap, LOONGSON_CANFD_FSTAT, &fstat);
> +
> +	switch (FIELD_GET(REG_FSTAT_MASK, fstat)) {
> +	case REG_FSTAT_ERA:
> +		regmap_read(priv->regmap, LOONGSON_CANFD_ERL, &erl);
> +		regmap_read(priv->regmap, LOONGSON_CANFD_ERC, &rec_tec);
> +
> +		ewl = FIELD_GET(REG_ERL_EW, erl);
> +		max_tec = max(FIELD_GET(REG_ERC_REC, rec_tec),
> +			      FIELD_GET(REG_ERC_TEC, rec_tec));
> +
> +		if (ewl > max_tec)
> +			sts = CAN_STATE_ERROR_ACTIVE;
> +		else
> +			sts = CAN_STATE_ERROR_WARNING;
> +		break;
> +	case REG_FSTAT_ERP:
> +		sts = CAN_STATE_ERROR_PASSIVE;
> +		break;
> +	case REG_FSTAT_BOF:
> +		sts = CAN_STATE_BUS_OFF;
> +		break;
> +	default:
> +		netdev_err(ndev, "Invalid error state\n");
> +		break;
> +	}
> +
> +	return sts;
> +}
> +
> +/**
> + * loongson_canfd_get_bec() - Read error counters
> + * @priv: Driver private data
> + * @bec: Structure to fill with TX/RX error counts
> + */
> +static void loongson_canfd_get_bec(struct loongson_canfd_priv *priv,
> +				   struct can_berr_counter *bec)
> +{
> +	u32 erc;
> +
> +	regmap_read(priv->regmap, LOONGSON_CANFD_ERC, &erc);
> +	bec->rxerr = FIELD_GET(REG_ERC_REC, erc);
> +	bec->txerr = FIELD_GET(REG_ERC_TEC, erc);
> +}
> +
> +/**
> + * loongson_canfd_bec_to_state() - Derive per-direction CAN state from counters
> + * @new_state: Overall controller fault state
> + * @err_cnt: TX or RX error counter value
> + *
> + * Return: CAN state for the given direction.
> + */
> +static enum can_state loongson_canfd_bec_to_state(enum can_state new_state,
> +						  u16 err_cnt)
> +{
> +	if (new_state == CAN_STATE_BUS_OFF)
> +		return CAN_STATE_BUS_OFF;
> +
> +	if (err_cnt >= CAN_ERROR_PASSIVE_THRESHOLD)
> +		return CAN_STATE_ERROR_PASSIVE;
> +
> +	if (err_cnt >= CAN_ERROR_WARNING_THRESHOLD)
> +		return CAN_STATE_ERROR_WARNING;
> +
> +	return CAN_STATE_ERROR_ACTIVE;
> +}
> +
> +/**
> + * loongson_canfd_report_state_change() - Report a CAN state transition
> + * @ndev: Network device
> + * @new_state: New CAN state reported by the controller
> + * @bec: Current error counters (used to fill the error frame)
> + *
> + * Uses the SocketCAN core helper can_change_state() to update state,
> + * statistics, and populate the control error frame uniformly.
> + */
> +static void loongson_canfd_report_state_change(struct net_device *ndev,
> +					       enum can_state new_state,
> +					       const struct can_berr_counter *bec)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	enum can_state old_state = priv->can.state;
> +	enum can_state tx_state, rx_state;
> +	struct can_frame *cf = NULL;
> +	struct sk_buff *skb;
> +
> +	if (old_state == new_state)
> +		return;
> +
> +	netdev_info(ndev, "state changes from %s to %s\n",
> +		    can_get_state_str(old_state), can_get_state_str(new_state));
> +
> +	skb = alloc_can_err_skb(ndev, &cf);
> +
> +	tx_state = loongson_canfd_bec_to_state(new_state, bec->txerr);
> +	rx_state = loongson_canfd_bec_to_state(new_state, bec->rxerr);
> +
> +	/* Updates priv->can.state, can_stats, and populates cf even if skb is NULL */
> +	can_change_state(ndev, cf, tx_state, rx_state);
> +
> +	if (new_state == CAN_STATE_BUS_OFF) {
> +		netif_stop_queue(ndev);
> +		loongson_canfd_chip_stop(ndev);
> +		can_bus_off(ndev);
> +	} else {
> +		if (old_state == CAN_STATE_BUS_OFF) {
> +			netif_carrier_on(ndev);
> +			netif_wake_queue(ndev);
> +		}
> +		if (skb) {
> +			cf->can_id |= CAN_ERR_CRTL | CAN_ERR_CNT;
> +			if (new_state == CAN_STATE_ERROR_ACTIVE)
> +				cf->data[1] = CAN_ERR_CRTL_ACTIVE;
> +			cf->data[6] = bec->txerr;
> +			cf->data[7] = bec->rxerr;
> +		}
> +	}
> +
> +	if (skb)
> +		netif_rx(skb);
> +}
> +
> +/**
> + * loongson_canfd_update_state_after_rxtx() - Sync state when error counters drop
> + * @ndev: Network device
> + *
> + * The controller raises FCSI/EWLI when error counters cross thresholds upward,
> + * but does not assert an interrupt when counters decay back below the warning
> + * or passive limits. Check hardware state after successful RX/TX progress.
> + */
> +static void loongson_canfd_update_state_after_rxtx(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	enum can_state cur = READ_ONCE(priv->can.state);
> +	struct can_berr_counter bec;
> +	enum can_state hw_state;
> +
> +	if (cur != CAN_STATE_ERROR_WARNING && cur != CAN_STATE_ERROR_PASSIVE)
> +		return;
> +
> +	guard(spinlock_irqsave)(&priv->tx_lock);
> +
> +	hw_state = loongson_canfd_get_fault_state(ndev);
> +	if (hw_state < priv->can.state) {
> +		loongson_canfd_get_bec(priv, &bec);
> +		loongson_canfd_report_state_change(ndev, hw_state, &bec);
> +	}
> +}
> +
> +/**
> + * loongson_canfd_rx_napi_done() - Complete NAPI and re-arm the RX interrupt
> + * @napi: NAPI instance
> + * @can_complete: True if the poll loop stopped before exhausting quota
> + * @work_done: Number of frames processed during this poll
> + *
> + * The RX interrupt is re-armed only after the loop actually quiesced;
> + * a quota-limited exit keeps NAPI scheduled to poll again.
> + */
> +static void loongson_canfd_rx_napi_done(struct napi_struct *napi,
> +					bool can_complete, int work_done)
> +{
> +	struct net_device *ndev = napi->dev;
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +
> +	if (!can_complete)
> +		return;
> +
> +	/*
> +	 * Flush any RX overrun latched while DOI was masked during NAPI.
> +	 * DOR is sticky and the handler is idempotent.
> +	 */
> +	loongson_canfd_rx_overrun_event(ndev);

[Severity: Medium]
Can RX overruns go unreported for as long as the bus stays busy?

loongson_canfd_rx_napi_done() in loongson_canfd.c returns early when
can_complete is false, so loongson_canfd_rx_overrun_event() only runs
once a poll finds the FIFO empty. If traffic keeps every poll at its
full quota, DOR is never cleared with REG_CMD_CDO. rx_over_errors,
rx_errors and the CAN_ERR_CRTL_RX_OVERFLOW frame are then delayed until
the load drops, and all overruns in that period count as one. That is
the situation where user space most needs to know about lost frames.

There is also a smaller accounting issue. When the overrun handler does
run, it passes an error skb to netif_receive_skb(), but that skb is not
added to work_done. napi_complete_done() and the return value of
loongson_canfd_rx_napi() are therefore one short.

Could the DOR check move into loongson_canfd_rx_napi() so that it runs
on every poll, with the error frame counted in work_done? If that count
reaches the quota, the poll must not call napi_complete_done().

> +
> +	if (work_done > 0)
> +		loongson_canfd_update_state_after_rxtx(ndev);
> +
> +	if (!napi_complete_done(napi, work_done))
> +		return;
> +
> +	/* Quiescent: unmask RBNEI for the next empty -> non-empty edge */
> +	regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK,
> +		     FIELD_PREP(REG_INT_MASK_CLR, REG_INT_STAT_RBNEI));
> +
> +	/*
> +	 * Re-check after unmasking RBNEI to close the race window where a
> +	 * new frame arrived in the hardware FIFO between our emptiness check
> +	 * and unmasking the interrupt.
> +	 */
> +	if (!loongson_canfd_rx_is_empty_fifo(priv))
> +		napi_schedule(napi);
> +}
> +
> +/**
> + * loongson_canfd_rx_napi() - NAPI poll routine for RX
> + * @napi: NAPI structure
> + * @quota: Maximum number of frames to process
> + *
> + * Drains frames directly from the hardware RX FIFO until either the FIFO
> + * becomes empty or @quota is reached.
> + *
> + * Return: Number of frames processed.
> + */
> +static int loongson_canfd_rx_napi(struct napi_struct *napi, int quota)
> +{
> +	struct net_device *ndev = napi->dev;
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	bool can_complete = false;
> +	int work_done = 0, ret;
> +
> +	while (work_done < quota) {
> +		/* Hardware RX FIFO is empty */
> +		if (loongson_canfd_rx_is_empty_fifo(priv)) {
> +			can_complete = true;
> +			break;
> +		}
> +
> +		ret = loongson_canfd_rx_one_frame_fifo(ndev);
> +		if (ret == 1)
> +			work_done++;
> +	}
> +
> +	loongson_canfd_rx_napi_done(napi, can_complete, work_done);
> +
> +	return work_done;
> +}
> +
> +/**
> + * loongson_canfd_get_berr_counter() - Get error counter (callback)
> + * @ndev: Network device
> + * @bec: Structure to fill
> + *
> + * Return: 0 always.
> + */
> +static int loongson_canfd_get_berr_counter(const struct net_device *ndev,
> +					   struct can_berr_counter *bec)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +
> +	loongson_canfd_get_bec(priv, bec);
> +	return 0;
> +}
> +
> +/**
> + * loongson_canfd_report_bus_error() - Report a bus error event
> + * @ndev: Network device
> + *
> + * Accounts the event and emits the corresponding CAN error frame.
> + */
> +static void loongson_canfd_report_bus_error(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	struct net_device_stats *stats = &ndev->stats;
> +	struct can_frame *cf;
> +	struct sk_buff *skb;
> +
> +	priv->can.can_stats.bus_error++;
> +	stats->rx_errors++;
> +
> +	skb = alloc_can_err_skb(ndev, &cf);
> +	if (!skb)
> +		return;
> +
> +	cf->can_id |= CAN_ERR_PROT | CAN_ERR_BUSERROR;
> +	cf->data[2] = CAN_ERR_PROT_UNSPEC;
> +	cf->data[3] = CAN_ERR_PROT_LOC_UNSPEC;
> +
> +	netif_rx(skb);
> +}
> +
> +/**
> + * loongson_canfd_report_arb_lost() - Report an arbitration lost event
> + * @ndev: Network device
> + *
> + * Accounts the event and emits the corresponding CAN error frame.
> + */
> +static void loongson_canfd_report_arb_lost(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	struct can_frame *cf;
> +	struct sk_buff *skb;
> +
> +	priv->can.can_stats.arbitration_lost++;
> +
> +	skb = alloc_can_err_skb(ndev, &cf);
> +	if (!skb)
> +		return;
> +
> +	cf->can_id |= CAN_ERR_LOSTARB;
> +	cf->data[0] = CAN_ERR_LOSTARB_UNSPEC;
> +
> +	netif_rx(skb);
> +}
> +
> +/**
> + * loongson_canfd_err_interrupt() - Handle error interrupts
> + * @ndev: Network device
> + * @isr: Interrupt status register value
> + *
> + * Dispatches error events to their respective handlers. Interrupt mask
> + * restoration is handled by the caller when the controller remains enabled.
> + */
> +static void loongson_canfd_err_interrupt(struct net_device *ndev, u32 isr)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	struct can_berr_counter bec;
> +	u32 capt, alc;
> +
> +	loongson_canfd_get_bec(priv, &bec);
> +	regmap_read(priv->regmap, LOONGSON_CANFD_ERR_CAPT, &capt);
> +	regmap_read(priv->regmap, LOONGSON_CANFD_ALC, &alc);
> +
> +	if (net_ratelimit())
> +		netdev_info(ndev, "%s: ISR 0x%08x, rxerr %d, txerr %d, error type %lu, pos %lu, ALC id_field %lu, bit %lu\n",
> +			    __func__, isr, bec.rxerr, bec.txerr,
> +			    FIELD_GET(REG_ERR_CAPT_TYPE, capt),
> +			    FIELD_GET(REG_ERR_CAPT_POS, capt),
> +			    FIELD_GET(REG_ALC_ID_FIELD, alc),
> +			    FIELD_GET(REG_ALC_BIT_POS, alc));
> +
> +	if (isr & (REG_INT_STAT_FCSI | REG_INT_STAT_EWLI)) {
> +		enum can_state state;
> +
> +		guard(spinlock_irqsave)(&priv->tx_lock);
> +
> +		state = loongson_canfd_get_fault_state(ndev);
> +		loongson_canfd_get_bec(priv, &bec);
> +
> +		/*
> +		 * FCSI is latched on reset -> Error Active, but that is
> +		 * not a protocol-visible transition: filter it out.
> +		 */
> +		if (priv->can.state != state)
> +			loongson_canfd_report_state_change(ndev, state, &bec);
> +	}
> +
> +	if (isr & REG_INT_STAT_ALI) {
> +		netdev_dbg(ndev, "Arbitration lost interrupt\n");
> +		loongson_canfd_report_arb_lost(ndev);
> +	}
> +
> +	if (isr & REG_INT_STAT_BEI) {
> +		netdev_dbg(ndev, "Bus error interrupt\n");
> +		loongson_canfd_report_bus_error(ndev);
> +	}
> +}
> +
> +/**
> + * loongson_canfd_tx_interrupt() - Handle TX completion interrupt
> + * @ndev: Network device
> + *
> + * For each completed TX buffer: TX_BS_VALID echoes the skb (with an
> + * optional HW TX timestamp) and counts it sent; TX_BS_FAIL and
> + * TX_BS_CANCEL free the skb as dropped. Clears the completion record
> + * per slot and wakes the queue if a buffer became free.
> + */
> +static void loongson_canfd_tx_interrupt(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	struct net_device_stats *stats = &ndev->stats;
> +	bool processed = false, tx_ok = false;
> +	u32 tx_frame_cnt, tx_stat, dummy_len;
> +	enum loongson_canfd_txbuf_sts sts;
> +
> +	guard(spinlock_irqsave)(&priv->tx_lock);
> +
> +	regmap_read(priv->regmap, LOONGSON_CANFD_TX_STAT, &tx_stat);
> +
> +	for (unsigned int buf_id = 0; buf_id < LOONGSON_CANFD_TXBUF_NUM; buf_id++) {
> +		sts = loongson_canfd_get_txbuf_sts(priv, buf_id);
> +
> +		if (sts == TX_BS_IDLE) {
> +			/* BRP set: hardware still queued/arbitrating */
> +			if (tx_stat & BIT(buf_id))
> +				continue;
> +
> +			/*
> +			 * Hardware is idle but echo_skb is occupied (lost interrupt).
> +			 * Free it, but do not issue SR_CLEAN on an idle slot: it can
> +			 * fake a command interrupt and cause a storm.
> +			 */
> +			if (priv->can.echo_skb[buf_id]) {
> +				netdev_warn(ndev,
> +					    "TX buf %u idle but echo_skb occupied, force free\n",
> +					    buf_id);
> +				can_free_echo_skb(ndev, buf_id, NULL);
> +				stats->tx_dropped++;
> +			}
> +			continue;
> +		}
> +
> +		processed = true;
> +		switch (sts) {
> +		case TX_BS_VALID:
> +			dummy_len = can_get_echo_skb(ndev, buf_id, NULL);
> +			(void)dummy_len;
> +			stats->tx_bytes += priv->tx_len[buf_id];
> +			stats->tx_packets++;
> +			tx_ok = true;
> +			break;
> +		case TX_BS_FAIL:
> +			regmap_read(priv->regmap, LOONGSON_CANFD_TX_FR_CNT, &tx_frame_cnt);
> +			netdev_dbg(ndev, "TX buffer in FAIL state, TX frame count: %d\n",
> +				   tx_frame_cnt);
> +			can_free_echo_skb(ndev, buf_id, NULL);
> +			stats->tx_dropped++;
> +			break;
> +		case TX_BS_CANCEL:
> +			netdev_dbg(ndev, "TX buffer in CANCEL state\n");
> +			can_free_echo_skb(ndev, buf_id, NULL);
> +			stats->tx_dropped++;
> +			break;
> +		default:
> +			netdev_dbg(ndev, "Unexpected TX status: %d\n", sts);
> +			break;
> +		}
> +
> +		/* Clear the completion record only for finished slots */
> +		if (loongson_canfd_set_txbuf_cmd(ndev, TXT_CMD_SR_CLEAN, buf_id))
> +			netdev_warn(ndev, "Failed to clear TX buffer %u status\n", buf_id);
> +	}
> +
> +	if (!processed)
> +		netdev_warn_once(ndev, "Spurious TX interrupt\n");
> +
> +	if (tx_ok && unlikely(priv->can.state == CAN_STATE_ERROR_WARNING ||
> +			      priv->can.state == CAN_STATE_ERROR_PASSIVE)) {
> +		enum can_state hw_state = loongson_canfd_get_fault_state(ndev);
> +
> +		if (hw_state < priv->can.state) {
> +			struct can_berr_counter bec;
> +
> +			loongson_canfd_get_bec(priv, &bec);
> +			loongson_canfd_report_state_change(ndev, hw_state, &bec);
> +		}
> +	}
> +
> +	if (loongson_canfd_txbuf_freed(priv))
> +		netif_wake_queue(ndev);
> +}
> +
> +/**
> + * loongson_canfd_interrupt() - Main interrupt handler
> + * @irq: IRQ number
> + * @dev_id: Device identifier (net_device)
> + *
> + * Return: IRQ_HANDLED if interrupt was handled, IRQ_NONE otherwise.
> + */
> +static irqreturn_t loongson_canfd_interrupt(int irq, void *dev_id)
> +{
> +	struct net_device *ndev = (struct net_device *)dev_id;
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	u32 isr, imask;
> +
> +	for (unsigned int loops = 0; loops < LOONGSON_CANFD_IRQ_LOOP_MAX; loops++) {
> +		regmap_read(priv->regmap, LOONGSON_CANFD_INT_STAT, &isr);
> +		if (!isr) {
> +			if (loops)
> +				return IRQ_HANDLED;
> +			else
> +				return IRQ_NONE;
> +		}
> +
> +		/*
> +		 * Handle error and state-change interrupts first: if the
> +		 * controller transitions to Bus-Off and is stopped, exit
> +		 * immediately without unmasking or processing stale events.
> +		 */
> +		imask = isr & REG_INT_STAT_ERRORI;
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
> +
> +		if (isr & REG_INT_STAT_RBNEI) {
> +			loongson_canfd_irq_mask_ack(priv, REG_INT_STAT_RBNEI);
> +
> +			napi_schedule(&priv->napi);
> +		}
> +
> +		if (isr & REG_INT_STAT_TXBHCI) {
> +			loongson_canfd_irq_mask_ack(priv, REG_INT_STAT_TXBHCI);
> +
> +			loongson_canfd_tx_interrupt(ndev);
> +			regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK,
> +				     FIELD_PREP(REG_INT_MASK_CLR, REG_INT_STAT_TXBHCI));
> +		}
> +
> +		if (isr & REG_INT_STAT_DOI) {
> +			/* Mask DOI and defer handling to NAPI to prevent IRQ storm */
> +			loongson_canfd_irq_mask_ack(priv, REG_INT_STAT_DOI);
> +			napi_schedule(&priv->napi);
> +		}
> +	}
> +
> +	netdev_err(ndev, "Interrupt loop timeout, state: 0x%x\n", isr);
> +
> +	if (isr & REG_INT_STAT_TXBHCI) {
> +		for (unsigned int i = 0; i < LOONGSON_CANFD_TXBUF_NUM; i++) {
> +			u32 sts = loongson_canfd_get_txbuf_sts(priv, i);
> +
> +			netdev_err(ndev, "TX buf %d status: 0x%x\n", i, sts);
> +		}
> +	}
> +
> +	loongson_canfd_disable_interrupts(priv);
> +
> +	return IRQ_HANDLED;
> +}
> +
> +/**
> + * loongson_canfd_start_xmit() - Transmit a CAN frame
> + * @skb: Socket buffer
> + * @ndev: Network device
> + *
> + * Return: NETDEV_TX_OK on success, NETDEV_TX_BUSY if queue full.
> + */
> +static netdev_tx_t loongson_canfd_start_xmit(struct sk_buff *skb, struct net_device *ndev)
> +{
> +	struct canfd_frame *cf = (struct canfd_frame *)skb->data;
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	int buf_id, ret;
> +
> +	if (can_dev_dropped_skb(ndev, skb))
> +		return NETDEV_TX_OK;
> +
> +	guard(spinlock_irqsave)(&priv->tx_lock);
> +
> +	if (unlikely(!loongson_canfd_txbuf_freed(priv))) {
> +		netif_stop_queue(ndev);
> +		netdev_dbg(ndev, "No free TX buffer while queue was awake!\n");
> +		return NETDEV_TX_BUSY;
> +	}
> +
> +	buf_id = loongson_canfd_find_free_txbuf(priv);

[Severity: Low]
This isn't a correctness bug, but could the number of TX_STAT reads
under tx_lock be reduced in loongson_canfd.c?

loongson_canfd_start_xmit() calls loongson_canfd_txbuf_freed(), which
runs loongson_canfd_find_free_txbuf() and throws the index away, and
then calls loongson_canfd_find_free_txbuf() again here. After that,
loongson_canfd_insert_frame() calls loongson_canfd_txbuf_is_writable(),
which reads TX_STAT twice more for the buffer that was just found free
under the same lock. A single lookup would cover all of this.

loongson_canfd_tx_interrupt() has a similar pattern. It reads TX_STAT
into tx_stat, which already holds the BRP and BS fields of all eight
buffers, but then calls loongson_canfd_get_txbuf_sts() for each buffer
and reads the register eight more times.

Together that is 11 avoidable MMIO reads for a frame that gets its own
completion interrupt, all with interrupts disabled. Each one also takes
the internal regmap lock.

Are the per-buffer reads in the interrupt handler meant to catch slots
that complete during the loop? If so, a comment would help. Otherwise,
could the BS fields be taken from tx_stat?

> +	if (buf_id < 0) {
> +		netif_stop_queue(ndev);
> +		netdev_dbg(ndev, "No writable TX buffer, stopping queue\n");
> +		return NETDEV_TX_BUSY;
> +	}
> +
> +	ret = loongson_canfd_insert_frame(priv, cf, buf_id, can_is_canfd_skb(skb));
> +	if (ret) {
> +		netdev_err(ndev, "Failed to insert frame into TX buffer: %d\n", ret);
> +		dev_kfree_skb_any(skb);
> +		ndev->stats.tx_dropped++;
> +		return NETDEV_TX_OK;
> +	}
> +
> +	priv->tx_len[buf_id] = (cf->can_id & CAN_RTR_FLAG) ? 0 : cf->len;
> +	can_put_echo_skb(skb, ndev, buf_id, 0);
> +
> +	ret = loongson_canfd_set_txbuf_cmd(ndev, TXT_CMD_ADD, buf_id);
> +	if (ret) {
> +		netdev_err(ndev, "Failed to start TX buffer %d: %d\n",
> +			   buf_id, ret);
> +		can_free_echo_skb(ndev, buf_id, NULL);
> +		ndev->stats.tx_dropped++;
> +		return NETDEV_TX_OK;
> +	}
> +
> +	if (!loongson_canfd_txbuf_freed(priv))
> +		netif_stop_queue(ndev);
> +
> +	return NETDEV_TX_OK;
> +}
> +
> +/**
> + * loongson_canfd_open() - Open the network device
> + * @ndev: Network device
> + *
> + * Return: 0 on success, negative error on failure.
> + */
> +static int loongson_canfd_open(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	int ret;
> +
> +	loongson_canfd_reset(ndev);
> +
> +	ret = open_candev(ndev);
> +	if (ret) {
> +		netdev_warn(ndev, "open_candev failed\n");
> +		return ret;
> +	}
> +
> +	napi_enable(&priv->napi);
> +	ret = request_irq(ndev->irq, loongson_canfd_interrupt,
> +			  IRQF_SHARED, ndev->name, ndev);
> +	if (ret < 0) {
> +		netdev_err(ndev, "IRQ request failed\n");
> +		goto exit_napi_disable;
> +	}
> +
> +	ret = loongson_canfd_chip_start(ndev);
> +	if (ret < 0) {
> +		netdev_err(ndev, "Chip start failed\n");
> +		goto exit_free_irq;
> +	}
> +
> +	netdev_info(ndev, "Loongson CANFD device registered\n");
> +	netif_start_queue(ndev);
> +
> +	return 0;
> +
> +exit_free_irq:
> +	free_irq(ndev->irq, ndev);
> +exit_napi_disable:
> +	napi_disable(&priv->napi);
> +	close_candev(ndev);
> +	return ret;
> +}
> +
> +/**
> + * loongson_canfd_close() - Close the network device
> + * @ndev: Network device
> + *
> + * Stops the controller and frees the IRQ before cancelling any pending
> + * bus-off restart work and disabling NAPI, ensuring no late interrupt
> + * can re-schedule either during teardown.
> + *
> + * Return: 0 always.
> + */
> +static int loongson_canfd_close(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +
> +	netif_stop_queue(ndev);
> +
> +	loongson_canfd_chip_stop(ndev);
> +	free_irq(ndev->irq, ndev);
> +
> +	cancel_delayed_work_sync(&priv->can.restart_work);
> +	napi_disable(&priv->napi);
> +
> +	close_candev(ndev);
> +
> +	return 0;
> +}
> +
> +static const struct net_device_ops loongson_canfd_netdev_ops = {
> +	.ndo_open           = loongson_canfd_open,
> +	.ndo_stop           = loongson_canfd_close,
> +	.ndo_start_xmit     = loongson_canfd_start_xmit,
> +};
> +
> +static const struct ethtool_ops loongson_canfd_ethtool_ops = {
> +	.get_ts_info = ethtool_op_get_ts_info,
> +};
> +
> +static const struct regmap_range loongson_canfd_reg_table_wr_range[] = {
> +	regmap_reg_range(LOONGSON_CANFD_DEVICE_ID, LOONGSON_CANFD_CONF),
> +	regmap_reg_range(LOONGSON_CANFD_CMD, LOONGSON_CANFD_CMD),
> +	regmap_reg_range(LOONGSON_CANFD_INT_STAT, LOONGSON_CANFD_ERL),
> +	regmap_reg_range(LOONGSON_CANFD_CTR_PRES, LOONGSON_CANFD_CTR_PRES),
> +	regmap_reg_range(LOONGSON_CANFD_SSP_CFG, LOONGSON_CANFD_SSP_CFG),
> +	regmap_reg_range(LOONGSON_CANFD_TS, LOONGSON_CANFD_FLT_CTRL),
> +	regmap_reg_range(LOONGSON_CANFD_TX_CMD, LOONGSON_CANFD_TX_DATA_18),
> +};
> +
> +static const struct regmap_range loongson_canfd_reg_table_rd_range[] = {
> +	regmap_reg_range(LOONGSON_CANFD_DEVICE_ID, LOONGSON_CANFD_STAT),
> +	regmap_reg_range(LOONGSON_CANFD_INT_STAT, LOONGSON_CANFD_BRE),
> +	regmap_reg_range(LOONGSON_CANFD_ERR_CAPT, LOONGSON_CANFD_TX_STAT),
> +	regmap_reg_range(LOONGSON_CANFD_TX_SEL, LOONGSON_CANFD_TX_DATA_18),
> +};
> +
> +static const struct regmap_access_table loongson_canfd_reg_table_wr = {
> +	.yes_ranges = loongson_canfd_reg_table_wr_range,
> +	.n_yes_ranges = ARRAY_SIZE(loongson_canfd_reg_table_wr_range),
> +};
> +
> +static const struct regmap_access_table loongson_canfd_reg_table_rd = {
> +	.yes_ranges = loongson_canfd_reg_table_rd_range,
> +	.n_yes_ranges = ARRAY_SIZE(loongson_canfd_reg_table_rd_range),
> +};
> +
> +static bool loongson_canfd_volatile_reg(struct device *dev, unsigned int reg)
> +{
> +	switch (reg) {
> +	case LOONGSON_CANFD_MODE:
> +	case LOONGSON_CANFD_CONF:
> +	case LOONGSON_CANFD_STAT:
> +	case LOONGSON_CANFD_CMD:
> +	case LOONGSON_CANFD_INT_STAT:
> +	case LOONGSON_CANFD_INT_ENA:
> +	case LOONGSON_CANFD_INT_MASK:
> +	case LOONGSON_CANFD_ERL:
> +	case LOONGSON_CANFD_FSTAT:
> +	case LOONGSON_CANFD_ERC:
> +	case LOONGSON_CANFD_ERR_CAPT:
> +	case LOONGSON_CANFD_ALC:
> +	case LOONGSON_CANFD_TRV_DLY:
> +	case LOONGSON_CANFD_TX_FR_CNT:
> +	case LOONGSON_CANFD_TS:
> +	case LOONGSON_CANFD_RX_STAT:
> +	case LOONGSON_CANFD_RX_DATA:
> +	case LOONGSON_CANFD_TX_STAT:
> +	case LOONGSON_CANFD_TX_CMD:
> +	case LOONGSON_CANFD_TX_SEL:
> +	case LOONGSON_CANFD_TX_DATA_1 ... LOONGSON_CANFD_TX_DATA_18:
> +		return true;
> +	default:
> +		return false;
> +	};
> +}
> +
> +static bool loongson_canfd_precious_reg(struct device *dev, unsigned int reg)
> +{
> +	return reg == LOONGSON_CANFD_RX_DATA;
> +}
> +
> +static const struct regmap_config loongson_canfd_regmap = {
> +	.reg_bits	= 32,
> +	.reg_stride	= 4,
> +	.val_bits	= 32,
> +	.wr_table	= &loongson_canfd_reg_table_wr,
> +	.rd_table	= &loongson_canfd_reg_table_rd,
> +	.precious_reg	= loongson_canfd_precious_reg,
> +	.volatile_reg	= loongson_canfd_volatile_reg,
> +	.max_register	= LOONGSON_CANFD_TX_DATA_18,
> +};
> +
> +/**
> + * loongson_canfd_setup_can_priv() - Fill in can_priv static configuration
> + * @ndev: Network device
> + * @clk_rate: Controller input clock, in Hz
> + *
> + * The whole can_priv configuration is data-only; keeping it out of
> + * probe() makes the resource-acquisition flow easier to follow.
> + */
> +static void loongson_canfd_setup_can_priv(struct net_device *ndev, u32 clk_rate)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +
> +	priv->can.clock.freq = clk_rate;
> +	priv->can.bittiming_const = &loongson_canfd_bit_timing;
> +	priv->can.fd.data_bittiming_const = &loongson_canfd_bit_timing_data;
> +	priv->can.fd.tdc_const = &loongson_canfd_tdc_data;
> +
> +	priv->can.fd.do_set_data_bittiming = loongson_canfd_set_data_bittiming;
> +	priv->can.fd.do_get_auto_tdcv = loongson_canfd_get_auto_tdcv;
> +	priv->can.do_set_mode = loongson_canfd_do_set_mode;
> +	priv->can.do_set_bittiming = loongson_canfd_set_bittiming;
> +	priv->can.do_get_berr_counter = loongson_canfd_get_berr_counter;
> +
> +	priv->can.ctrlmode_supported = CAN_CTRLMODE_LOOPBACK |
> +				       CAN_CTRLMODE_LISTENONLY |
> +				       CAN_CTRLMODE_ONE_SHOT |
> +				       CAN_CTRLMODE_BERR_REPORTING |
> +				       CAN_CTRLMODE_FD |
> +				       CAN_CTRLMODE_PRESUME_ACK |
> +				       CAN_CTRLMODE_FD_NON_ISO |
> +				       CAN_CTRLMODE_TDC_AUTO |
> +				       CAN_CTRLMODE_CC_LEN8_DLC;
> +}
> +
> +static int loongson_canfd_probe(struct platform_device *pdev)
> +{
> +	struct loongson_canfd_priv *priv;
> +	struct device *dev = &pdev->dev;
> +	struct resource *mem_res;
> +	struct net_device *ndev;
> +	struct regmap *regmap;
> +	void __iomem *base;
> +	int ret, irq;
> +	u32 clk_rate;
> +
> +	base = devm_platform_get_and_ioremap_resource(pdev, 0, &mem_res);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);
> +
> +	regmap = devm_regmap_init_mmio(dev, base, &loongson_canfd_regmap);
> +	if (IS_ERR(regmap))
> +		return PTR_ERR(regmap);
> +
> +	ret = device_property_read_u32(dev, "clock-frequency", &clk_rate);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Missing clock-frequency property");
> +
> +	irq = platform_get_irq(pdev, 0);
> +	if (irq < 0)
> +		return dev_err_probe(dev, irq, "Failed to get IRQ");
> +
> +	ndev = alloc_candev(sizeof(*priv), LOONGSON_CANFD_TXBUF_NUM);
> +	if (!ndev)
> +		return -ENOMEM;
> +
> +	priv = netdev_priv(ndev);
> +	spin_lock_init(&priv->tx_lock);
> +	priv->regmap = regmap;
> +	priv->mem_res = mem_res;
> +
> +	loongson_canfd_setup_can_priv(ndev, clk_rate);
> +
> +	ndev->irq = irq;
> +	ndev->flags |= IFF_ECHO;
> +	platform_set_drvdata(pdev, ndev);
> +	ndev->netdev_ops = &loongson_canfd_netdev_ops;
> +	ndev->ethtool_ops = &loongson_canfd_ethtool_ops;
> +	SET_NETDEV_DEV(ndev, dev);
> +
> +	netif_napi_add(ndev, &priv->napi, loongson_canfd_rx_napi);
> +
> +	ret = register_candev(ndev);

[Severity: Medium]
Should loongson_canfd_probe() in loongson_canfd.c put the controller
into a known state before calling register_candev()?

The first reset only happens in loongson_canfd_open(), but the netlink
bit timing callbacks are reachable as soon as the device is registered.
If firmware, a bootloader or kexec left REG_CONF_ENA set, configuring
the data bit timing before the first ifup goes like this:

  loongson_canfd_set_data_bittiming()
    loongson_canfd_set_btr()
      writes BTR_FD on the running controller
    loongson_canfd_set_secondary_sample_point()
      loongson_canfd_enabled() is true, returns -EBUSY

CAN FD setup then fails on an interface that is down, with BTR_FD
already modified. The controller also stays active on the bus until the
interface is opened. Would it work to reset the controller and disable
its interrupts in probe?

A related gap in the same function is that a "clock-frequency" of 0 is
accepted. The device then registers, but no bit timing can be calculated
for it. Could probe reject a zero clk_rate with an error message?

> +	if (ret) {
> +		dev_err(dev, "register_candev failed with %d", ret);
> +		goto err_candev_free;
> +	}
> +
> +	return 0;
> +
> +err_candev_free:
> +	netif_napi_del(&priv->napi);
> +	free_candev(ndev);
> +	return ret;
> +}
> +
> +/**
> + * loongson_canfd_remove() - Remove the device
> + * @pdev: Platform device
> + */
> +static void loongson_canfd_remove(struct platform_device *pdev)
> +{
> +	struct net_device *ndev = platform_get_drvdata(pdev);
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +
> +	unregister_candev(ndev);
> +	netif_napi_del(&priv->napi);
> +	free_candev(ndev);
> +}
> +
> +static const struct acpi_device_id loongson_canfd_acpi_match[] = {
> +	{ .id = "LOON0015" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(acpi, loongson_canfd_acpi_match);
> +
> +static struct platform_driver loongson_canfd_driver = {
> +	.probe  = loongson_canfd_probe,
> +	.remove = loongson_canfd_remove,
> +	.driver = {
> +		.name = DEV_NAME,
> +		.acpi_match_table = loongson_canfd_acpi_match,
> +	},
> +};
> +module_platform_driver(loongson_canfd_driver);
> +
> +MODULE_AUTHOR("Loongson Technology Corporation Limited");
> +MODULE_DESCRIPTION("Loongson CAN-FD Controller driver");
> +MODULE_LICENSE("GPL");

[Severity: Medium]
Is LOONGSON_CANFD_RXBUF_WORDS the right bound for the drain loop in
loongson_canfd_rx_note_bad() (loongson_canfd.c)?

The constant is derived from SZ_32K, so guard starts at 8192 words. The
commit message describes an 80-byte RX FIFO, which is only 20 words. The
32K size looks like it belongs to the DMA ring added later in the
series, while this function only drains the hardware FIFO.

Each iteration does two MMIO reads, RX_STAT and RX_DATA. If RX_STAT
keeps reporting data, for example because RXFRC is stuck, one bad header
can cost up to 16384 register reads in softirq context.
loongson_canfd_rx_one_frame_fifo() still returns 1 for that, so a poll
with a budget of 64 could repeat it 64 times.

Healthy hardware should report empty long before that, so this only
matters on the error path. Could the guard be based on the real FIFO
depth, for example from RX_MEM_INFO, or could REG_CMD_RRB be used to
flush the FIFO instead?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1798439360.git.zhoubinbin%40loongson.cn
