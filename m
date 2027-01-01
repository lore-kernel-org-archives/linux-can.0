Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797480;
	b=oiZQM8/yKla6cjoqtHNQffK1gxpdcS3+C1ldGlSGJpX/OqThqw4bn0KOVKypD8ZaL1sb
	 eN87Tf8KsALwD41qR1vkI/urI8HukXrTWIOtq0U+VFMwy8EC3o72GnIkLFOeZDrIXqLlc
	 O8BBIxmiVfJfCsFwFLW+9t1IS3hlWHm7gnOltUPVbR/bN+uewhoUqaoXlaF+GMbDfMOEd
	 pWww9Oi+lYhyNdrkbWdJciVkW1QCZlmbocGz8zWh9PZPYCRGyx0t4ssyLgk/cjEjpnHBp
	 S0HTv1ha8alI0ttN4GapxJTtyfgWRHVr/BnFOuNuo0l6EEuoyGxTOaHJ9CdooXs2/1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797480;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JCULFmRMXq9p+dv3LssCdsTiTBuhFZTDYJH5rgcmluc=;
	b=WV1bfExo2Ox06PSyHHjHFNZMETxWcMNzvxn7gGtwJefE3g4/62EDoipe2Ir/zxqLI8zt
	 hGYdMO+9BgHFgVTQ1cFWj4NindZPKPt7yPrvxNyP3oVVG762Q+Gl7UAPfQnpyH2BwtVoY
	 Z4/rB1V+6WZzIaAHXZyap2zG4KC7z+wrrh6P7J2Q6tVlOdX1PJ32i28s11JO/UER6ilSb
	 EqgEUl7Plg4SLr/OiY8usFt15iYiKdNBZ00RPWUfOkChcaN89IPQPOQhfejmh1AymRMGm
	 yPQMhx1Fh5LeEMfNKWg0qokaZMmLcbT4JLZkxJH148a0DZ/vCHGS8W6w2TikhLc5eWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y776HGLG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F978606A31F
	for <linux-can@vger.kernel.org>; Fri,  1 Jan 2027 09:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y776HGLG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A2D31F000C4
	for <linux-can@vger.kernel.org>; Fri,  1 Jan 2027 09:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797479;
	bh=JCULFmRMXq9p+dv3LssCdsTiTBuhFZTDYJH5rgcmluc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Y776HGLGcNYGefbNE3l3UkZCz72+WmYRMKXovjKlOPk6QKnMWx+GVgQJXuv6Z1aIn
	 RdsW7W8JjmV1Q7/2pJ69BFWZRKYzgWGQyALe8bRXFSNYZjWrDwo0vBXIRRSkM8f9MG
	 qMHHLt1mWLSpiwWRsEaD7NTYS0vddp/A5yfp68gVF/K4OcvygBDYzpuD1uTgHort/B
	 CwitTYGmLpjU6z0FV4glw4yh34g3GckifmZWteqB3q04rGMUY3ZEqHhRlNi/otulvL
	 MYEJ7+wORJM3bhIQQELYoj4uklEgG9yAyIbqf0SZIoXMFWEidl7R2GTvlxPgatOyyo
	 nKBkBBuCjerGA==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so9327510a12.0
        for <linux-can@vger.kernel.org>; Fri, 01 Jan 2027 01:57:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHCqpG8u70TBSMykmkgWTHMLPQXhDHSj9v/3tLjDkNkm7f1FxvliN+tXXClfXm9Y0af0vuYFnLrLik=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkx+sQfS+1WRTDsqXaKIVojWQKm4cnGyOIZZMAfoGURaxy0eTi
	LdH/BHH/N4C9TbHpDKUIOiUP3ZrvSu2hjFVDTzWd7WC93u7GJAXGLJchdt6ubYQArRhAb+cktSs
	OSk34JIBEJbEGtv7mlf2QHrHQD8AS8gA=
X-Received: by 2002:a05:6402:42c2:b0:6d9:6d9c:3154 with SMTP id
 4fb4d7f45d1cf-6d96d9c3215mr8621346a12.30.1798797478149; Fri, 01 Jan 2027
 01:57:58 -0800 (PST)
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1798439360.git.zhoubinbin@loongson.cn> <9b7937888c8403747945266350dee884760e7f04.1798439360.git.zhoubinbin@loongson.cn>
In-Reply-To: <9b7937888c8403747945266350dee884760e7f04.1798439360.git.zhoubinbin@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 1 Jan 2027 17:57:46 +0800
X-Gmail-Original-Message-ID: <CAAhV-H4sgsgOJAd1dF+JqCOAxOc5Zf8KihwkoMLPcdcVTOdwDQ@mail.gmail.com>
X-Gm-Features: Aa3M54ojhS2Y3eHZtLHtzICUmKQ41D4vpLwmta4AfmllPiT-u2sTpZTbVTyU-ds
Message-ID: <CAAhV-H4sgsgOJAd1dF+JqCOAxOc5Zf8KihwkoMLPcdcVTOdwDQ@mail.gmail.com>
Subject: Re: [PATCH v10 3/3] can: loongson_canfd: Add RXDMA support
To: Binbin Zhou <zhoubinbin@loongson.cn>
Cc: Binbin Zhou <zhoubb.aaron@gmail.com>, Huacai Chen <chenhuacai@loongson.cn>, 
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	Bingxiong Li <libingxiong@loongson.cn>, Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	linux-can@vger.kernel.org, jeffbai@aosc.io
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Binbin,

On Mon, Dec 28, 2026 at 3:33=E2=80=AFPM Binbin Zhou <zhoubinbin@loongson.cn=
> wrote:
>
> Add optional RX DMA support to the Loongson CAN-FD driver.
>
> When an "rx" DMA channel is available, incoming frames are moved into
> a ring buffer by a cyclic DMA transfer and read directly from there,
> reducing MMIO accesses and improving RX throughput under high traffic.
>
> The DMA path is fully transparent to the networking stack; the driver
> falls back to FIFO polling when no DMA channel is present.
>
> Co-developed-by: Bingxiong Li <libingxiong@loongson.cn>
> Signed-off-by: Bingxiong Li <libingxiong@loongson.cn>
> Signed-off-by: Binbin Zhou <zhoubinbin@loongson.cn>
> ---
>  drivers/net/can/loongson_canfd.c | 614 +++++++++++++++++++++++++++++--
>  1 file changed, 590 insertions(+), 24 deletions(-)
>
> diff --git a/drivers/net/can/loongson_canfd.c b/drivers/net/can/loongson_=
canfd.c
> index 5b6371800e08..4c72b67cc514 100644
> --- a/drivers/net/can/loongson_canfd.c
> +++ b/drivers/net/can/loongson_canfd.c
> @@ -14,6 +14,8 @@
>  #include <linux/clocksource.h>
>  #include <linux/delay.h>
>  #include <linux/device.h>
> +#include <linux/dmaengine.h>
> +#include <linux/dma-mapping.h>
>  #include <linux/interrupt.h>
>  #include <linux/module.h>
>  #include <linux/netdevice.h>
> @@ -365,6 +367,9 @@
>  #define LOONGSON_CANFD_HWTS_SLEW_SHIFT         3
>  #define LOONGSON_CANFD_HWTS_SLEW_BAND_NS       2000
>
> +/* cpu_relax() iterations waiting for the DMA to finish a peeked frame *=
/
> +#define LOONGSON_CANFD_DMA_WAIT_RETRY_MAX      100
> +
>  /**
>   * struct loongson_canfd_hwts - Hardware timestamp state
>   * @cc: Cycle counter abstracting the 16-bit timestamp counter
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
> + * @read_rx_word: Callback for fetching one 32-bit word (DMA or poll mod=
e)
> + * @rx_is_empty: Predicate: true if the hardware RX FIFO has no frame
> + * @process_rx: Callback that consumes one frame from the RX stream
>   */
>  struct loongson_canfd_priv {
>         struct can_priv         can;
> @@ -421,6 +436,20 @@ struct loongson_canfd_priv {
>         u8                      tx_len[LOONGSON_CANFD_TXBUF_NUM];
>         spinlock_t              tx_lock;        /* protect the sending qu=
eue */
>         struct loongson_canfd_hwts      hwts;
> +
> +       /* RX ring 64-bit monotonic positions, in 32-bit words */
> +       struct dma_chan         *rx_ch;
> +       dma_cookie_t            rx_cookie;
> +       dma_addr_t              rx_dma_addr;
> +       __le32                  *rx_cpu_buf;
> +
> +       u64                     rx_rd_pos;
> +       u64                     rx_wr_pos;
> +       u32                     rx_wr_off;
> +
> +       u32 (*read_rx_word)(struct loongson_canfd_priv *priv);
> +       bool (*rx_is_empty)(struct loongson_canfd_priv *priv);
> +       int (*process_rx)(struct net_device *ndev);
>  };
>
>  /**
> @@ -522,6 +551,202 @@ static void loongson_canfd_irq_mask_ack(struct loon=
gson_canfd_priv *priv, u32 bi
>         regmap_write(priv->regmap, LOONGSON_CANFD_INT_STAT, bits);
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
> +       struct dma_tx_state state;
> +       u32 off;
> +
> +       if (dmaengine_tx_status(priv->rx_ch, priv->rx_cookie, &state) !=
=3D
> +           DMA_IN_PROGRESS)
> +               return;
> +
> +       if (state.residue > LOONGSON_CANFD_RXBUF_SZ)
> +               state.residue =3D LOONGSON_CANFD_RXBUF_SZ;
> +
> +       off =3D (LOONGSON_CANFD_RXBUF_SZ - state.residue) / DMA_SLAVE_BUS=
WIDTH_4_BYTES;
> +       off %=3D LOONGSON_CANFD_RXBUF_WORDS;
> +
> +       if (off < priv->rx_wr_off)
> +               /* The DMA engine wrapped around the end of the ring. */
> +               priv->rx_wr_pos +=3D LOONGSON_CANFD_RXBUF_WORDS - priv->r=
x_wr_off + off;
> +       else
> +               priv->rx_wr_pos +=3D off - priv->rx_wr_off;
> +
> +       priv->rx_wr_off =3D off;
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
> +static u32 loongson_canfd_read_rx_word_dma(struct loongson_canfd_priv *p=
riv)
> +{
> +       u32 idx =3D priv->rx_rd_pos % LOONGSON_CANFD_RXBUF_WORDS;
> +
> +       priv->rx_rd_pos++;
> +       return le32_to_cpu(priv->rx_cpu_buf[idx]);
> +}
> +
> +/**
> + * loongson_canfd_ring_peek() - Peek one word from the DMA ring
> + * @priv: Driver private data
> + * @pos: 64-bit monotonic word position
> + *
> + * Return: word at @pos without advancing rx_rd_pos.
> + */
> +static u32 loongson_canfd_ring_peek(struct loongson_canfd_priv *priv, u6=
4 pos)
> +{
> +       u32 idx =3D pos % LOONGSON_CANFD_RXBUF_WORDS;
> +
> +       return le32_to_cpu(priv->rx_cpu_buf[idx]);
> +}
> +
> +static void loongson_canfd_rxdma_free(struct loongson_canfd_priv *priv)
> +{
> +       struct device *dma_dev =3D dmaengine_get_dma_device(priv->rx_ch);
> +
> +       dma_free_coherent(dma_dev, LOONGSON_CANFD_RXBUF_SZ, priv->rx_cpu_=
buf,
> +                         priv->rx_dma_addr);
> +       priv->rx_cpu_buf =3D NULL;
> +}
> +
> +static void loongson_canfd_rxdma_remove(struct loongson_canfd_priv *priv=
)
> +{
> +       if (!priv->rx_ch)
> +               return;
> +
> +       dmaengine_terminate_sync(priv->rx_ch);
> +       loongson_canfd_rxdma_free(priv);
> +       dma_release_channel(priv->rx_ch);
> +       priv->rx_ch =3D NULL;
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
> +       struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +       struct device *dma_dev =3D dmaengine_get_dma_device(priv->rx_ch);
> +       struct dma_slave_config config;
> +       int ret;
> +
> +       priv->rx_cpu_buf =3D dma_alloc_coherent(dma_dev, LOONGSON_CANFD_R=
XBUF_SZ,
> +                                             &priv->rx_dma_addr, GFP_KER=
NEL);
> +       if (!priv->rx_cpu_buf) {
> +               dma_release_channel(priv->rx_ch);
> +               priv->rx_ch =3D NULL;
> +               return -ENOMEM;
> +       }
> +
> +       memset(&config, 0, sizeof(config));
> +       config.src_addr =3D priv->mem_res->start + LOONGSON_CANFD_RX_DATA=
;
> +       config.src_addr_width =3D DMA_SLAVE_BUSWIDTH_4_BYTES;
> +
> +       ret =3D dmaengine_slave_config(priv->rx_ch, &config);
> +       if (ret < 0) {
> +               netdev_err(ndev, "RX DMA channel config failed\n");
> +               goto err_config;
> +       }
> +
> +       /* Do not start DMA in probe; it is started in open() */
> +       return 0;
> +
> +err_config:
> +       loongson_canfd_rxdma_free(priv);
> +       dma_release_channel(priv->rx_ch);
> +       priv->rx_ch =3D NULL;
> +       return ret;
> +}
You can change the order of loongson_canfd_rxdma_remove() and
loongson_canfd_rxdma_init() to adapt their callers.

Others look good to me.

Reviewed-by: Huacai Chen <chenhuacai@loongson.cn>

Huacai
> +
> +/**
> + * loongson_canfd_rxdma_start() - Submit the cyclic DMA and run it conti=
nuously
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
> +       struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +       struct dma_async_tx_descriptor *desc;
> +
> +       if (!priv->rx_ch)
> +               return 0;
> +
> +       priv->rx_rd_pos =3D 0;
> +       priv->rx_wr_pos =3D 0;
> +       priv->rx_wr_off =3D 0;
> +
> +       desc =3D dmaengine_prep_dma_cyclic(priv->rx_ch, priv->rx_dma_addr=
,
> +                                        LOONGSON_CANFD_RXBUF_SZ,
> +                                        LOONGSON_CANFD_RXBUF_SZ,
> +                                        DMA_DEV_TO_MEM, 0);
> +       if (IS_ERR_OR_NULL(desc)) {
> +               netdev_err(ndev, "RX DMA cyclic prep failed\n");
> +               return desc ? PTR_ERR(desc) : -EBUSY;
> +       }
> +
> +       priv->rx_cookie =3D dmaengine_submit(desc);
> +       if (dma_submit_error(priv->rx_cookie)) {
> +               netdev_err(ndev, "RX DMA submit failed\n");
> +               dmaengine_terminate_sync(priv->rx_ch);
> +               return -EIO;
> +       }
> +
> +       dma_async_issue_pending(priv->rx_ch);
> +
> +       /* Skip zero-fill produced before the controller is enabled */
> +       loongson_canfd_dma_sync_wr(priv);
> +       priv->rx_rd_pos =3D priv->rx_wr_pos;
> +
> +       return 0;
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
> +       if (!priv->rx_ch)
> +               return;
> +
> +       dmaengine_terminate_sync(priv->rx_ch);
> +}
> +
>  /**
>   * loongson_canfd_read_rx_word_fifo() - Read RX data in poll mode
>   * @priv: Driver private data
> @@ -960,6 +1185,8 @@ static void loongson_canfd_apply_ctrlmode(struct loo=
ngson_canfd_priv *priv)
>   * Interrupt sources used by the RX path:
>   *   RBNEI  Primary wake-up on FIFO empty -> non-empty edge; the only
>   *          source that fires on a quiet bus.
> + *   DMADI  Secondary wake-up once per cyclic period while the engine
> + *          is moving data; enabled only when a DMA channel exists.
>   *   DOI    Safety net when the hardware FIFO overflows.
>   *
>   * Return: 0 on success, negative error on failure.
> @@ -985,6 +1212,9 @@ static int loongson_canfd_chip_start(struct net_devi=
ce *ndev)
>                   REG_INT_STAT_EWLI  | REG_INT_STAT_FCSI   |
>                   REG_INT_STAT_DOI;
>
> +       if (priv->rx_ch)
> +               int_ena |=3D REG_INT_STAT_DMADI;
> +
>         if (priv->can.ctrlmode & CAN_CTRLMODE_BERR_REPORTING)
>                 int_ena |=3D REG_INT_STAT_ALI | REG_INT_STAT_BEI;
>
> @@ -1038,14 +1268,25 @@ static int loongson_canfd_do_set_mode(struct net_=
device *ndev, enum can_mode mod
>
>         switch (mode) {
>         case CAN_MODE_START:
> +               /* Quiesce interrupts and NAPI before resetting the hardw=
are */
> +               loongson_canfd_disable_interrupts(priv);
>                 napi_synchronize(&priv->napi);
>
> +               loongson_canfd_rxdma_stop(priv);
> +
>                 scoped_guard(spinlock_irqsave, &priv->tx_lock)
>                         loongson_canfd_reset(ndev);
>
> +               ret =3D loongson_canfd_rxdma_start(ndev);
> +               if (ret) {
> +                       netdev_err(ndev, "RX DMA restart failed\n");
> +                       return ret;
> +               }
> +
>                 ret =3D loongson_canfd_chip_start(ndev);
>                 if (ret < 0) {
>                         netdev_err(ndev, "Failed to start chip\n");
> +                       loongson_canfd_rxdma_stop(priv);
>                         return ret;
>                 }
>
> @@ -1350,12 +1591,11 @@ static void loongson_canfd_rx_note_bad(struct net=
_device *ndev)
>  {
>         struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
>         u32 guard =3D LOONGSON_CANFD_RXBUF_WORDS;
> -       u32 data;
>
>         ndev->stats.rx_dropped++;
>
> -       while (guard-- && !loongson_canfd_rx_is_empty_fifo(priv))
> -               regmap_read(priv->regmap, LOONGSON_CANFD_RX_DATA, &data);
> +       while (guard-- && !priv->rx_is_empty(priv))
> +               priv->read_rx_word(priv);
>  }
>
>  /**
> @@ -1373,8 +1613,8 @@ static bool loongson_canfd_rx_hdr_valid(struct net_=
device *ndev,
>  {
>         struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
>
> -       d->hdr0 =3D loongson_canfd_read_rx_word_fifo(priv);
> -       d->hdr1 =3D loongson_canfd_read_rx_word_fifo(priv);
> +       d->hdr0 =3D priv->read_rx_word(priv);
> +       d->hdr1 =3D priv->read_rx_word(priv);
>
>         d->rwcnt =3D FIELD_GET(REG_FRAME_META1_RWCNT, d->hdr1);
>         if (d->rwcnt < 2)
> @@ -1455,8 +1695,7 @@ static int loongson_canfd_rx_deliver(struct net_dev=
ice *ndev,
>                 cfd->len =3D d->dbcnt;
>
>         for (i =3D 0; i < d->dbcnt; i +=3D LOONGSON_CANFD_DW_BYTE)
> -               put_unaligned_le32(loongson_canfd_read_rx_word_fifo(priv)=
,
> -                                  cfd->data + i);
> +               put_unaligned_le32(priv->read_rx_word(priv), cfd->data + =
i);
>
>         if (!d->is_rtr)
>                 stats->rx_bytes +=3D cfd->len;
> @@ -1470,10 +1709,203 @@ static int loongson_canfd_rx_deliver(struct net_=
device *ndev,
>         }
>
>         netif_receive_skb(skb);
> +       return 0;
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
> +       u32 rx_stat;
> +
> +       loongson_canfd_dma_sync_wr(priv);
> +
> +       /*
> +        * Any unread words (or pointer inversion) must be processed or
> +        * resynchronized by process_rx() rather than discarded here.
> +        */
> +       if (priv->rx_wr_pos !=3D priv->rx_rd_pos)
> +               return false;
> +
> +       regmap_read(priv->regmap, LOONGSON_CANFD_RX_STAT, &rx_stat);
> +
> +       /* A complete frame is waiting in the FIFO */
> +       if (FIELD_GET(REG_RX_STAT_RXFRC, rx_stat))
> +               return false;
> +
> +       /* RXE may transiently assert while the FIFO is being refilled */
> +       return !!(rx_stat & REG_RX_STAT_RXE);
> +}
> +
> +/**
> + * loongson_canfd_rx_one_frame_dma_overrun() - Recover from a DMA ring o=
verrun
> + * @ndev: Network device
> + *
> + * The engine overwrote unread data. Resync on the oldest still-valid
> + * word instead of discarding the whole ring.
> + *
> + * Return: 0, meaning "resynced, nothing consumed".
> + */
> +static int loongson_canfd_rx_one_frame_dma_overrun(struct net_device *nd=
ev)
> +{
> +       struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +       struct net_device_stats *stats =3D &ndev->stats;
> +
> +       if (net_ratelimit())
> +               netdev_warn(ndev, "RX DMA overrun, resyncing\n");
> +
> +       stats->rx_errors++;
> +       stats->rx_over_errors++;
> +       stats->rx_dropped++;
> +
> +       loongson_canfd_dma_sync_wr(priv);
> +
> +       /* Words older than rx_wr_pos - RXDMA_NUM are already overwritten=
 */
> +       if (priv->rx_wr_pos > LOONGSON_CANFD_RXBUF_WORDS - 2)
> +               priv->rx_rd_pos =3D priv->rx_wr_pos - LOONGSON_CANFD_RXBU=
F_WORDS + 2;
> +       else
> +               priv->rx_rd_pos =3D 0;
>
>         return 0;
>  }
>
> +/**
> + * loongson_canfd_rx_one_frame_dma_bad_hdr() - Recover from an invalid h=
eader
> + * @ndev: Network device
> + * @d: Descriptor containing the bad hdr0/hdr1/rwcnt
> + * @saved_pos: rx_rd_pos before the two header words were read
> + *
> + * Zero headers indicate DMA zero-fill and are dropped silently by
> + * realigning the reader on the write pointer. Non-zero implausible
> + * headers mean the reader landed mid-frame; walk forward one word at
> + * a time looking for the next plausible header, bounded to 32 words.
> + *
> + * Return:
> + *   1        - one word discarded, keep polling
> + *   -ENODATA - pointers realigned on the write pointer, NAPI may stop
> + */
> +static int loongson_canfd_rx_one_frame_dma_bad_hdr(struct net_device *nd=
ev,
> +                                                  const struct loongson_=
canfd_rx_desc *d,
> +                                                  u64 saved_pos)
> +{
> +       struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +       struct net_device_stats *stats =3D &ndev->stats;
> +       u32 tries;
> +       u64 pos;
> +
> +       /* Zero header: DMA zero-fill. Realign on the write pointer. */
> +       if (d->hdr0 =3D=3D 0 && d->hdr1 =3D=3D 0) {
> +               loongson_canfd_dma_sync_wr(priv);
> +               priv->rx_rd_pos =3D priv->rx_wr_pos;
> +               return -ENODATA;
> +       }
> +
> +       /* Non-zero implausible header: scan forward for a plausible one =
*/
> +       stats->rx_dropped++;
> +
> +       for (tries =3D 0, pos =3D saved_pos + 1;
> +            tries < 32 && pos + 1 < priv->rx_wr_pos;
> +            tries++, pos++) {
> +               u32 h0 =3D loongson_canfd_ring_peek(priv, pos);
> +               u32 h1 =3D loongson_canfd_ring_peek(priv, pos + 1);
> +
> +               /* Zero-fill tail */
> +               if (h0 =3D=3D 0 && h1 =3D=3D 0) {
> +                       loongson_canfd_dma_sync_wr(priv);
> +                       priv->rx_rd_pos =3D priv->rx_wr_pos;
> +                       return -ENODATA;
> +               }
> +
> +               if (loongson_canfd_hdr_plausible(h0, h1)) {
> +                       priv->rx_rd_pos =3D pos;
> +                       return 1;
> +               }
> +       }
> +
> +       /* No plausible header nearby: resync on the write pointer */
> +       loongson_canfd_dma_sync_wr(priv);
> +       priv->rx_rd_pos =3D priv->rx_wr_pos;
> +       return -ENODATA;
> +}
> +
> +/**
> + * loongson_canfd_rx_one_frame_dma() - Process one RX step in DMA mode
> + * @ndev: Network device
> + *
> + * Return:
> + *   1        - one frame consumed (or dropped on malformed header/OOM)
> + *   0        - ring pointers were resynced, nothing consumed
> + *   -EAGAIN  - header read but payload not yet resident in the ring
> + *   -ENODATA - invalid/zero header encountered and read pointer realign=
ed
> + *              to the DMA write pointer
> + */
> +static int loongson_canfd_rx_one_frame_dma(struct net_device *ndev)
> +{
> +       struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +       struct net_device_stats *stats =3D &ndev->stats;
> +       u64 avail, saved_rd_pos =3D priv->rx_rd_pos;
> +       struct loongson_canfd_rx_desc d;
> +       int ret;
> +
> +       /* Guard against unsigned underflow: rd past wr means desync */
> +       if (priv->rx_wr_pos < priv->rx_rd_pos) {
> +               if (net_ratelimit())
> +                       netdev_warn(ndev, "RX pointer inversion: rd=3D%ll=
u wr=3D%llu, resync\n",
> +                                   priv->rx_rd_pos, priv->rx_wr_pos);
> +
> +               stats->rx_dropped++;
> +
> +               priv->rx_rd_pos =3D priv->rx_wr_pos;
> +               return 0;
> +       }
> +
> +       avail =3D priv->rx_wr_pos - priv->rx_rd_pos;
> +
> +       if (avail > LOONGSON_CANFD_RXBUF_WORDS)
> +               return loongson_canfd_rx_one_frame_dma_overrun(ndev);
> +
> +       if (avail < 2)
> +               return -EAGAIN;
> +
> +       if (!loongson_canfd_rx_hdr_valid(ndev, &d))
> +               return loongson_canfd_rx_one_frame_dma_bad_hdr(ndev, &d, =
saved_rd_pos);
> +
> +       /*
> +        * Re-sample the DMA position: it may have advanced while the
> +        * header words were being read. If the payload is not fully
> +        * resident yet, roll the read position back and let NAPI retry.
> +        */
> +       loongson_canfd_dma_sync_wr(priv);
> +
> +       if (priv->rx_wr_pos < priv->rx_rd_pos) {
> +               priv->rx_rd_pos =3D priv->rx_wr_pos;
> +               return 0;
> +       }
> +
> +       if (priv->rx_wr_pos - priv->rx_rd_pos < d.rwcnt - 2) {
> +               priv->rx_rd_pos =3D saved_rd_pos;
> +               return -EAGAIN;
> +       }
> +
> +       ret =3D loongson_canfd_rx_deliver(ndev, &d);
> +       if (ret !=3D -ENOMEM)
> +               return 1;
> +
> +       /* Header was valid; skip the full frame (header + payload) on OO=
M */
> +       stats->rx_dropped++;
> +       priv->rx_rd_pos =3D saved_rd_pos + d.rwcnt;
> +
> +       return 1;
> +}
> +
>  /**
>   * loongson_canfd_rx_one_frame_fifo() - Process one RX step in FIFO mode
>   * @ndev: Network device
> @@ -1497,11 +1929,10 @@ static int loongson_canfd_rx_one_frame_fifo(struc=
t net_device *ndev)
>         if (ret =3D=3D -ENOMEM) {
>                 struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
>                 u32 words =3D d.dbcnt / LOONGSON_CANFD_DW_BYTE;
> -               u32 data;
>
>                 ndev->stats.rx_dropped++;
> -               while (words-- && !loongson_canfd_rx_is_empty_fifo(priv))
> -                       regmap_read(priv->regmap, LOONGSON_CANFD_RX_DATA,=
 &data);
> +               while (words-- && !priv->rx_is_empty(priv))
> +                       priv->read_rx_word(priv);
>         }
>
>         return 1;
> @@ -1724,14 +2155,17 @@ static void loongson_canfd_update_state_after_rxt=
x(struct net_device *ndev)
>   * @can_complete: True if the poll loop stopped before exhausting quota
>   * @work_done: Number of frames processed during this poll
>   *
> - * The RX interrupt is re-armed only after the loop actually quiesced;
> - * a quota-limited exit keeps NAPI scheduled to poll again.
> + * Re-arms RBNEI only when both the hardware RX FIFO and the DMA ring
> + * (if active) are drained. If polling stopped early due to a transient
> + * DMA transfer delay (-EAGAIN), NAPI is completed and immediately
> + * rescheduled while keeping RBNEI masked.
>   */
>  static void loongson_canfd_rx_napi_done(struct napi_struct *napi,
>                                         bool can_complete, int work_done)
>  {
>         struct net_device *ndev =3D napi->dev;
>         struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +       bool is_empty;
>
>         if (!can_complete)
>                 return;
> @@ -1745,19 +2179,36 @@ static void loongson_canfd_rx_napi_done(struct na=
pi_struct *napi,
>         if (work_done > 0)
>                 loongson_canfd_update_state_after_rxtx(ndev);
>
> +       /*
> +        * Sample stream emptiness before calling napi_complete_done() so
> +        * DMA write pointer synchronization occurs while NAPI ownership =
is
> +        * still held, avoiding races with DMADI interrupts on other CPUs=
.
> +        * In FIFO mode, this always evaluates to true.
> +        */
> +       is_empty =3D priv->rx_is_empty(priv);
> +
>         if (!napi_complete_done(napi, work_done))
>                 return;
>
> +       /*
> +        * Pending data remains (e.g. DMA payload was still in flight on
> +        * -EAGAIN timeout): reschedule NAPI immediately with RBNEI maske=
d.
> +        */
> +       if (!is_empty) {
> +               napi_schedule(napi);
> +               return;
> +       }
> +
>         /* Quiescent: unmask RBNEI for the next empty -> non-empty edge *=
/
>         regmap_write(priv->regmap, LOONGSON_CANFD_INT_MASK,
>                      FIELD_PREP(REG_INT_MASK_CLR, REG_INT_STAT_RBNEI));
>
>         /*
>          * Re-check after unmasking RBNEI to close the race window where =
a
> -        * new frame arrived in the hardware FIFO between our emptiness c=
heck
> -        * and unmasking the interrupt.
> +        * frame arrived in the FIFO or landed in the DMA ring before the
> +        * interrupt was unmasked.
>          */
> -       if (!loongson_canfd_rx_is_empty_fifo(priv))
> +       if (!priv->rx_is_empty(priv))
>                 napi_schedule(napi);
>  }
>
> @@ -1766,8 +2217,8 @@ static void loongson_canfd_rx_napi_done(struct napi=
_struct *napi,
>   * @napi: NAPI structure
>   * @quota: Maximum number of frames to process
>   *
> - * Drains frames directly from the hardware RX FIFO until either the FIF=
O
> - * becomes empty or @quota is reached.
> + * Works identically in both DMA mode and FIFO poll mode via the
> + * priv->rx_is_empty() and priv->process_rx() callbacks.
>   *
>   * Return: Number of frames processed.
>   */
> @@ -1775,17 +2226,41 @@ static int loongson_canfd_rx_napi(struct napi_str=
uct *napi, int quota)
>  {
>         struct net_device *ndev =3D napi->dev;
>         struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +       int dma_wait_retry =3D 0, work_done =3D 0;
>         bool can_complete =3D false;
> -       int work_done =3D 0, ret;
> +       int ret;
>
>         while (work_done < quota) {
> -               /* Hardware RX FIFO is empty */
> -               if (loongson_canfd_rx_is_empty_fifo(priv)) {
> +               /* Both hardware FIFO and DMA ring are empty */
> +               if (priv->rx_is_empty(priv)) {
>                         can_complete =3D true;
>                         break;
>                 }
>
> -               ret =3D loongson_canfd_rx_one_frame_fifo(ndev);
> +               ret =3D priv->process_rx(ndev);
> +
> +               /* DMA mode only: header arrived, waiting for payload tra=
nsfer */
> +               if (ret =3D=3D -EAGAIN) {
> +                       if (dma_wait_retry++ < LOONGSON_CANFD_DMA_WAIT_RE=
TRY_MAX) {
> +                               cpu_relax();
> +                               continue;
> +                       }
> +
> +                       /* Ensure work_done < quota so napi_complete_done=
() runs */
> +                       if (work_done >=3D quota)
> +                               work_done =3D quota - 1;
> +                       can_complete =3D true;
> +                       break;
> +               }
> +
> +               /* DMA mode only: ring pointers realigned after zero-fill=
/bad header */
> +               if (ret =3D=3D -ENODATA) {
> +                       can_complete =3D true;
> +                       break;
> +               }
> +
> +               dma_wait_retry =3D 0;
> +
>                 if (ret =3D=3D 1)
>                         work_done++;
>         }
> @@ -2028,6 +2503,10 @@ static void loongson_canfd_tx_interrupt(struct net=
_device *ndev)
>   * @irq: IRQ number
>   * @dev_id: Device identifier (net_device)
>   *
> + * RBNEI is mask-clear-schedule; it is unmasked later by rx_napi_done() =
once
> + * the FIFO is empty. DMADI is edge-triggered (W1C) and simply schedules=
 NAPI;
> + * the channel is never paused, so nothing to resume.
> + *
>   * Return: IRQ_HANDLED if interrupt was handled, IRQ_NONE otherwise.
>   */
>  static irqreturn_t loongson_canfd_interrupt(int irq, void *dev_id)
> @@ -2068,6 +2547,12 @@ static irqreturn_t loongson_canfd_interrupt(int ir=
q, void *dev_id)
>                         napi_schedule(&priv->napi);
>                 }
>
> +               if (isr & REG_INT_STAT_DMADI) {
> +                       /* W1C: fresh data in the ring, schedule NAPI */
> +                       regmap_write(priv->regmap, LOONGSON_CANFD_INT_STA=
T, REG_INT_STAT_DMADI);
> +                       napi_schedule(&priv->napi);
> +               }
> +
>                 if (isr & REG_INT_STAT_TXBHCI) {
>                         loongson_canfd_irq_mask_ack(priv, REG_INT_STAT_TX=
BHCI);
>
> @@ -2159,6 +2644,9 @@ static netdev_tx_t loongson_canfd_start_xmit(struct=
 sk_buff *skb, struct net_dev
>   * loongson_canfd_open() - Open the network device
>   * @ndev: Network device
>   *
> + * Start DMA first, then enable the controller: as soon as chip_start()
> + * pushes data into RX_DATA, the DMA must already be ready.
> + *
>   * Return: 0 on success, negative error on failure.
>   */
>  static int loongson_canfd_open(struct net_device *ndev)
> @@ -2182,10 +2670,14 @@ static int loongson_canfd_open(struct net_device =
*ndev)
>                 goto exit_napi_disable;
>         }
>
> +       ret =3D loongson_canfd_rxdma_start(ndev);
> +       if (ret)
> +               goto exit_free_irq;
> +
>         ret =3D loongson_canfd_chip_start(ndev);
>         if (ret < 0) {
>                 netdev_err(ndev, "Chip start failed\n");
> -               goto exit_free_irq;
> +               goto exit_stop_dma;
>         }
>
>         netdev_info(ndev, "Loongson CANFD device registered\n");
> @@ -2193,6 +2685,8 @@ static int loongson_canfd_open(struct net_device *n=
dev)
>
>         return 0;
>
> +exit_stop_dma:
> +       loongson_canfd_rxdma_stop(priv);
>  exit_free_irq:
>         free_irq(ndev->irq, ndev);
>  exit_napi_disable:
> @@ -2223,6 +2717,7 @@ static int loongson_canfd_close(struct net_device *=
ndev)
>         cancel_delayed_work_sync(&priv->can.restart_work);
>         napi_disable(&priv->napi);
>
> +       loongson_canfd_rxdma_stop(priv);
>         close_candev(ndev);
>
>         return 0;
> @@ -2347,6 +2842,66 @@ static void loongson_canfd_setup_can_priv(struct n=
et_device *ndev, u32 clk_rate)
>                                        CAN_CTRLMODE_CC_LEN8_DLC;
>  }
>
> +/**
> + * loongson_canfd_rxdma_setup() - Decide RX mode and arm DMA if availabl=
e
> + * @ndev: Network device
> + *
> + * On return @priv->rx_ch is either a valid channel (DMA mode) or
> + * NULL (poll mode or failure); it is never an ERR_PTR.
> + *
> + * Return: 0 on success (DMA or poll mode), -EPROBE_DEFER if the DMA
> + *         controller is not ready yet, negative error code otherwise.
> + */
> +static int loongson_canfd_rxdma_setup(struct net_device *ndev)
> +{
> +       struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +       struct device *dev =3D ndev->dev.parent;
> +       int ret;
> +
> +       priv->rx_ch =3D dma_request_chan(dev, "rx");
> +       if (IS_ERR(priv->rx_ch)) {
> +               ret =3D PTR_ERR(priv->rx_ch);
> +               priv->rx_ch =3D NULL;
> +
> +               if (ret =3D=3D -EPROBE_DEFER)
> +                       return -EPROBE_DEFER;
> +
> +               /*
> +                * -ENODEV: firmware describes no "rx" channel. Normal on
> +                * poll-mode platforms, so log at info level, not warn.
> +                */
> +               if (ret =3D=3D -ENODEV) {
> +                       dev_info(dev,
> +                                "No RX DMA channel, using FIFO poll mode=
");
> +                       return 0;
> +               }
> +
> +               /* Anything else is a real DMA setup problem */
> +               return dev_err_probe(dev, ret,
> +                                    "Failed to request RX DMA channel");
> +       }
> +
> +       ret =3D loongson_canfd_rxdma_init(ndev);
> +       if (ret) {
> +               /*
> +                * rxdma_init() has already released the channel and set
> +                * rx_ch to NULL on both paths.
> +                */
> +               if (ret !=3D -ENOMEM)
> +                       return ret;
> +
> +               dev_warn(dev,
> +                        "RX DMA buffer alloc failed, using FIFO poll mod=
e");
> +               return 0;
> +       }
> +
> +       priv->read_rx_word =3D loongson_canfd_read_rx_word_dma;
> +       priv->rx_is_empty =3D loongson_canfd_rx_is_empty_dma;
> +       priv->process_rx =3D loongson_canfd_rx_one_frame_dma;
> +
> +       return 0;
> +}
> +
>  static int loongson_canfd_probe(struct platform_device *pdev)
>  {
>         struct loongson_canfd_priv *priv;
> @@ -2393,18 +2948,28 @@ static int loongson_canfd_probe(struct platform_d=
evice *pdev)
>         ndev->ethtool_ops =3D &loongson_canfd_ethtool_ops;
>         SET_NETDEV_DEV(ndev, dev);
>
> +       priv->read_rx_word =3D loongson_canfd_read_rx_word_fifo;
> +       priv->rx_is_empty =3D loongson_canfd_rx_is_empty_fifo;
> +       priv->process_rx =3D loongson_canfd_rx_one_frame_fifo;
> +
> +       ret =3D loongson_canfd_rxdma_setup(ndev);
> +       if (ret)
> +               goto err_candev_free;
> +
>         netif_napi_add(ndev, &priv->napi, loongson_canfd_rx_napi);
>
>         ret =3D register_candev(ndev);
>         if (ret) {
>                 dev_err(dev, "register_candev failed with %d", ret);
> -               goto err_candev_free;
> +               goto err_napi_del;
>         }
>
>         return 0;
>
> -err_candev_free:
> +err_napi_del:
>         netif_napi_del(&priv->napi);
> +       loongson_canfd_rxdma_remove(priv);
> +err_candev_free:
>         free_candev(ndev);
>         return ret;
>  }
> @@ -2420,6 +2985,7 @@ static void loongson_canfd_remove(struct platform_d=
evice *pdev)
>
>         unregister_candev(ndev);
>         netif_napi_del(&priv->napi);
> +       loongson_canfd_rxdma_remove(priv);
>         free_candev(ndev);
>  }
>
> --
> 2.52.0
>
