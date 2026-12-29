Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583458;
	b=tbO9tYCn3szl+qnUAxDJM6LWkfvt1AHoJsCZ5N3xaM3nTV0//MkSoiwJjn8BOgs43B+5
	 TuKFdeac8qO7IQm0TgiFYxjK9e6w0nhTG/p9NfBun86Y7qMbjHDpZOO5gUP436d4VbE6O
	 Ty7nRG0SJU5DZA5z8ukZ/5zx9CU7VKrHO28DeAoqxJR1eQ4YPbkOR4zpJxueapiIxGxZ1
	 WoToErQLDtspmx2om4rEnvsRv2N9I0GqQw7vYurdelc8Lq34DlV2GxFkN3rW1/rIrDjLq
	 gxHi/FiOeZLETneGqMiCZcnBST5fXUWlDBqCmNuO59vgr6uh66mNMbfhFo0yyPFAQ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583458;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=i6KanIZP2/gNkv+GurlQTQWbm4h6syLTEkQKtydZiWw=;
	b=qlb7y8l/D+1kIvyq89Tw0YVA3rjg9Ea+1TBMpRVRBP1kl7GIf1Ogo8TBbkZRjQxUKds5
	 QyYEM83BE3JyltFyZu6hLDt3AcRKJL1ywhH9t/Z701ySA+9q8NPUSUufqvuIk1qw01QRw
	 ipcyn4Q8Vkewp1Ma5N/IU5HDXUJFpo+stKzWpHCXEURSoapMmvJ1CH1xpdZdGsAlRfzty
	 VYhLG+swBIWXF5zK68DFCuqozFOw/YdyAw5WVmDqHXH0uMJ4rB+vlB6SHTkuTSbjNdjuT
	 2dTY0wSnsAUlxm2oOQUSb39/SlZwJaAYagaHy+f/OTR+CwS+zZE8HS6o3kV9rYJMfJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMhG9eBB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C99606A684;
	Tue, 29 Dec 2026 22:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMhG9eBB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559281F008B0;
	Tue, 29 Dec 2026 22:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798583458;
	bh=i6KanIZP2/gNkv+GurlQTQWbm4h6syLTEkQKtydZiWw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cMhG9eBB3ZNqLP3f+EFcWiLDX8eKUYdRZqy+4id4stxXsbPyfB5N04rIqT6h5H2Ws
	 YWXqx5jJKkG2QcsHEthCdYdBGPSs643dwSTv0gCzcktH9VxTcM1sFb1sb6TcsZXvi7
	 UCgpbupQsX1UxDXAUjin8wATPyLGAkCdsNqw7aY9A2yjfGT8gvAgerPvOAMnun6Lbo
	 yYUzMVMOc/EUH1+wQVC9i1tZN1PaeBjvR1oh9rku2gZ233wwj8Q/6JEGqxejOOfhDa
	 NkUNqUk6yjeyVEb+DL8Dc/vmtXj/TcP8UovZD1SSDhsajvijvCujdxmEZlaRTwSJi8
	 YUuVQXbReJbUw==
Subject: Re: [PATCH v10 3/3] can: loongson_canfd: Add RXDMA support
From: netdev-bot+sashiko@kernel.org
To: zhoubinbin@loongson.cn
Cc: zhoubb.aaron@gmail.com, chenhuacai@loongson.cn, mkl@pengutronix.de,
 mailhol@kernel.org, libingxiong@loongson.cn, chenhuacai@kernel.org,
 kernel@xen0n.name, loongarch@lists.linux.dev, linux-can@vger.kernel.org,
 jeffbai@aosc.io, kuba@kernel.org
Date: Tue, 29 Dec 2026 22:30:56 +0000
Message-ID: <179858345693.3130.7405684632974012671@kernel.org>
In-Reply-To: <9b7937888c8403747945266350dee884760e7f04.1798439360.git.zhoubinbin@loongson.cn>
References: <9b7937888c8403747945266350dee884760e7f04.1798439360.git.zhoubinbin@loongson.cn>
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

Thank you for your contribution! Sashiko AI review found 24 potential
issue(s) to consider.

Critical: 0 · High: 9 (1) · Medium: 8 (2) · Low: 7

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In DMA mode, NAPI reschedules itself without limit whenever the
  ring or hardware FIFO is non-empty but the DMA write position does not…
- [High] loongson_canfd_rx_one_frame_dma_bad_hdr() recovers by setting
  rx_rd_pos = rx_wr_pos whenever it sees two consecutive zero words or…
- [High] loongson_canfd_dma_sync_wr() derives progress only from the
  change in ring offset, so it can account for at most…
- [High] In DMA mode, loongson_canfd_rx_napi_done() calls
  priv->rx_is_empty() again after napi_complete_done() has released NAPI…
- [High] After an overrun or a bad header, the DMA path resumes at a word
  offset that is not known to be a frame boundary and accepts the first…
- [High] loongson_canfd_rx_one_frame_dma() checks for an overrun only
  before it reads the header.
- [High] loongson_canfd_do_set_mode(CAN_MODE_START) stops and restarts
  the RX cyclic DMA after only loongson_canfd_disable_interrupts() and…
- [High] can: loongson_canfd: bus-off state overwritten in
  loongson_canfd_chip_stop()
- [High] can: loongson_canfd: softirq loop and TOCTOU in DMA RX overrun
  recovery
- [Medium] RX DMA is described as optional with a FIFO fallback, but
  loongson_canfd_rxdma_setup() falls back only when dma_request_chan()…
- [Medium] DMA mode depends entirely on a live, burst-granular residue,
  but loongson_canfd_rxdma_setup() accepts any channel named 'rx'…
- [Medium] loongson_canfd_rxdma_start() takes one snapshot of the write
  pointer right after dma_async_issue_pending() to skip zero-fill, but…
- [Medium] The new loongson_canfd_rx_one_frame_dma_overrun() increments
  ndev->stats.rx_errors from NAPI context, while the hard IRQ path…
- [Medium] loongson_canfd_rx_is_empty_dma() samples the DMA write
  position first and the hardware RX FIFO status second.
- [Medium] On bus-off, loongson_canfd_chip_stop() clears REG_CONF_ENA but
  leaves the cyclic RX DMA channel enabled.
- [Medium] can: loongson_canfd: teardown race with restart_work in
  loongson_canfd_close()
- [Medium] can: loongson_canfd: REG_INT_STAT_DOI never unmasked after RX
  overflow
- [Low] The commit message justifies the added complexity by 'reducing
  MMIO accesses and improving RX throughput under high traffic' but…
- [Low] The patch changes FIFO-mode behaviour without saying so.
- [Low] The documentation of the rx_is_empty callback does not match its
  implementations.
- [Low] The documented return values of the new DMA RX helpers do not
  match the code.
- [Low] Two new comments refer to RXDMA_NUM, which is not defined in the
  driver.
- [Low] On a DMA -EAGAIN timeout, loongson_canfd_rx_napi() completes NAPI
  and returns less than its budget although it knows that receive work…
- [Low] can: loongson_canfd: netdev_err() used before register_candev()
  in probe

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  loongson_canfd_close() stops the controller and frees the IRQ before…
- [Medium] This problem wasn't introduced by this patch, but
  loongson_canfd_interrupt() masks DOI on the first receive overflow and…
- [Medium] This problem wasn't introduced by this patch, but bus-off
  handling overwrites CAN_STATE_BUS_OFF with CAN_STATE_STOPPED.

--

can: loongson_canfd: Add RXDMA support

This commit adds optional RX DMA support to the Loongson CAN-FD driver. When
an "rx" DMA channel is available, a cyclic transfer moves received frames into
a ring buffer that NAPI parses directly. Otherwise the driver keeps polling
the hardware FIFO.

> When an "rx" DMA channel is available, incoming frames are moved into
> a ring buffer by a cyclic DMA transfer and read directly from there,
> reducing MMIO accesses and improving RX throughput under high traffic.

[Severity: Low]
This isn't a bug, but are there measurements behind the statement about
"reducing MMIO accesses and improving RX throughput under high traffic"?

loongson_canfd_dma_sync_wr() runs twice per frame, once from
loongson_canfd_rx_is_empty_dma() and once after the header is read in
loongson_canfd_rx_one_frame_dma().

With the in-tree CMC driver, each call reaches
loongson2_cmc_dma_desc_residue() in
drivers/dma/loongson/loongson2-apb-cmc-dma.c, which reads both CCR and CNDTR.
That gives roughly:

    frame               FIFO mode reads    DMA mode reads
    no payload          3                  4
    8-byte Classic      5                  4
    64-byte FD          19                 4

Each -EAGAIN retry with an empty ring adds two more DMA register reads and an
RX_STAT read, up to 100 times per poll.

Could the message include benchmark numbers, or could the residue be sampled
once per batch?

> diff --git a/drivers/net/can/loongson_canfd.c b/drivers/net/can/loongson_canfd.c
> index 5b6371800e084..4c72b67cc514b 100644
> --- a/drivers/net/can/loongson_canfd.c
> +++ b/drivers/net/can/loongson_canfd.c

[ ... ]

> @@ -412,6 +417,16 @@ struct loongson_canfd_rx_desc {
>   * @tx_len: Payload byte length of each pending TX buffer
>   * @tx_lock: Lock for synchronizing TX interrupt handling
>   * @hwts: Hardware timestamp state
> + * @rx_ch: DMA receive channel, NULL in poll mode
> + * @rx_cookie: DMA receive cookie
> + * @rx_dma_addr: DMA RX buffer bus address
> + * @rx_cpu_buf: DMA RX buffer CPU address
> + * @rx_rd_pos: Software read position, 64-bit monotonic, in 32-bit words
> + * @rx_wr_pos: DMA write position, 64-bit monotonic, wrap-extended
> + * @rx_wr_off: Last raw residue-derived ring offset, 0..RXDMA_NUM-1

[Severity: Low]
This isn't a bug, but RXDMA_NUM isn't defined anywhere in the driver. Should
this be LOONGSON_CANFD_RXBUF_WORDS?

The same name appears in the comment in
loongson_canfd_rx_one_frame_dma_overrun():

    /* Words older than rx_wr_pos - RXDMA_NUM are already overwritten */

> + * @read_rx_word: Callback for fetching one 32-bit word (DMA or poll mode)
> + * @rx_is_empty: Predicate: true if the hardware RX FIFO has no frame

[Severity: Low]
This isn't a bug, but does this description match the DMA implementation?

loongson_canfd_rx_is_empty_dma() also returns false for unread words in the
DMA ring, and it updates rx_wr_pos and rx_wr_off through
loongson_canfd_dma_sync_wr(). The kernel-doc mentions neither.

A related comment in loongson_canfd_rx_napi_done() says:

    * In FIFO mode, this always evaluates to true.

loongson_canfd_rx_is_empty_fifo() reads RX_STAT from the hardware, so it can
return false if a frame arrives after the poll loop's last check. Could both
comments be corrected?

[ ... ]

> @@ -522,6 +551,202 @@ static void loongson_canfd_irq_mask_ack(struct loongson_canfd_priv *priv, u32 bi

[ ... ]

> +static void loongson_canfd_dma_sync_wr(struct loongson_canfd_priv *priv)
> +{

[ ... ]

> +	off = (LOONGSON_CANFD_RXBUF_SZ - state.residue) / DMA_SLAVE_BUSWIDTH_4_BYTES;
> +	off %= LOONGSON_CANFD_RXBUF_WORDS;
> +
> +	if (off < priv->rx_wr_off)
> +		/* The DMA engine wrapped around the end of the ring. */
> +		priv->rx_wr_pos += LOONGSON_CANFD_RXBUF_WORDS - priv->rx_wr_off + off;
> +	else
> +		priv->rx_wr_pos += off - priv->rx_wr_off;
> +
> +	priv->rx_wr_off = off;
> +}

[Severity: High]
Can loongson_canfd_dma_sync_wr() distinguish no progress from a complete lap
of the ring?

The advance comes only from the change in ring offset, so at most
LOONGSON_CANFD_RXBUF_WORDS - 1 words can be accounted for between two calls.

Suppose a poll drains the ring, NAPI is then delayed under sustained bus load,
and the DMA writes 8192 + k words before the next sample. The computed advance
is only k:

    k == 0: rx_wr_pos == rx_rd_pos, so a full ring is reported as empty

    k > 0:  avail == k, so this check in loongson_canfd_rx_one_frame_dma()
            does not fire and overwritten data is parsed as if in sequence:

            if (avail > LOONGSON_CANFD_RXBUF_WORDS)
                    return loongson_canfd_rx_one_frame_dma_overrun(ndev);

The DMADI branch in loongson_canfd_interrupt() acknowledges the interrupt and
schedules NAPI without recording a completed lap, and the cyclic descriptor
has no callback to count periods.

Is there anything else that would catch an overrun in this case?

[ ... ]

> +static int loongson_canfd_rxdma_start(struct net_device *ndev)
> +{

[ ... ]

> +	dma_async_issue_pending(priv->rx_ch);
> +
> +	/* Skip zero-fill produced before the controller is enabled */
> +	loongson_canfd_dma_sync_wr(priv);
> +	priv->rx_rd_pos = priv->rx_wr_pos;
> +
> +	return 0;
> +}

[Severity: Medium]
Is one snapshot right after dma_async_issue_pending() enough to skip the
zero-fill?

The DMA keeps running after loongson_canfd_rxdma_start() returns.
loongson_canfd_chip_start() then programs bit timing, control mode and the
timestamp setup before it sets REG_CONF_ENA. Any zero words written in that
window would sit in the ring ahead of the first real frames.

The first poll would then find a zero header, and
loongson_canfd_rx_one_frame_dma_bad_hdr() would discard everything up to
rx_wr_pos, including real frames.

The kernel-doc for this function says the engine is expected to stall when
RX_DATA is empty, but it also describes zero-fill produced before chip_start()
runs. The tree doesn't seem to document which of these the hardware does.
Could that be clarified?

[ ... ]

> @@ -1038,14 +1268,25 @@ static int loongson_canfd_do_set_mode(struct net_device *ndev, enum can_mode mod
>  
>  	switch (mode) {
>  	case CAN_MODE_START:
> +		/* Quiesce interrupts and NAPI before resetting the hardware */
> +		loongson_canfd_disable_interrupts(priv);

[Severity: High]
This comes from the base driver patch earlier in this series, but does a
manual restart after bus-off ever get as far as this CAN_MODE_START
path?

On bus-off, loongson_canfd_report_state_change() does:

    can_change_state(ndev, cf, tx_state, rx_state);

    if (new_state == CAN_STATE_BUS_OFF) {
            netif_stop_queue(ndev);
            loongson_canfd_chip_stop(ndev);
            can_bus_off(ndev);
    }

can_change_state() records CAN_STATE_BUS_OFF, and then
loongson_canfd_chip_stop() unconditionally overwrites it:

    priv->can.state = CAN_STATE_STOPPED;

When userspace asks for a restart through IFLA_CAN_RESTART,
can_restart_now() in drivers/net/can/dev/dev.c rejects it:

    if (priv->state != CAN_STATE_BUS_OFF)
            return -EBUSY;

This happens on every bus-off, not just in a race. With restart-ms 0 the
interface can only be recovered by taking it down and up again, and
netlink reports the state as STOPPED instead of BUS-OFF.

Could the CAN_STATE_STOPPED assignment move out of
loongson_canfd_chip_stop() into loongson_canfd_close(), so that the
bus-off path keeps the state set by can_change_state()?

[Severity: Low]
This isn't a bug, but should this change be mentioned in the commit message or
split into its own patch?

The loongson_canfd_disable_interrupts() call in loongson_canfd_do_set_mode()
is unconditional, so it also changes bus-off restart for FIFO-only systems. It
looks like a fix to the base driver rather than part of DMA support.

loongson_canfd_rx_napi_done() is also restructured for both modes, with a new
emptiness check before napi_complete_done() and a new reschedule branch. The
commit message only describes the optional DMA path and the FIFO fallback.

>  		napi_synchronize(&priv->napi);
>  
> +		loongson_canfd_rxdma_stop(priv);
> +

[Severity: High]
Can NAPI still be using the ring state when loongson_canfd_do_set_mode() stops
and restarts the DMA here?

napi_synchronize() only waits until NAPI_STATE_SCHED is seen clear. It does
not prevent NAPI from being scheduled again, and it does not wait for the part
of loongson_canfd_rx_napi_done() that runs after napi_complete_done():

CPU0                                  CPU1
loongson_canfd_rx_napi_done()
  napi_complete_done()
                                      loongson_canfd_do_set_mode()
                                        napi_synchronize() returns
                                        loongson_canfd_rxdma_stop()
  napi_schedule()
    or priv->rx_is_empty()
                                        loongson_canfd_rxdma_start()

An interrupt handler that read INT_STAT before interrupts were disabled can
also call napi_schedule() later, since there is no synchronize_irq().

After loongson_canfd_rxdma_stop(), rx_cookie and the positions are unchanged.
loongson2_cmc_dma_terminate_all() drops the descriptor without completing the
cookie, so the status stays DMA_IN_PROGRESS with residue 0.

loongson_canfd_dma_sync_wr() then computes off == 0. If rx_wr_off was
non-zero, it infers a wrap and advances rx_wr_pos to the end of the ring.

Could stale ring contents then be delivered as new CAN frames, or rx_rd_pos,
rx_wr_pos and rx_wr_off be corrupted for the new session?

loongson_canfd_close() calls free_irq() and napi_disable() before stopping the
DMA. Would a similar order work here?

[Severity: Medium]
Should the RX DMA also be stopped when the controller enters bus-off, rather
than only when a restart is attempted?

loongson_canfd_report_state_change() calls loongson_canfd_chip_stop() on
bus-off. That clears REG_CONF_ENA but leaves the cyclic channel enabled until
restart or close. With restart-ms 0, this can last indefinitely.

If the engine free-runs while the controller is disabled, as the zero-fill
comment in loongson_canfd_rxdma_start() suggests, can it overwrite received
frames that have not been consumed yet? The tree doesn't document whether it
stalls in this state.

loongson_canfd_chip_stop() can run in hard interrupt context, so this would
probably need an asynchronous terminate there and a synchronize in the restart
and close paths.

>  		scoped_guard(spinlock_irqsave, &priv->tx_lock)
>  			loongson_canfd_reset(ndev);
>  
> +		ret = loongson_canfd_rxdma_start(ndev);
> +		if (ret) {
> +			netdev_err(ndev, "RX DMA restart failed\n");
> +			return ret;
> +		}
> +

[Severity: Medium]
This isn't a bug introduced by this patch, but can a manual restart after
bus-off ever reach this code?

loongson_canfd_report_state_change() calls can_change_state(), which records
CAN_STATE_BUS_OFF, and then calls loongson_canfd_chip_stop(), which overwrites
it:

    priv->can.state = CAN_STATE_STOPPED;

can_restart_now() in drivers/net/can/dev/dev.c then rejects the request:

    if (priv->state != CAN_STATE_BUS_OFF)
            return -EBUSY;

With restart-ms 0, does the interface stay off the bus until it is taken down
and up again? Automatic restart isn't affected, since can_restart_work()
doesn't check the state.

[ ... ]

> @@ -1470,10 +1709,203 @@ static int loongson_canfd_rx_deliver(struct net_device *ndev,

[ ... ]

> +static bool loongson_canfd_rx_is_empty_dma(struct loongson_canfd_priv *priv)
> +{
> +	u32 rx_stat;
> +
> +	loongson_canfd_dma_sync_wr(priv);
> +
> +	/*
> +	 * Any unread words (or pointer inversion) must be processed or
> +	 * resynchronized by process_rx() rather than discarded here.
> +	 */
> +	if (priv->rx_wr_pos != priv->rx_rd_pos)
> +		return false;
> +
> +	regmap_read(priv->regmap, LOONGSON_CANFD_RX_STAT, &rx_stat);
> +
> +	/* A complete frame is waiting in the FIFO */
> +	if (FIELD_GET(REG_RX_STAT_RXFRC, rx_stat))
> +		return false;
> +
> +	/* RXE may transiently assert while the FIFO is being refilled */
> +	return !!(rx_stat & REG_RX_STAT_RXE);
> +}

[Severity: Medium]
Can a frame in transit be missed by both checks in
loongson_canfd_rx_is_empty_dma()?

Data moves from the FIFO to the ring, but the ring is sampled first and the
FIFO second:

    loongson_canfd_dma_sync_wr()     ring still empty
                                     DMA drains the frame into the ring
    regmap_read(RX_STAT)             FIFO now empty
    return true

This is also the final check in loongson_canfd_rx_napi_done() after RBNEI is
unmasked. If RBNEI isn't latched while masked, which the tree doesn't
document, would the frame stay in the ring until later traffic wakes NAPI?

Would reading RX_STAT first and the DMA position second avoid this for data
that has already left the FIFO?

[ ... ]

> +static int loongson_canfd_rx_one_frame_dma_overrun(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	struct net_device_stats *stats = &ndev->stats;
> +
> +	if (net_ratelimit())
> +		netdev_warn(ndev, "RX DMA overrun, resyncing\n");
> +
> +	stats->rx_errors++;
> +	stats->rx_over_errors++;
> +	stats->rx_dropped++;

[Severity: Medium]
Can this rx_errors++ in loongson_canfd_rx_one_frame_dma_overrun() race with
the hard interrupt path?

This runs in NAPI context with interrupts enabled. With
CAN_CTRLMODE_BERR_REPORTING set, a bus error interrupt updates the same
counter with a plain increment and no shared lock:

loongson_canfd_interrupt()
  loongson_canfd_err_interrupt()
    loongson_canfd_report_bus_error()
      stats->rx_errors++;

One of the two updates can be lost. loongson_canfd_rx_overrun_event() already
has the same pattern, and this adds another writer. Would DEV_STATS_INC() be
suitable here?

> +
> +	loongson_canfd_dma_sync_wr(priv);
> +
> +	/* Words older than rx_wr_pos - RXDMA_NUM are already overwritten */
> +	if (priv->rx_wr_pos > LOONGSON_CANFD_RXBUF_WORDS - 2)
> +		priv->rx_rd_pos = priv->rx_wr_pos - LOONGSON_CANFD_RXBUF_WORDS + 2;
> +	else
> +		priv->rx_rd_pos = 0;
>  
>  	return 0;
>  }

[Severity: High]
Is 2 words of headroom enough here, given that the cyclic DMA is still
running?

After this resync avail is 8190, and the overrun check fires again as
soon as it exceeds 8192. That causes two problems.

First, the resync can repeat without being charged to the NAPI budget.
loongson_canfd_rx_one_frame_dma_overrun() returns 0, and
loongson_canfd_rx_napi() only advances work_done when ret == 1:

loongson_canfd_rx_napi()
  loongson_canfd_rx_is_empty_dma()
    loongson_canfd_dma_sync_wr()        DMA moved 3 or more words
  loongson_canfd_rx_one_frame_dma()     avail > 8192 again
    loongson_canfd_rx_one_frame_dma_overrun()
      return 0                          work_done unchanged

Three words is less than one 8-byte Classic CAN frame, and the DMA can
move that quickly while it drains a backlog in the hardware FIFO or
while netdev_warn() is printing. For as long as that continues, the loop
stays in softirq regardless of quota, and each pass bumps rx_errors,
rx_over_errors and rx_dropped for what is really one overrun.

Second, if the next pass does get to parse a frame, the reader is right
in front of the DMA write cursor. loongson_canfd_rx_one_frame_dma()
refreshes rx_wr_pos after reading the header, but then only checks for
pointer inversion and for a short payload. It never checks:

    priv->rx_wr_pos - saved_rd_pos > LOONGSON_CANFD_RXBUF_WORDS

Nothing checks this after loongson_canfd_rx_deliver() has copied the
payload either, so a frame that was overwritten during the read can be
passed to netif_receive_skb() as valid data.

Could the resync leave much more headroom, and could a resync count
against the budget? The overwrite check probably also has to be repeated
after the payload copy and before the skb is handed up, since a check
before the copy alone still leaves a window. How would you prefer to
structure that?

[Severity: High]
Can payload data be parsed as a frame header after this resync?

The new rx_rd_pos is not known to be a frame boundary. The kernel-doc says the
reader resyncs on the oldest still-valid word, but the + 2 skips past it.

For example, with 4-word Classic CAN frames, rx_rd_pos = 4 and
rx_wr_pos = 8200:

    avail = 8196, so the overrun handler runs
    oldest retained word = 8200 - 8192 = 8, which is a header
    rx_rd_pos = 10, the first payload word of that frame

If those payload words are 0x00000000 and 0x02000000,
loongson_canfd_hdr_plausible() accepts them. A frame with ID 0 and length 0
that was never on the bus is then delivered to sockets.

The forward scan in loongson_canfd_rx_one_frame_dma_bad_hdr() applies the same
test to payload words.

Can a remote node choose its payload bytes so that a forged CAN ID, flags and
data are delivered after an overrun? Dropping the + 2 alone doesn't look
sufficient, since frames have variable length.

[ ... ]

> + * Return:
> + *   1        - one word discarded, keep polling
> + *   -ENODATA - pointers realigned on the write pointer, NAPI may stop
> + */

[Severity: Low]
This isn't a bug, but the documented return values don't quite match the code.

loongson_canfd_rx_one_frame_dma_bad_hdr() returns 1 after setting
rx_rd_pos = pos, which can be up to 32 words past the saved position rather
than one word.

The kernel-doc for loongson_canfd_rx_one_frame_dma() describes -EAGAIN as
"header read but payload not yet resident in the ring", but this path returns
it before any header word is read:

    if (avail < 2)
            return -EAGAIN;

The comment above the -EAGAIN handling in loongson_canfd_rx_napi() has the
same gap. Could these be updated?

> +static int loongson_canfd_rx_one_frame_dma_bad_hdr(struct net_device *ndev,
> +						   const struct loongson_canfd_rx_desc *d,
> +						   u64 saved_pos)
> +{

[ ... ]

> +	/* Zero header: DMA zero-fill. Realign on the write pointer. */
> +	if (d->hdr0 == 0 && d->hdr1 == 0) {
> +		loongson_canfd_dma_sync_wr(priv);
> +		priv->rx_rd_pos = priv->rx_wr_pos;
> +		return -ENODATA;
> +	}
> +
> +	/* Non-zero implausible header: scan forward for a plausible one */
> +	stats->rx_dropped++;
> +
> +	for (tries = 0, pos = saved_pos + 1;
> +	     tries < 32 && pos + 1 < priv->rx_wr_pos;
> +	     tries++, pos++) {
> +		u32 h0 = loongson_canfd_ring_peek(priv, pos);
> +		u32 h1 = loongson_canfd_ring_peek(priv, pos + 1);
> +
> +		/* Zero-fill tail */
> +		if (h0 == 0 && h1 == 0) {
> +			loongson_canfd_dma_sync_wr(priv);
> +			priv->rx_rd_pos = priv->rx_wr_pos;
> +			return -ENODATA;
> +		}

[ ... ]

> +	/* No plausible header nearby: resync on the write pointer */
> +	loongson_canfd_dma_sync_wr(priv);
> +	priv->rx_rd_pos = priv->rx_wr_pos;
> +	return -ENODATA;
> +}

[Severity: High]
How many valid frames can be lost when
loongson_canfd_rx_one_frame_dma_bad_hdr() sets rx_rd_pos = rx_wr_pos?

Two consecutive zero words are ordinary CAN payload. After an overrun, the
reader sits at an arbitrary word with up to 8190 unread words queued. If it or
the scan then meets eight zero payload bytes, every unread frame in the ring
is discarded.

The first zero-pair branch returns before rx_dropped++, so that loss is not
counted at all. The other paths count one drop however many frames are
skipped.

The scan also ends when pos + 1 reaches rx_wr_pos, which only means that more
words are needed. That case is handled the same way as finding no header
within 32 words.

rx_wr_pos is a word position rather than a frame boundary. Can the reader also
land in the middle of a frame that is still being transferred, and misparse
again?

[ ... ]

> +static int loongson_canfd_rx_one_frame_dma(struct net_device *ndev)
> +{

[ ... ]

> +	avail = priv->rx_wr_pos - priv->rx_rd_pos;
> +
> +	if (avail > LOONGSON_CANFD_RXBUF_WORDS)
> +		return loongson_canfd_rx_one_frame_dma_overrun(ndev);

[ ... ]

> +	loongson_canfd_dma_sync_wr(priv);
> +
> +	if (priv->rx_wr_pos < priv->rx_rd_pos) {
> +		priv->rx_rd_pos = priv->rx_wr_pos;
> +		return 0;
> +	}
> +
> +	if (priv->rx_wr_pos - priv->rx_rd_pos < d.rwcnt - 2) {
> +		priv->rx_rd_pos = saved_rd_pos;
> +		return -EAGAIN;
> +	}
> +
> +	ret = loongson_canfd_rx_deliver(ndev, &d);

[Severity: High]
Does loongson_canfd_rx_one_frame_dma() need another overrun check after
rx_wr_pos is refreshed here?

The only capacity check runs before the header is read. The refreshed position
is tested for inversion and for too few words, but not for:

    priv->rx_wr_pos - saved_rd_pos > LOONGSON_CANFD_RXBUF_WORDS

loongson_canfd_rx_deliver() then copies the payload from the live ring, and
nothing re-validates it before netif_receive_skb().

Overrun recovery restarts the reader with only 2 words of headroom:

    priv->rx_rd_pos = priv->rx_wr_pos - LOONGSON_CANFD_RXBUF_WORDS + 2;

If the DMA writes three or more words while the header is parsed, the skb is
allocated and up to 16 payload words are copied, can a frame be delivered with
the CAN ID and length of one frame and payload bytes from a later one?

[ ... ]

> @@ -1745,19 +2179,36 @@ static void loongson_canfd_rx_napi_done(struct napi_struct *napi,

[ ... ]

> +	is_empty = priv->rx_is_empty(priv);
> +
>  	if (!napi_complete_done(napi, work_done))
>  		return;
>  
> +	/*
> +	 * Pending data remains (e.g. DMA payload was still in flight on
> +	 * -EAGAIN timeout): reschedule NAPI immediately with RBNEI masked.
> +	 */
> +	if (!is_empty) {
> +		napi_schedule(napi);
> +		return;
> +	}
> +

[Severity: High]
What ends this loop if the DMA write position stops advancing?

LOONGSON_CANFD_DMA_WAIT_RETRY_MAX bounds only a single poll, because
dma_wait_retry is local to loongson_canfd_rx_napi(). When it expires,
loongson_canfd_rx_napi_done() sees !is_empty and reschedules, and the next
poll starts with a fresh counter.

On a transfer error, loongson2_cmc_dma_chan_irq() in
drivers/dma/loongson/loongson2-apb-cmc-dma.c only logs "DMA Transform Error"
and "Channel disabled by HW". The client keeps seeing DMA_IN_PROGRESS with a
frozen residue. Once the FIFO holds a frame:

loongson_canfd_rx_napi()
  loongson_canfd_rx_is_empty_dma()      false, RXFRC is non-zero
  loongson_canfd_rx_one_frame_dma()     -EAGAIN, avail < 2
  loongson_canfd_rx_napi_done()
    napi_schedule()                     repeats

Without a DMA fault, a single leftover word after a bad-header resync can do
the same until more traffic arrives.

Can this keep one CPU in NET_RX softirq indefinitely with reception stopped?

In that state, loongson_canfd_do_set_mode() can also wait in
napi_synchronize() before it reaches the DMA stop and reset that might clear
the condition. loongson_canfd_close() would then block in
cancel_delayed_work_sync() before it reaches napi_disable().

Could there be stall detection, with a DMA restart or a fallback to FIFO mode?

>  	/* Quiescent: unmask RBNEI for the next empty -> non-empty edge */
>  	regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK,
>  		     FIELD_PREP(REG_INT_MASK_CLR, REG_INT_STAT_RBNEI));
>  

[Severity: Medium]
This comes from the base driver patch earlier in this series, but where
does DOI get unmasked again after the first RX FIFO overflow?

loongson_canfd_interrupt() masks it and leaves the rest to NAPI:

    /* Mask DOI and defer handling to NAPI to prevent IRQ storm */
    loongson_canfd_irq_mask_ack(priv, REG_INT_STAT_DOI);
    napi_schedule(&priv->napi);

loongson_canfd_rx_napi_done() calls loongson_canfd_rx_overrun_event(),
which clears the sticky overrun flag, but the write here only unmasks
RBNEI. The only other place that unmasks DOI is
loongson_canfd_chip_start().

So a single overflow disables this interrupt until the next bus-off
restart or close and reopen. The comment above
loongson_canfd_chip_start() describes DOI as the safety net for when the
hardware FIFO overflows, and that wakeup is gone from then on. Later
overflows are only noticed if something else happens to schedule NAPI.

Since the overrun flag has already been cleared by this point, could
REG_INT_STAT_DOI be unmasked together with REG_INT_STAT_RBNEI in this
write?

[Severity: Medium]
This is a pre-existing issue, but should DOI be unmasked here as well?

loongson_canfd_interrupt() masks DOI on a receive overflow and defers the
handling to NAPI:

    loongson_canfd_irq_mask_ack(priv, REG_INT_STAT_DOI);
    napi_schedule(&priv->napi);

loongson_canfd_rx_napi_done() unmasks only RBNEI, and
loongson_canfd_rx_overrun_event() clears the overflow status but not the
interrupt mask. DOI then stays masked until loongson_canfd_chip_start() runs
again, so later overflows no longer raise an interrupt.

They are still noticed when a poll completes and checks the sticky overrun
flag, but possibly late.

>  	/*
>  	 * Re-check after unmasking RBNEI to close the race window where a
> -	 * new frame arrived in the hardware FIFO between our emptiness check
> -	 * and unmasking the interrupt.
> +	 * frame arrived in the FIFO or landed in the DMA ring before the
> +	 * interrupt was unmasked.
>  	 */
> -	if (!loongson_canfd_rx_is_empty_fifo(priv))
> +	if (!priv->rx_is_empty(priv))
>  		napi_schedule(napi);
>  }

[Severity: High]
Is it safe to call priv->rx_is_empty() here, after napi_complete_done() has
released NAPI ownership and RBNEI has been unmasked?

In DMA mode this callback runs loongson_canfd_dma_sync_wr(), an unlocked
read-modify-write of rx_wr_pos and rx_wr_off. DMADI is never masked, so a new
poll can start on another CPU at the same time:

CPU0                                  CPU1
loongson_canfd_rx_napi_done()
  napi_complete_done()
  priv->rx_is_empty()
    samples off = 100
                                      interrupt, new poll starts
                                      loongson_canfd_dma_sync_wr()
                                        samples off = 200
                                        rx_wr_off = 200
    off < rx_wr_off, infers a wrap
    rx_wr_pos += 8192 - 200 + 100
    rx_wr_off = 100

The next sample at off = 200 adds another 100 words, for a phantom total of
exactly 8192. If the reader had caught up, avail is 8192, which does not trip
the avail > LOONGSON_CANFD_RXBUF_WORDS check.

Would the whole stale ring then be parsed as new CAN frames?

The comment above the first sample in this function says it is taken early to
avoid "races with DMADI interrupts on other CPUs".
Documentation/networking/napi.rst also says drivers should avoid accessing any
data structures after calling napi_complete_done().

[ ... ]

> @@ -1775,17 +2226,41 @@ static int loongson_canfd_rx_napi(struct napi_struct *napi, int quota)

[ ... ]

> +		/* DMA mode only: header arrived, waiting for payload transfer */
> +		if (ret == -EAGAIN) {
> +			if (dma_wait_retry++ < LOONGSON_CANFD_DMA_WAIT_RETRY_MAX) {
> +				cpu_relax();
> +				continue;
> +			}
> +
> +			/* Ensure work_done < quota so napi_complete_done() runs */
> +			if (work_done >= quota)
> +				work_done = quota - 1;
> +			can_complete = true;
> +			break;
> +		}

[Severity: Low]
Should loongson_canfd_rx_napi() return its full budget on this timeout instead
of completing NAPI?

Documentation/networking/napi.rst says that if the driver still has
outstanding work to do, the poll method should return exactly budget.

Here the driver knows that work is outstanding, but it sets can_complete.
loongson_canfd_rx_napi_done() then samples the non-empty state, calls
napi_complete_done() and immediately calls napi_schedule().

No data is lost, but a return value of 0 isn't charged to the net_rx_action()
packet budget, so repeated waits run until the softirq time limit.

[ ... ]

> @@ -2223,6 +2717,7 @@ static int loongson_canfd_close(struct net_device *ndev)
>  	cancel_delayed_work_sync(&priv->can.restart_work);
>  	napi_disable(&priv->napi);
>  
> +	loongson_canfd_rxdma_stop(priv);
>  	close_candev(ndev);
>  
>  	return 0;

[Severity: Medium]
This comes from the base driver patch earlier in this series rather than
from the DMA support, but can a pending bus-off restart bring the
controller back up while loongson_canfd_close() is tearing it down?

loongson_canfd_chip_stop() and free_irq() both run before
cancel_delayed_work_sync(&priv->can.restart_work). can_restart_work()
doesn't take rtnl_lock or check netif_running(), so with restart-ms set
it can still run in that window:

loongson_canfd_close()
  loongson_canfd_chip_stop()
  free_irq()
                              can_restart_work()
                                can_restart()
                                  loongson_canfd_do_set_mode()
                                    loongson_canfd_rxdma_start()
                                    loongson_canfd_chip_start()
                                    netif_wake_queue()
  cancel_delayed_work_sync()
  napi_disable()
  loongson_canfd_rxdma_stop()
  close_candev()

cancel_delayed_work_sync() waits for the work to finish, but nothing
stops the chip again afterwards. The interface is then down with
REG_CONF_ENA set, INT_ENA and INT_MASK programmed for normal operation
(including DMADI in DMA mode), can.state at CAN_STATE_ERROR_ACTIVE,
hwts.ready still true and the TX queue woken.

The handler is already gone at that point, and the line is requested
with IRQF_SHARED, so could this cause unhandled interrupts for another
device on the same line? On driver removal the controller would also
stay active after free_candev() and the devm unmap.

Could the restart work be cancelled before the final
loongson_canfd_chip_stop()? Moving the cancel to the top of close()
doesn't look sufficient by itself, since a bus-off interrupt could queue
the work again until the interrupt handler is quiesced.

[Severity: High]
This isn't a bug introduced by this patch, but can the bus-off restart work
re-enable the controller while loongson_canfd_close() is running?

The controller is stopped and the interrupt freed before the restart work is
cancelled:

loongson_canfd_close()                can_restart_work()
  loongson_canfd_chip_stop()
  free_irq()
                                        loongson_canfd_do_set_mode()
                                          loongson_canfd_chip_start()
                                            sets REG_CONF_ENA
                                            writes INT_ENA
  cancel_delayed_work_sync()
  napi_disable()
  loongson_canfd_rxdma_stop()
  close_candev()

cancel_delayed_work_sync() waits for the work to finish, but nothing calls
loongson_canfd_chip_stop() again.

Does the controller then stay active on the bus after ifdown, with its
interrupts enabled and no handler registered? The line is requested with
IRQF_SHARED, so if another device shares it, could unhandled interrupts lead
the kernel to disable the line for that device too?

[ ... ]

> +static int loongson_canfd_rxdma_setup(struct net_device *ndev)
> +{

[ ... ]

> +		if (ret == -EPROBE_DEFER)
> +			return -EPROBE_DEFER;
> +
> +		/*
> +		 * -ENODEV: firmware describes no "rx" channel. Normal on
> +		 * poll-mode platforms, so log at info level, not warn.
> +		 */
> +		if (ret == -ENODEV) {
> +			dev_info(dev,
> +				 "No RX DMA channel, using FIFO poll mode");
> +			return 0;
> +		}
> +
> +		/* Anything else is a real DMA setup problem */
> +		return dev_err_probe(dev, ret,
> +				     "Failed to request RX DMA channel");
> +	}

[Severity: Medium]
The commit message describes RX DMA as optional with a fallback to FIFO
polling. Should more of the failure cases use that fallback?

loongson_canfd_rxdma_setup() falls back only when dma_request_chan() returns
-ENODEV or the ring allocation returns -ENOMEM. Any other request or config
error fails probe.

acpi_dma_request_slave_chan_by_index() in drivers/dma/acpi-dma.c returns
-EPROBE_DEFER whenever a DMA resource is described but no provider supplies
the channel. If the DMA controller driver isn't built or fails to probe, does
the CAN device defer forever?

The CAN_LOONGSON_CANFD entry in drivers/net/can/Kconfig calls RX DMA optional
and doesn't mention this dependency.

A runtime failure is also fatal. If the cyclic prep or submit fails in
loongson_canfd_rxdma_start(), for example because the CMC driver allocates its
descriptor with GFP_NOWAIT, then loongson_canfd_open() and the bus-off restart
fail instead of switching to the FIFO callbacks:

    if (IS_ERR_OR_NULL(desc)) {
            netdev_err(ndev, "RX DMA cyclic prep failed\n");
            return desc ? PTR_ERR(desc) : -EBUSY;
    }

[ ... ]

> +	priv->read_rx_word = loongson_canfd_read_rx_word_dma;
> +	priv->rx_is_empty = loongson_canfd_rx_is_empty_dma;
> +	priv->process_rx = loongson_canfd_rx_one_frame_dma;
> +
> +	return 0;
> +}

[Severity: Medium]
Should loongson_canfd_rxdma_setup() check dma_get_slave_caps() and
residue_granularity before installing the DMA callbacks?

rx_wr_pos is derived only from state.residue. If a provider reports a constant
residue of 0 or of the full buffer size, loongson_canfd_dma_sync_wr() always
computes offset 0. The DMA then drains the FIFO while rx_wr_pos never moves,
and all received traffic is lost without a fallback to FIFO mode.

There is an in-tree example of such a provider in
drivers/dma/loongson/loongson2-apb-dma.c, which advertises cyclic support with
a residue that is always 0:

    ddev->device_tx_status = dma_cookie_status;

That driver matches only through OF while this one matches an ACPI ID, so the
pairing looks unlikely today.

The CMC driver does read a live counter, but it never sets
residue_granularity, so it advertises DMA_RESIDUE_GRANULARITY_DESCRIPTOR.
Would it need to be updated together with a check here?

[ ... ]

> @@ -522,6 +551,202 @@ static void loongson_canfd_irq_mask_ack(struct loongson_canfd_priv *priv, u32 bi
>  	regmap_write(priv->regmap, LOONGSON_CANFD_INT_STAT, bits);
>  }
>  
> +/**
> + * loongson_canfd_dma_sync_wr() - Refresh the 64-bit DMA write position
> + * @priv: Driver private data
> + *
> + * The DMA engine exposes only a residue; converting it to a raw ring
> + * offset cannot distinguish full from empty because the residue wraps
> + * back to the buffer size right after the ring is filled. Detect the
> + * wrap here and produce a monotonic 64-bit write position.
> + *
> + * Idempotent while the DMA engine makes no progress.
> + */
> +static void loongson_canfd_dma_sync_wr(struct loongson_canfd_priv *priv)
> +{
> +	struct dma_tx_state state;
> +	u32 off;
> +
> +	if (dmaengine_tx_status(priv->rx_ch, priv->rx_cookie, &state) !=
> +	    DMA_IN_PROGRESS)
> +		return;
> +
> +	if (state.residue > LOONGSON_CANFD_RXBUF_SZ)
> +		state.residue = LOONGSON_CANFD_RXBUF_SZ;
> +
> +	off = (LOONGSON_CANFD_RXBUF_SZ - state.residue) / DMA_SLAVE_BUSWIDTH_4_BYTES;
> +	off %= LOONGSON_CANFD_RXBUF_WORDS;
> +
> +	if (off < priv->rx_wr_off)
> +		/* The DMA engine wrapped around the end of the ring. */
> +		priv->rx_wr_pos += LOONGSON_CANFD_RXBUF_WORDS - priv->rx_wr_off + off;
> +	else
> +		priv->rx_wr_pos += off - priv->rx_wr_off;
> +
> +	priv->rx_wr_off = off;
> +}
> +
> +/**
> + * loongson_canfd_read_rx_word_dma() - Read one word from the DMA buffer
> + * @priv: Driver private data
> + *
> + * Consumes the next word from the cyclic ring and advances rx_rd_pos.
> + *
> + * Return: The next 32-bit data word.
> + */
> +static u32 loongson_canfd_read_rx_word_dma(struct loongson_canfd_priv *priv)
> +{
> +	u32 idx = priv->rx_rd_pos % LOONGSON_CANFD_RXBUF_WORDS;
> +
> +	priv->rx_rd_pos++;
> +	return le32_to_cpu(priv->rx_cpu_buf[idx]);
> +}
> +
> +/**
> + * loongson_canfd_ring_peek() - Peek one word from the DMA ring
> + * @priv: Driver private data
> + * @pos: 64-bit monotonic word position
> + *
> + * Return: word at @pos without advancing rx_rd_pos.
> + */
> +static u32 loongson_canfd_ring_peek(struct loongson_canfd_priv *priv, u64 pos)
> +{
> +	u32 idx = pos % LOONGSON_CANFD_RXBUF_WORDS;
> +
> +	return le32_to_cpu(priv->rx_cpu_buf[idx]);
> +}
> +
> +static void loongson_canfd_rxdma_free(struct loongson_canfd_priv *priv)
> +{
> +	struct device *dma_dev = dmaengine_get_dma_device(priv->rx_ch);
> +
> +	dma_free_coherent(dma_dev, LOONGSON_CANFD_RXBUF_SZ, priv->rx_cpu_buf,
> +			  priv->rx_dma_addr);
> +	priv->rx_cpu_buf = NULL;
> +}
> +
> +static void loongson_canfd_rxdma_remove(struct loongson_canfd_priv *priv)
> +{
> +	if (!priv->rx_ch)
> +		return;
> +
> +	dmaengine_terminate_sync(priv->rx_ch);
> +	loongson_canfd_rxdma_free(priv);
> +	dma_release_channel(priv->rx_ch);
> +	priv->rx_ch = NULL;
> +}
> +
> +/**
> + * loongson_canfd_rxdma_init() - Initialize RX DMA resources
> + * @ndev: Network device
> + *
> + * Allocates the coherent buffer and programs the slave; the channel is
> + * started later in open() so it is synchronized with the controller.
> + *
> + * On failure the channel is released and @priv->rx_ch is set to NULL;
> + * the caller must not free it again.
> + *
> + * Return: 0 on success, negative error code on failure.
> + */
> +static int loongson_canfd_rxdma_init(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	struct device *dma_dev = dmaengine_get_dma_device(priv->rx_ch);
> +	struct dma_slave_config config;
> +	int ret;
> +
> +	priv->rx_cpu_buf = dma_alloc_coherent(dma_dev, LOONGSON_CANFD_RXBUF_SZ,
> +					      &priv->rx_dma_addr, GFP_KERNEL);
> +	if (!priv->rx_cpu_buf) {
> +		dma_release_channel(priv->rx_ch);
> +		priv->rx_ch = NULL;
> +		return -ENOMEM;
> +	}
> +
> +	memset(&config, 0, sizeof(config));
> +	config.src_addr = priv->mem_res->start + LOONGSON_CANFD_RX_DATA;
> +	config.src_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
> +
> +	ret = dmaengine_slave_config(priv->rx_ch, &config);
> +	if (ret < 0) {
> +		netdev_err(ndev, "RX DMA channel config failed\n");
> +		goto err_config;
> +	}
> +
> +	/* Do not start DMA in probe; it is started in open() */
> +	return 0;
> +
> +err_config:
> +	loongson_canfd_rxdma_free(priv);
> +	dma_release_channel(priv->rx_ch);
> +	priv->rx_ch = NULL;
> +	return ret;
> +}
> +
> +/**
> + * loongson_canfd_rxdma_start() - Submit the cyclic DMA and run it continuously
> + * @ndev: Network device
> + *
> + * Prepares and submits a cyclic descriptor and lets the channel run
> + * from the first issue_pending() to rxdma_stop(). No pause/resume is
> + * used: the engine is expected to stall on its own when RX_DATA is
> + * empty. Zero-fill produced before chip_start() runs is skipped
> + * because the controller is not yet enabled.
> + *
> + * Return: 0 on success, negative error code on failure.
> + */
> +static int loongson_canfd_rxdma_start(struct net_device *ndev)
> +{
> +	struct loongson_canfd_priv *priv = netdev_priv(ndev);
> +	struct dma_async_tx_descriptor *desc;
> +
> +	if (!priv->rx_ch)
> +		return 0;
> +
> +	priv->rx_rd_pos = 0;
> +	priv->rx_wr_pos = 0;
> +	priv->rx_wr_off = 0;
> +
> +	desc = dmaengine_prep_dma_cyclic(priv->rx_ch, priv->rx_dma_addr,
> +					 LOONGSON_CANFD_RXBUF_SZ,
> +					 LOONGSON_CANFD_RXBUF_SZ,
> +					 DMA_DEV_TO_MEM, 0);
> +	if (IS_ERR_OR_NULL(desc)) {
> +		netdev_err(ndev, "RX DMA cyclic prep failed\n");
> +		return desc ? PTR_ERR(desc) : -EBUSY;
> +	}
> +
> +	priv->rx_cookie = dmaengine_submit(desc);
> +	if (dma_submit_error(priv->rx_cookie)) {
> +		netdev_err(ndev, "RX DMA submit failed\n");
> +		dmaengine_terminate_sync(priv->rx_ch);
> +		return -EIO;
> +	}
> +
> +	dma_async_issue_pending(priv->rx_ch);
> +
> +	/* Skip zero-fill produced before the controller is enabled */
> +	loongson_canfd_dma_sync_wr(priv);
> +	priv->rx_rd_pos = priv->rx_wr_pos;
> +
> +	return 0;
> +}
> +
> +/**
> + * loongson_canfd_rxdma_stop() - Stop the RX DMA cyclic transfer
> + * @priv: Driver private data
> + *
> + * Synchronously terminates the DMA. Positions are reset on the next
> + * rxdma_start().
> + */
> +static void loongson_canfd_rxdma_stop(struct loongson_canfd_priv *priv)
> +{
> +	if (!priv->rx_ch)
> +		return;
> +
> +	dmaengine_terminate_sync(priv->rx_ch);
> +}
> +
>  /**
>   * loongson_canfd_read_rx_word_fifo() - Read RX data in poll mode
>   * @priv: Driver private data

[Severity: Low]
This is a minor point, but should this use dev_err() on the parent
device instead of netdev_err()?

loongson_canfd_rxdma_init() is only called from
loongson_canfd_rxdma_setup(), which loongson_canfd_probe() runs before
register_candev(). The net_device has no final name at that point, so
the message is printed with an "(unnamed net_device) (uninitialized)"
prefix.

The other error paths in loongson_canfd_rxdma_setup() and
loongson_canfd_probe() already log against the parent device. Using
dev_err() or dev_err_probe() with ndev->dev.parent here would match
them, and including the error code would help as well, since
loongson_canfd_rxdma_setup() returns this failure without printing
anything further.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1798439360.git.zhoubinbin%40loongson.cn
