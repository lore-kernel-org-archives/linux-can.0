Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444383;
	b=NHAD0xZL8rkaHVc/EFazH/EfADSmom+42AAROi1NhxjCo2DfgYf55UBjgqKMgFuSjRJC
	 6JP5zUMRd98dN6lbXWqBjC26S0fKsWJ4KLwjTWc3z72jwtK5pYtmZQKo9TgXsLlEYOVfh
	 CUOI1MNYREUn3juiuvveM60wrIwYh0gZGnoBQxZAivWG+hwsyf2oMinlpcos+IE8OgEhX
	 aEoc4es5MLqgBBkiFiA1+fDD0ztcd85WXu4DF0H9AueVBxy1j8rdvCaPZZs125gTBpx9W
	 7AfSerPne0GI/p1Ve3Wk2cFJ7V7Oz0qkDS+orf/GY1Rr3yHTwoWNUYOFJBPrxx2K7zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444383;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QAsqItBML5V7y1E0iPOlCXBegQFm+TKqeolmWsjdy8c=;
	b=KVVeYGACjvLP/ZTfoswkotBwSImgz3rfY4FnjMfJuExKhfrXoQJxz494+dKh/Z6xFD70
	 u+uV3nfj1P3i0rP7QzDA/DAdk07pfNREFUyBFVT+tTsExMzsYavdAlsNcpVrjK+0Phu3L
	 L2dWf2/zU4Dsy/I++mLSwKQYZStRHn9gY4HaPaVlLaU0iJkR9C6b3sGgS0JwBUy+qTpgo
	 df1k4/GYMscKDr9uWywzlueOYnvBV7yX7DkwkTrUY2fkcIXKTgk9iDCcL967cnhsIVOKY
	 KgkLkUm6oWQFlgMIzPD287GUVBwHcXc2v/OKhio+HOubQe1QSL+ajU8g7VDRunshyVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ehc6C+Kg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A5D606A31F
	for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 07:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ehc6C+Kg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6BE91F000D9;
	Mon, 28 Dec 2026 07:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444383;
	bh=QAsqItBML5V7y1E0iPOlCXBegQFm+TKqeolmWsjdy8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ehc6C+KgReY3WgarDU0Kxao2SreiXH1sjYjmrqdpoGHoQtNHEEBgjBo7NtuptlsjQ
	 ln9y8zhebV/BbaSXyw6OCSjTuHO9fhIkLLMdgJFRMxyop2rT+6I5tUX/3/nkEVoDWE
	 2jG4oi0m/XWfB/3XCY1NbxNjaY45hMlVo6D0MdMx68Gv3FNM/WLDKONZ/EqLZa4OLZ
	 qNNgHWxxu/77vqi/eHz4NcvBZN5KvoVidZ+U88H8Hslf9LvgEhgKW7prZyCs3QC8vl
	 +xW2rRyVLl2Ezd7QjfQ8TWjUxFnV7VKCPaZ32NVLsg8XLChjrIvXkVDTAqMDb5GwLy
	 88Mg/5ARhY0qA==
Message-ID: <sashiko-outbox-290134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/3] can: loongson_canfd: Add RXDMA support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Binbin Zhou" <zhoubinbin@loongson.cn>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <9b7937888c8403747945266350dee884760e7f04.1798439360.git.zhoubinbin@loongson.cn>
References: <cover.1798439360.git.zhoubinbin@loongson.cn>
 <9b7937888c8403747945266350dee884760e7f04.1798439360.git.zhoubinbin@loongson.cn>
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
Date: Mon, 28 Dec 2026 07:53:02 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] can: loongson_canfd: infinite NAPI livelock on -EAGAIN in DMA
  RX path
- [High] can: loongson_canfd: DMA rx_is_empty() race after
  napi_complete_done()
- [High] can: loongson_canfd: racy IRQ/NAPI quiesce in
  loongson_canfd_do_set_mode()
- [High] can: loongson_canfd: softirq loop and TOCTOU in DMA RX overrun
  recovery
- [High] can: loongson_canfd: bus-off state overwritten in
  loongson_canfd_chip_stop()
- [Medium] can: loongson_canfd: residue-only wrap tracking misses
  full-ring DMA overruns
- [Medium] can: loongson_canfd: DMA bad-header handler drops entire ring
  on zero words
- [Medium] can: loongson_canfd: check order race in
  loongson_canfd_rx_is_empty_dma()
- [Medium] can: loongson_canfd: pre-enable zero-fill race in
  loongson_canfd_rxdma_start()
- [Medium] can: loongson_canfd: loongson_canfd_chip_stop() leaves RX DMA
  active on bus-off
- [Medium] can: loongson_canfd: REG_INT_STAT_DOI never unmasked after RX
  overflow
- [Medium] can: loongson_canfd: teardown race with restart_work in
  loongson_canfd_close()
- [Medium] can: loongson_canfd: redundant dmaengine_tx_status() and
  rx_is_empty() in NAPI
- [Medium] can: loongson_canfd: REG_INT_STAT_DMADI left unmasked during
  NAPI polling
- [Low] can: loongson_canfd: netdev_err() used before register_candev()
  in probe
--

commit ed1217ae5424e41a3f583d739cdd788e6bf2a18f
Author: Binbin Zhou <zhoubinbin@loongson.cn>

can: loongson_canfd: Add RXDMA support

This commit adds optional cyclic RX DMA support to the Loongson CAN-FD
driver, transferring incoming frames from the hardware RX FIFO into a
coherent ring buffer while keeping FIFO polling as a fallback.

> diff --git a/drivers/net/can/loongson_canfd.c b/drivers/net/can/loongson_=
canfd.c
> index 5b6371800e084..4c72b67cc514b 100644
> --- a/drivers/net/can/loongson_canfd.c
> +++ b/drivers/net/can/loongson_canfd.c

[ ... ]

> @@ -522,6 +551,202 @@ static void loongson_canfd_irq_mask_ack(struct loon=
gson_canfd_priv *priv, u32 bi
>  	regmap_write(priv->regmap, LOONGSON_CANFD_INT_STAT, bits);
>  }
> =20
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
> +	if (dmaengine_tx_status(priv->rx_ch, priv->rx_cookie, &state) !=3D
> +	    DMA_IN_PROGRESS)
> +		return;
> +
> +	if (state.residue > LOONGSON_CANFD_RXBUF_SZ)
> +		state.residue =3D LOONGSON_CANFD_RXBUF_SZ;
> +
> +	off =3D (LOONGSON_CANFD_RXBUF_SZ - state.residue) / DMA_SLAVE_BUSWIDTH_=
4_BYTES;
> +	off %=3D LOONGSON_CANFD_RXBUF_WORDS;
> +
> +	if (off < priv->rx_wr_off)
> +		/* The DMA engine wrapped around the end of the ring. */
> +		priv->rx_wr_pos +=3D LOONGSON_CANFD_RXBUF_WORDS - priv->rx_wr_off + of=
f;
> +	else
> +		priv->rx_wr_pos +=3D off - priv->rx_wr_off;
> +
> +	priv->rx_wr_off =3D off;
> +}

[ ... ]

[Severity: Medium]
Can residue-only wrap tracking in loongson_canfd_dma_sync_wr() miss
full-ring DMA overruns?

loongson_canfd_rxdma_start() submits a single-period cyclic transfer with
flags =3D=3D 0 and no completion callback, and the DMADI handler does not
count period wraps.  Because loongson_canfd_dma_sync_wr() can add at most
LOONGSON_CANFD_RXBUF_WORDS - 1 words per call, any scheduling or NAPI
delay long enough for DMA to write >=3D 8192 words drops full-ring wraps,
causing an overwritten ring to look empty or bypass overrun detection and
read overwritten mid-frame data.

> +	ret =3D dmaengine_slave_config(priv->rx_ch, &config);
> +	if (ret < 0) {
> +		netdev_err(ndev, "RX DMA channel config failed\n");
> +		goto err_config;
> +	}

[Severity: Low]
Should this use dev_err(ndev->dev.parent, ...) instead of netdev_err()?

loongson_canfd_rxdma_init() is called from loongson_canfd_probe() before
register_candev(), so netdev_err() prints an "(unnamed net_device)
(uninitialized)" prefix here.

[ ... ]

> +	dma_async_issue_pending(priv->rx_ch);
> +
> +	/* Skip zero-fill produced before the controller is enabled */
> +	loongson_canfd_dma_sync_wr(priv);
> +	priv->rx_rd_pos =3D priv->rx_wr_pos;
> +
> +	return 0;
> +}

[Severity: Medium]
Can DMA still write pre-enable zero-fill after priv->rx_rd_pos is synced
here?

Both loongson_canfd_open() and loongson_canfd_do_set_mode() call
loongson_canfd_rxdma_start() before loongson_canfd_chip_start(), which
still configures bittiming, ctrlmode, and hwts before setting
REG_CONF_ENA.  Zero-fill produced during that window stays unread at
priv->rx_rd_pos, so loongson_canfd_rx_one_frame_dma_bad_hdr() jumps
rx_rd_pos to rx_wr_pos and silently drops the initial real CAN frames.

> +static void loongson_canfd_rxdma_stop(struct loongson_canfd_priv *priv)
> +{
> +	if (!priv->rx_ch)
> +		return;
> +
> +	dmaengine_terminate_sync(priv->rx_ch);
> +}

[Severity: Medium]
Does entering CAN_STATE_BUS_OFF with automatic restart disabled leave RX
DMA running indefinitely against a stopped controller?

loongson_canfd_report_state_change() calls loongson_canfd_chip_stop() on
bus-off, which clears REG_CONF_ENA without stopping priv->rx_ch (e.g., via
dmaengine_terminate_async()).  When restart_ms =3D=3D 0, the cyclic channel
keeps running against the halted peripheral until a manual restart or
close.

[ ... ]

> @@ -1038,14 +1268,25 @@ static int loongson_canfd_do_set_mode(struct net_=
device *ndev, enum can_mode mod
> =20
>  	switch (mode) {
>  	case CAN_MODE_START:
> +		/* Quiesce interrupts and NAPI before resetting the hardware */
> +		loongson_canfd_disable_interrupts(priv);
>  		napi_synchronize(&priv->napi);
> =20
> +		loongson_canfd_rxdma_stop(priv);
> +
>  		scoped_guard(spinlock_irqsave, &priv->tx_lock)
>  			loongson_canfd_reset(ndev);
> =20
> +		ret =3D loongson_canfd_rxdma_start(ndev);
> +		if (ret) {
> +			netdev_err(ndev, "RX DMA restart failed\n");
> +			return ret;
> +		}
> +
>  		ret =3D loongson_canfd_chip_start(ndev);
>  		if (ret < 0) {
>  			netdev_err(ndev, "Failed to start chip\n");
> +			loongson_canfd_rxdma_stop(priv);
>  			return ret;
>  		}

[Severity: High]
Is disable_interrupts() plus napi_synchronize() sufficient to quiesce IRQs
and NAPI before stopping and restarting RX DMA here?

Without synchronize_irq(ndev->irq), an in-flight shared IRQ handler can
still schedule NAPI, and napi_synchronize() only waits for NAPI_STATE_SCHED
to clear (and is a bare barrier() on non-SMP) without blocking reschedules:

CPU0                                CPU1
loongson_canfd_rx_napi_done()       loongson_canfd_do_set_mode()
  napi_complete_done()                loongson_canfd_disable_interrupts()
    /* clears NAPI_STATE_SCHED */     napi_synchronize(&priv->napi)
                                      loongson_canfd_rxdma_stop()
  regmap_write(INT_MASK, RBNEI)       loongson_canfd_reset()
  priv->rx_is_empty(priv)             loongson_canfd_rxdma_start()
    loongson_canfd_dma_sync_wr()  <-- races with DMA stop/reset/start

Calling synchronize_irq(ndev->irq) and bracketing the reset and DMA
restart with napi_disable()/napi_enable() (including on error returns)
would close this race.

[Severity: High]
Can manual bus-off recovery via IFLA_CAN_RESTART ever reach
loongson_canfd_do_set_mode(CAN_MODE_START)?

On bus-off, loongson_canfd_report_state_change() calls can_change_state()
(setting CAN_STATE_BUS_OFF) and then immediately calls
loongson_canfd_chip_stop(), which unconditionally overwrites
priv->can.state with CAN_STATE_STOPPED.  Because can_restart_now() rejects
any state other than CAN_STATE_BUS_OFF with -EBUSY, manual bus-off
recovery always fails and the link state is misreported as STOPPED.

[ ... ]

> @@ -1470,10 +1709,203 @@ static int loongson_canfd_rx_deliver(struct net_=
device *ndev,
>  	}
> =20
>  	netif_receive_skb(skb);
> +	return 0;
> +}
> +
> +/**
> + * loongson_canfd_rx_is_empty_dma() - DMA mode: nothing left to process
> + * @priv: Driver private data
> + *
> + * Reports whether both the DMA ring buffer and the hardware RX FIFO are
> + * completely empty. Any pending words=E2=80=94including partial headers=
, zero-fill,
> + * or corrupted data=E2=80=94are left for process_rx() to handle and acc=
ount properly.
> + *
> + * Return: true if no frame or unread data is pending.
> + */
> +static bool loongson_canfd_rx_is_empty_dma(struct loongson_canfd_priv *p=
riv)
> +{
> +	u32 rx_stat;
> +
> +	loongson_canfd_dma_sync_wr(priv);
> +
> +	/*
> +	 * Any unread words (or pointer inversion) must be processed or
> +	 * resynchronized by process_rx() rather than discarded here.
> +	 */
> +	if (priv->rx_wr_pos !=3D priv->rx_rd_pos)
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
Does checking the DMA ring before LOONGSON_CANFD_RX_STAT allow a frame to
be stranded unread when NAPI completes?

If a frame enters the hardware FIFO just before RBNEI is unmasked in
loongson_canfd_rx_napi_done(), is still in the FIFO when
loongson_canfd_dma_sync_wr() runs, and is drained by DMA into the ring
before LOONGSON_CANFD_RX_STAT is read (without crossing a 32 KiB period
for DMADI), this returns true and leaves the frame stranded until later
traffic arrives.  Checking LOONGSON_CANFD_RX_STAT first and syncing the
downstream DMA ring second avoids this window.

> +static int loongson_canfd_rx_one_frame_dma_overrun(struct net_device *nd=
ev)
> +{
> +	struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +	struct net_device_stats *stats =3D &ndev->stats;
> +
> +	if (net_ratelimit())
> +		netdev_warn(ndev, "RX DMA overrun, resyncing\n");
> +
> +	stats->rx_errors++;
> +	stats->rx_over_errors++;
> +	stats->rx_dropped++;
> +
> +	loongson_canfd_dma_sync_wr(priv);
> +
> +	/* Words older than rx_wr_pos - RXDMA_NUM are already overwritten */
> +	if (priv->rx_wr_pos > LOONGSON_CANFD_RXBUF_WORDS - 2)
> +		priv->rx_rd_pos =3D priv->rx_wr_pos - LOONGSON_CANFD_RXBUF_WORDS + 2;
> +	else
> +		priv->rx_rd_pos =3D 0;
> +
> +	return 0;
> +}

[Severity: High]
Can leaving only 2 words of headroom and returning 0 here spin in softirq
without consuming NAPI quota and deliver overwritten frames?

Because loongson_canfd_rx_napi() only increments work_done when
process_rx() returns 1, transferring just 3 words from the FIFO before the
next loop iteration pushes avail back over LOONGSON_CANFD_RXBUF_WORDS and
re-enters overrun recovery indefinitely without advancing work_done.

In addition, positioning rx_rd_pos only 2 words ahead of the live DMA
write cursor lets DMA wrap and overwrite the frame while the CPU reads it,
and loongson_canfd_rx_one_frame_dma() never re-checks whether
priv->rx_wr_pos - saved_rd_pos > LOONGSON_CANFD_RXBUF_WORDS after
re-syncing rx_wr_pos or after loongson_canfd_rx_deliver().

> +static int loongson_canfd_rx_one_frame_dma_bad_hdr(struct net_device *nd=
ev,
> +						   const struct loongson_canfd_rx_desc *d,
> +						   u64 saved_pos)
> +{
> +	struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +	struct net_device_stats *stats =3D &ndev->stats;
> +	u32 tries;
> +	u64 pos;
> +
> +	/* Zero header: DMA zero-fill. Realign on the write pointer. */
> +	if (d->hdr0 =3D=3D 0 && d->hdr1 =3D=3D 0) {
> +		loongson_canfd_dma_sync_wr(priv);
> +		priv->rx_rd_pos =3D priv->rx_wr_pos;
> +		return -ENODATA;
> +	}
> +
> +	/* Non-zero implausible header: scan forward for a plausible one */
> +	stats->rx_dropped++;
> +
> +	for (tries =3D 0, pos =3D saved_pos + 1;
> +	     tries < 32 && pos + 1 < priv->rx_wr_pos;
> +	     tries++, pos++) {
> +		u32 h0 =3D loongson_canfd_ring_peek(priv, pos);
> +		u32 h1 =3D loongson_canfd_ring_peek(priv, pos + 1);
> +
> +		/* Zero-fill tail */
> +		if (h0 =3D=3D 0 && h1 =3D=3D 0) {
> +			loongson_canfd_dma_sync_wr(priv);
> +			priv->rx_rd_pos =3D priv->rx_wr_pos;
> +			return -ENODATA;
> +		}

[Severity: Medium]
Will jumping priv->rx_rd_pos to priv->rx_wr_pos on two zero words discard
the entire remaining 32 KiB ring of valid frames?

After an overrun resync lands mid-frame, 8 consecutive zero payload bytes
are common in CAN and CAN-FD traffic, so both zero checks above wipe out
all queued frames behind them instead of skipping past the zero words.
The initial d->hdr0 =3D=3D 0 && d->hdr1 =3D=3D 0 branch also omits
stats->rx_dropped++.

[ ... ]

> +	/*
> +	 * Re-sample the DMA position: it may have advanced while the
> +	 * header words were being read. If the payload is not fully
> +	 * resident yet, roll the read position back and let NAPI retry.
> +	 */
> +	loongson_canfd_dma_sync_wr(priv);
> +
> +	if (priv->rx_wr_pos < priv->rx_rd_pos) {
> +		priv->rx_rd_pos =3D priv->rx_wr_pos;
> +		return 0;
> +	}
> +
> +	if (priv->rx_wr_pos - priv->rx_rd_pos < d.rwcnt - 2) {
> +		priv->rx_rd_pos =3D saved_rd_pos;
> +		return -EAGAIN;
> +	}

[Severity: Medium]
Can the per-frame loongson_canfd_dma_sync_wr() calls be avoided when the
cached rx_wr_pos already covers the needed words?

Currently every frame in DMA mode calls dmaengine_tx_status() twice (once
in loongson_canfd_rx_is_empty_dma() before checking cached rx_wr_pos !=3D
rx_rd_pos, and again here before checking cached rx_wr_pos - rx_rd_pos >=3D
d.rwcnt - 2), incurring 2 spin_lock_irqsave cycles and 4 APB MMIO reads in
loongson2_cmc_dma_tx_status() per frame even when frames are already
buffered in the ring.  loongson_canfd_rx_napi_done() also adds an extra
priv->rx_is_empty(priv) MMIO read before napi_complete_done() on every
NAPI completion in both DMA and FIFO modes.

[ ... ]

> @@ -1745,19 +2179,36 @@ static void loongson_canfd_rx_napi_done(struct na=
pi_struct *napi,
>  	if (work_done > 0)
>  		loongson_canfd_update_state_after_rxtx(ndev);
> =20
> +	/*
> +	 * Sample stream emptiness before calling napi_complete_done() so
> +	 * DMA write pointer synchronization occurs while NAPI ownership is
> +	 * still held, avoiding races with DMADI interrupts on other CPUs.
> +	 * In FIFO mode, this always evaluates to true.
> +	 */
> +	is_empty =3D priv->rx_is_empty(priv);
> +
>  	if (!napi_complete_done(napi, work_done))
>  		return;
> =20
> +	/*
> +	 * Pending data remains (e.g. DMA payload was still in flight on
> +	 * -EAGAIN timeout): reschedule NAPI immediately with RBNEI masked.
> +	 */
> +	if (!is_empty) {
> +		napi_schedule(napi);
> +		return;
> +	}
> +
>  	/* Quiescent: unmask RBNEI for the next empty -> non-empty edge */
>  	regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK,
>  		     FIELD_PREP(REG_INT_MASK_CLR, REG_INT_STAT_RBNEI));
> =20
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
Does calling priv->rx_is_empty(priv) after napi_complete_done() introduce
an unlocked data race on priv->rx_wr_pos and priv->rx_wr_off?

In DMA mode, priv->rx_is_empty() calls loongson_canfd_dma_sync_wr(), which
modifies priv->rx_wr_pos and priv->rx_wr_off without holding NAPI
ownership:

CPU0                                CPU1
loongson_canfd_rx_napi_done()
  napi_complete_done()
    /* clears NAPIF_STATE_SCHED */
  regmap_write(INT_MASK, RBNEI)     <hardirq> loongson_canfd_interrupt()
                                      napi_schedule(&priv->napi)
  priv->rx_is_empty(priv)           loongson_canfd_rx_napi()
    loongson_canfd_dma_sync_wr()      loongson_canfd_dma_sync_wr()
      /* reads stale off =3D 14 */        /* updates rx_wr_off =3D 20 */
      /* 14 < 20 -> false wrap */  <-- corrupts rx_wr_pos and rx_wr_off

Corrupting rx_wr_pos causes NAPI to read stale ring slots as valid frames
or trigger false overruns.  This post-complete window also races with
loongson_canfd_close(), where napi_disable() can return as soon as
NAPIF_STATE_SCHED clears and terminate RX DMA while CPU0 is still
unmasking RBNEI and calling dmaengine_tx_status().

[Severity: Medium]
Should loongson_canfd_rx_napi_done() also unmask REG_INT_STAT_DOI when
re-arming RBNEI?

loongson_canfd_interrupt() masks REG_INT_STAT_DOI via
loongson_canfd_irq_mask_ack() and defers overflow handling to NAPI, but
REG_INT_STAT_DOI is never written to REG_INT_MASK_CLR here, leaving the
hardware RX FIFO overflow interrupt permanently masked after the first
overflow.

[ ... ]

> @@ -1775,17 +2226,41 @@ static int loongson_canfd_rx_napi(struct napi_str=
uct *napi, int quota)
>  {
>  	struct net_device *ndev =3D napi->dev;
>  	struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +	int dma_wait_retry =3D 0, work_done =3D 0;
>  	bool can_complete =3D false;
> -	int work_done =3D 0, ret;
> +	int ret;
> =20
>  	while (work_done < quota) {
> -		/* Hardware RX FIFO is empty */
> -		if (loongson_canfd_rx_is_empty_fifo(priv)) {
> +		/* Both hardware FIFO and DMA ring are empty */
> +		if (priv->rx_is_empty(priv)) {
>  			can_complete =3D true;
>  			break;
>  		}
> =20
> -		ret =3D loongson_canfd_rx_one_frame_fifo(ndev);
> +		ret =3D priv->process_rx(ndev);
> +
> +		/* DMA mode only: header arrived, waiting for payload transfer */
> +		if (ret =3D=3D -EAGAIN) {
> +			if (dma_wait_retry++ < LOONGSON_CANFD_DMA_WAIT_RETRY_MAX) {
> +				cpu_relax();
> +				continue;
> +			}
> +
> +			/* Ensure work_done < quota so napi_complete_done() runs */
> +			if (work_done >=3D quota)
> +				work_done =3D quota - 1;
> +			can_complete =3D true;
> +			break;
> +		}

[Severity: High]
Can repeated -EAGAIN returns from loongson_canfd_rx_one_frame_dma() cause
an infinite NAPI softirq livelock?

When a stranded word, incomplete frame, or stalled DMA with a non-empty
FIFO leaves rx_is_empty_dma() false (including when a remote peer places
plausible header bytes near rx_wr_pos after an overrun), this loop spins
100 times polling DMA and RX_STAT without advancing rx_rd_pos, then
loongson_canfd_rx_napi_done() sees !is_empty and immediately calls
napi_schedule() with RBNEI masked.  With work_done =3D=3D 0, net_rx_action()
does not decrement budget and keeps ksoftirqd spinning at 100% CPU
indefinitely, which also hangs napi_synchronize() during bus-off recovery.

Note also that "if (work_done >=3D quota) work_done =3D quota - 1;" is
unreachable inside "while (work_done < quota)".

[ ... ]

> @@ -2068,6 +2547,12 @@ static irqreturn_t loongson_canfd_interrupt(int ir=
q, void *dev_id)
>  			napi_schedule(&priv->napi);
>  		}
> =20
> +		if (isr & REG_INT_STAT_DMADI) {
> +			/* W1C: fresh data in the ring, schedule NAPI */
> +			regmap_write(priv->regmap, LOONGSON_CANFD_INT_STAT, REG_INT_STAT_DMAD=
I);
> +			napi_schedule(&priv->napi);
> +		}

[Severity: Medium]
Should REG_INT_STAT_DMADI be masked via loongson_canfd_irq_mask_ack() while
NAPI is scheduled or polling?

Leaving DMADI unmasked defeats NAPI interrupt coalescing under sustained
RX load, and if DMADI keeps re-asserting inside the ISR loop for
LOONGSON_CANFD_IRQ_LOOP_MAX iterations, loongson_canfd_disable_interrupts()
permanently disables all controller interrupts.  Masking DMADI here and
unmasking it alongside RBNEI in loongson_canfd_rx_napi_done() avoids both.

[ ... ]

> @@ -2223,6 +2717,7 @@ static int loongson_canfd_close(struct net_device *=
ndev)
>  	cancel_delayed_work_sync(&priv->can.restart_work);
>  	napi_disable(&priv->napi);
> =20
> +	loongson_canfd_rxdma_stop(priv);
>  	close_candev(ndev);
> =20
>  	return 0;

[Severity: Medium]
Can automatic bus-off recovery re-enable the controller and interrupts
after loongson_canfd_close() has already stopped the chip and freed the
IRQ?

loongson_canfd_close() calls loongson_canfd_chip_stop() and free_irq()
before cancel_delayed_work_sync(&priv->can.restart_work), and
can_restart_work() runs without rtnl_lock:

CPU0                                CPU1 (kworker)
loongson_canfd_close()              can_restart_work()
  loongson_canfd_chip_stop()          can_restart()
  free_irq(ndev->irq, ndev)             loongson_canfd_do_set_mode()
                                          loongson_canfd_chip_start()
                                            /* re-enables chip & IRQs */
  cancel_delayed_work_sync(...)
  napi_disable(&priv->napi)
  loongson_canfd_rxdma_stop()
  close_candev(ndev)  <-- returns with chip and IRQs still enabled

This leaves the controller active with unmasked interrupts on a shared IRQ
line after interface shutdown or device removal.  Canceling restart_work
before loongson_canfd_chip_stop() (or stopping the chip again afterward)
would prevent it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798439360.gi=
t.zhoubinbin@loongson.cn?part=3D3
