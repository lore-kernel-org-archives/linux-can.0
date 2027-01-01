Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796717;
	b=xAaSRtMsxH/KvqLgGyZ56fnvKtCLUfmbjaIaC+mJHSdXPxAU9jPfFbLhWXqoxFGTE3iw
	 QhI5gbUVdqXoCFUZtbjLEavtkyT1FnpfPMgsuZ/BImbilZSnc9dhk04nYRbnCjEVcWveA
	 6sukRfagAGA5C2r0TsZcjL/TvYXu+FC3/5Ov8++kYcvXyq5CAPvM/JKjng34Ezyi5HfLz
	 e1lxO14ppVpqOsmAzcER6NklIwe8d9gk5kE65shPri8B4AI8T/D9Vq+yJwVqmT2HwsOTV
	 4CNy5kOEvJBe0swLzEIrhTnT/ER1Ua2NcTl1cCn+fo9vZYeEbXnnQX01IPgf6sGa97Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796717;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iABW/kAqxiRHoZ1KmaQlpLRkfMtT7zue6FSUuU3+kbE=;
	b=jHk8mMQdxDMWMYEc9loS7LzV3Avi4FKi32WE3J+43Hen5X25g5gu0Ljm0NfSN7e4Sw2c
	 J5DjLYWGzLTEGlp5qGpTCi9BsS/fwRqpn16PEiH1VoHEq/O5CrLznYaOAJblOADC+KYAm
	 FcgY46OPAXtKKkof8r6rfXlhj+2GB0nJfdD4TIZ9cebupjMyUqymqqMF1S6n+KtqR9Y5Z
	 mStAh5p046eTYp0+cT2eJKNK5jtMC2k0gkw6sDW2dYai9hWkKxZGGonTnuMxzalfZ/tJB
	 B1ghCDN7c+xeXKb5dg9F3wiJexdzjzSrn2lUOMTRwNYLgDZO53RSKf2GKqxQkAm/bbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onJTIv10;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C737606A684
	for <linux-can@vger.kernel.org>; Fri,  1 Jan 2027 09:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onJTIv10
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E89151F000E0
	for <linux-can@vger.kernel.org>; Fri,  1 Jan 2027 09:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798796717;
	bh=iABW/kAqxiRHoZ1KmaQlpLRkfMtT7zue6FSUuU3+kbE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=onJTIv10yHjnemUxzQ0lpSocX9+ZFPY1SS6CXN4mqmzqK2LlhUvh8nFlb7trFs9Vf
	 F95p8Wu+SSpZ37kVbVF/DZgIY763cDazuSy9xsISUG6TBKSTT1D5vmeQaYcyCVZHYv
	 QBrmHeREBpOoTki8pT+/iDSMZk2YrSTIB5B9Y4P0ktIFybu5jnglKC4h33SF2Vb0T/
	 ZBNPfPXgx22KTV+L7die8As5ObwFiCXYkDe1nrAej+B0YWMkhQJq/sNYq+K8/ePCKt
	 uNx2YYx5XptfMWP0HQlPe08P3cFMhM2G343/LOqi/x4Y1m5zAfTYFXeOT75IRAH6eV
	 P0LXif0AeNJGQ==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so10301936a12.2
        for <linux-can@vger.kernel.org>; Fri, 01 Jan 2027 01:45:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFWTFjGxeI0GZr2xADiaLqXa0HFywmSTc/ANIGEmGmd5T1DW4e1B6yAomi4acyM9De8k0CFmC8aGJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOntatjBJsuTWvjeIks6z4mTj52Qi37CakoaZbE+1CUUzgxSPa
	qh6XYmTkCubgp+Wd1IMctkhSjU4edNNp9WdY94L5Ko5hik1E4zzsaJ8CuWaX/PzVy5jsSeQoSxQ
	Whl4rC/q9pobgMKfWyfl6bq+J7TnzGd8=
X-Received: by 2002:a05:6402:280d:b0:6bd:37e2:d0f9 with SMTP id
 4fb4d7f45d1cf-6d2fcc615f8mr15671619a12.1.1798796715437; Fri, 01 Jan 2027
 01:45:15 -0800 (PST)
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1798439360.git.zhoubinbin@loongson.cn> <e591a40418a7d39e53b028b74caf42c3e299b490.1798439360.git.zhoubinbin@loongson.cn>
In-Reply-To: <e591a40418a7d39e53b028b74caf42c3e299b490.1798439360.git.zhoubinbin@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 1 Jan 2027 17:45:04 +0800
X-Gmail-Original-Message-ID: <CAAhV-H6N+ehjPEQx=SJA43xuaToAiRyrL66_xhp1uUAiASyiNQ@mail.gmail.com>
X-Gm-Features: Aa3M54ohITvRiD-4oh8qyeZVnwDcqy3FN4hrJQW5XBoBqAMkDbHCFao-3eYod_8
Message-ID: <CAAhV-H6N+ehjPEQx=SJA43xuaToAiRyrL66_xhp1uUAiASyiNQ@mail.gmail.com>
Subject: Re: [PATCH v10 2/3] can: loongson_canfd: Add hardware timestamping support
To: Binbin Zhou <zhoubinbin@loongson.cn>
Cc: Binbin Zhou <zhoubb.aaron@gmail.com>, Huacai Chen <chenhuacai@loongson.cn>, 
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	Bingxiong Li <libingxiong@loongson.cn>, Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	linux-can@vger.kernel.org, jeffbai@aosc.io
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Binbin,

On Mon, Dec 28, 2026 at 3:32=E2=80=AFPM Binbin Zhou <zhoubinbin@loongson.cn=
> wrote:
>
> Add hardware RX and TX timestamping support using the controller's
> 16-bit free-running counter.
>
> The driver configures the timestamp prescaler for a 2 us tick period
> (~131 ms wrap window) and extends the 16-bit counter to 64-bit
> CLOCK_REALTIME nanoseconds via the kernel's cyclecounter/timecounter
> infrastructure. A periodic anchoring mechanism slews minor clock drift
> and re-locks the epoch if large jumps occur.
>
> For RX frames, the 16-bit timestamp latched in the frame metadata is
> folded into the most recent past window. Since the hardware does not
> latch per-frame TX timestamps, TX timestamps are sampled directly from
> the counter upon TX completion interrupt.
>
> Signed-off-by: Binbin Zhou <zhoubinbin@loongson.cn>
> ---
>  drivers/net/can/loongson_canfd.c | 254 ++++++++++++++++++++++++++++++-
>  1 file changed, 253 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/can/loongson_canfd.c b/drivers/net/can/loongson_=
canfd.c
> index 7a19a66744ac..5b6371800e08 100644
> --- a/drivers/net/can/loongson_canfd.c
> +++ b/drivers/net/can/loongson_canfd.c
> @@ -11,6 +11,7 @@
>  #include <linux/can/dev.h>
>  #include <linux/can/error.h>
>  #include <linux/cleanup.h>
> +#include <linux/clocksource.h>
>  #include <linux/delay.h>
>  #include <linux/device.h>
>  #include <linux/interrupt.h>
> @@ -20,6 +21,8 @@
>  #include <linux/property.h>
>  #include <linux/regmap.h>
>  #include <linux/skbuff.h>
> +#include <linux/timecounter.h>
> +#include <linux/timekeeping.h>
>  #include <linux/unaligned.h>
>
>  #define LOONGSON_CANFD_DEVICE_ID       0x0     /* CANFD controller ID Re=
gister */
> @@ -350,6 +353,38 @@
>  /* Upper bound on the number of ISR drain iterations */
>  #define LOONGSON_CANFD_IRQ_LOOP_MAX            10000
>
> +/*
> + * 16-bit counter couples resolution and window length:
> + *     window =3D 2^16 * tick
> + *
> + * A 2 us tick yields ~131 ms, well above the worst case a frame can
> + * stay in the 32 KB RX ring before NAPI dequeues it.
> + */
> +#define LOONGSON_CANFD_HWTS_TICK_NS            2000
> +#define LOONGSON_CANFD_HWTS_COUNTER_BITS       16
> +#define LOONGSON_CANFD_HWTS_SLEW_SHIFT         3
> +#define LOONGSON_CANFD_HWTS_SLEW_BAND_NS       2000
> +
> +/**
> + * struct loongson_canfd_hwts - Hardware timestamp state
> + * @cc: Cycle counter abstracting the 16-bit timestamp counter
> + * @tc: Nanosecond time counter built on @cc, anchored to CLOCK_REALTIME
> + * @lock: Serializes access to @tc (NAPI, TX interrupt, chip start)
> + * @window_ns: Length of the unambiguous window, 2^16 tick periods
> + * @tick_ns: Achieved tick period in nanoseconds
> + * @psc: Prescaler value currently programmed into REG_TS_PSC
> + * @ready: Timestamping is configured and usable
> + */
> +struct loongson_canfd_hwts {
> +       struct cyclecounter     cc;
> +       struct timecounter      tc;
> +       spinlock_t              lock;   /* protect the tc context */
> +       u64                     window_ns;
> +       u32                     tick_ns;
> +       u32                     psc;
> +       bool                    ready;
> +};
> +
>  /**
>   * struct loongson_canfd_rx_desc - Parsed on-wire frame descriptor
>   * @hdr0: First header word: ID / RTR / XDT / ESI
> @@ -376,6 +411,7 @@ struct loongson_canfd_rx_desc {
>   * @mem_res: Pointer to the CAN device resource (MMIO region)
>   * @tx_len: Payload byte length of each pending TX buffer
>   * @tx_lock: Lock for synchronizing TX interrupt handling
> + * @hwts: Hardware timestamp state
>   */
>  struct loongson_canfd_priv {
>         struct can_priv         can;
> @@ -384,6 +420,7 @@ struct loongson_canfd_priv {
>         struct resource         *mem_res;
>         u8                      tx_len[LOONGSON_CANFD_TXBUF_NUM];
>         spinlock_t              tx_lock;        /* protect the sending qu=
eue */
> +       struct loongson_canfd_hwts      hwts;
>  };
>
>  /**
> @@ -522,6 +559,192 @@ static bool loongson_canfd_rx_is_empty_fifo(struct =
loongson_canfd_priv *priv)
>         return !!(rx_stat & REG_RX_STAT_RXE);
>  }
>
> +/**
> + * loongson_canfd_hwts_read_cycles() - Read the free-running timestamp c=
ounter
> + * @cc: Cycle counter whose read callback is being invoked
> + *
> + * Reads LOONGSON_CANFD_TS and extracts the 16-bit counter field (bits 1=
5:0).
> + * The register is marked volatile in loongson_canfd_volatile_reg(), so
> + * regmap_read() bypasses the cache and returns a live value.
> + *
> + * Return: Current value of the 16-bit timestamp counter.
> + */
> +static u64 loongson_canfd_hwts_read_cycles(struct cyclecounter *cc)
> +{
> +       struct loongson_canfd_hwts *hwts =3D
> +               container_of(cc, struct loongson_canfd_hwts, cc);
> +       struct loongson_canfd_priv *priv =3D
> +               container_of(hwts, struct loongson_canfd_priv, hwts);
> +       u32 val;
> +
> +       /* REG_TS is volatile, so this returns a live counter value */
> +       regmap_read(priv->regmap, LOONGSON_CANFD_TS, &val);
> +
> +       return FIELD_GET(REG_TS_TIMESTAMP, val);
> +}
> +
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
> +       struct loongson_canfd_hwts *hwts =3D &priv->hwts;
> +       u64 real_ns;
> +       s64 dev;
> +
> +       timecounter_read(&hwts->tc);
> +
> +       if (!hwts->window_ns)
> +               return;
> +
> +       real_ns =3D ktime_get_real_ns();
> +       dev =3D (s64)real_ns - (s64)hwts->tc.nsec;
> +
> +       /* Whole windows lost: re-lock only forward so stamps stay monoto=
nic */
> +       if (dev >=3D (s64)hwts->window_ns / 2 ||
> +           dev <=3D -(s64)hwts->window_ns / 2) {
The if condition can be put in one line.

> +               if (real_ns > hwts->tc.nsec)
> +                       timecounter_init(&hwts->tc, &hwts->cc, real_ns);
> +               return;
> +       }
> +
> +       if (dev > -LOONGSON_CANFD_HWTS_SLEW_BAND_NS &&
> +           dev < LOONGSON_CANFD_HWTS_SLEW_BAND_NS)
The same.

> +               return;
> +
> +       /* Only slew forward or slow down gently without stepping backwar=
d */
> +       if (dev > 0)
> +               timecounter_adjtime(&hwts->tc, dev >> LOONGSON_CANFD_HWTS=
_SLEW_SHIFT);
> +}
> +
> +/**
> + * loongson_canfd_hwts_ts() - Convert a raw 16-bit stamp to a ktime_t
> + * @priv: Driver private data
> + * @raw: Raw 16-bit timestamp taken from the frame
> + *
> + * Frames are always stamped before the driver reads them, so the
> + * result is folded into the most recent past window, making the
> + * reconstruction exact for any frame age below one full window.
> + *
> + * Return: ktime_t of @raw, in CLOCK_REALTIME nanoseconds.
> + */
> +static ktime_t loongson_canfd_hwts_ts(struct loongson_canfd_priv *priv, =
u32 raw)
> +{
> +       struct loongson_canfd_hwts *hwts =3D &priv->hwts;
> +       s64 age, ts;
> +
> +       guard(spinlock_irqsave)(&hwts->lock);
> +
> +       loongson_canfd_hwts_anchor(priv);
> +
> +       ts =3D (s64)timecounter_cyc2time(&hwts->tc, raw);
> +
> +       age =3D (s64)hwts->tc.nsec - ts;
> +       if (age < 0)
> +               age +=3D (s64)hwts->window_ns;
> +
> +       return ns_to_ktime((s64)hwts->tc.nsec - age);
> +}
> +
> +/**
> + * loongson_canfd_hwts_now() - Timestamp of the current moment
> + * @priv: Driver private data
> + *
> + * Samples the counter before converting, so the result is never later
> + * than the moment of the call.
> + *
> + * Return: ktime_t of now, in CLOCK_REALTIME nanoseconds.
> + */
> +static ktime_t loongson_canfd_hwts_now(struct loongson_canfd_priv *priv)
> +{
> +       struct loongson_canfd_hwts *hwts =3D &priv->hwts;
> +
> +       /* Sample first: the counter is the earlier of the two instants *=
/
> +       return loongson_canfd_hwts_ts(priv, (u32)hwts->cc.read(&hwts->cc)=
);
> +}
> +
> +/**
> + * loongson_canfd_hwts_setup() - Program the prescaler and start the epo=
ch
> + * @ndev: Network device
> + *
> + * The 16-bit free-running counter is extended to 64-bit nanoseconds
> + * via a cyclecounter/timecounter pair anchored to CLOCK_REALTIME. On
> + * failure @hwts.ready is left false; the controller can still run,
> + * just without timestamping.
> + *
> + * Return: 0 on success, negative error code on failure.
> + */
> +static int loongson_canfd_hwts_setup(struct net_device *ndev)
> +{
> +       struct loongson_canfd_priv *priv =3D netdev_priv(ndev);
> +       struct loongson_canfd_hwts *hwts =3D &priv->hwts;
> +       u32 tick_hz, clk =3D priv->can.clock.freq;
> +       u32 mult, shift, psc, tick_ns;
> +       u64 frac =3D 0, div, window_ns;
> +       struct cyclecounter cc_tmp =3D {
> +               .read =3D loongson_canfd_hwts_read_cycles,
> +               .mask =3D CYCLECOUNTER_MASK(LOONGSON_CANFD_HWTS_COUNTER_B=
ITS),
> +       };
> +       int ret;
> +
> +       /* Disable timestamping until the new setup succeeds */
> +       WRITE_ONCE(hwts->ready, false);
> +
> +       if (!clk) {
> +               netdev_warn(ndev, "Zero clock, HW timestamp unavailable\n=
");
> +               return -EINVAL;
> +       }
> +
> +       /* tick =3D (psc + 1) / clk, aim for LOONGSON_CANFD_HWTS_TICK_NS =
*/
> +       div =3D DIV_ROUND_CLOSEST_ULL((u64)LOONGSON_CANFD_HWTS_TICK_NS * =
clk,
> +                                   NSEC_PER_SEC);
The same.

Others look good to me.

Reviewed-by: Huacai Chen <chenhuacai@loongson.cn>

Huacai

> +       div =3D clamp_t(u64, div, 1, FIELD_MAX(REG_TS_PSC) + 1ULL);
> +
> +       psc =3D div - 1;
> +       tick_ns =3D DIV_ROUND_CLOSEST_ULL(div * NSEC_PER_SEC, clk);
> +       tick_hz =3D clk / (u32)div;
> +       if (!tick_hz) {
> +               netdev_warn(ndev, "Clock too slow for HW timestamp (%u Hz=
)\n", clk);
> +               return -EINVAL;
> +       }
> +
> +       clocks_calc_mult_shift(&mult, &shift, tick_hz, NSEC_PER_SEC, 60);
> +       cc_tmp.mult =3D mult;
> +       cc_tmp.shift =3D shift;
> +       window_ns =3D cyclecounter_cyc2ns(&cc_tmp, cc_tmp.mask + 1, 0, &f=
rac);
> +
> +       /* Update only the prescaler bits, leave the counter alone */
> +       ret =3D regmap_update_bits(priv->regmap, LOONGSON_CANFD_TS, REG_T=
S_PSC,
> +                                FIELD_PREP(REG_TS_PSC, psc));
> +       if (ret) {
> +               netdev_err(ndev, "Failed to program TS prescaler: %d\n", =
ret);
> +               return ret;
> +       }
> +
> +       /* Protect cc/window_ns updates alongside timecounter_init() */
> +       scoped_guard(spinlock_irqsave, &hwts->lock) {
> +               hwts->psc =3D psc;
> +               hwts->tick_ns =3D tick_ns;
> +               hwts->cc =3D cc_tmp;
> +               hwts->window_ns =3D window_ns;
> +               timecounter_init(&hwts->tc, &hwts->cc, ktime_get_real_ns(=
));
> +       }
> +
> +       WRITE_ONCE(hwts->ready, true);
> +
> +       netdev_dbg(ndev, "HW timestamp: psc=3D%u, tick=3D%u ns, window=3D=
%llu ns\n",
> +                  hwts->psc, hwts->tick_ns, hwts->window_ns);
> +
> +       return 0;
> +}
> +
>  /**
>   * loongson_canfd_reset() - Issue soft reset to controller
>   * @ndev: Network device
> @@ -767,6 +990,8 @@ static int loongson_canfd_chip_start(struct net_devic=
e *ndev)
>
>         int_msk =3D REG_INT_MASK_SET & ~int_ena;
>
> +       loongson_canfd_hwts_setup(ndev);
> +
>         priv->can.state =3D CAN_STATE_ERROR_ACTIVE;
>
>         regmap_update_bits(priv->regmap, LOONGSON_CANFD_CONF, REG_CONF_EN=
A,
> @@ -794,6 +1019,9 @@ static void loongson_canfd_chip_stop(struct net_devi=
ce *ndev)
>         regmap_update_bits(priv->regmap, LOONGSON_CANFD_CONF, REG_CONF_EN=
A, 0);
>
>         priv->can.state =3D CAN_STATE_STOPPED;
> +
> +       /* The timestamp counter only runs while the controller is enable=
d */
> +       WRITE_ONCE(priv->hwts.ready, false);
>  }
>
>  /**
> @@ -1234,6 +1462,13 @@ static int loongson_canfd_rx_deliver(struct net_de=
vice *ndev,
>                 stats->rx_bytes +=3D cfd->len;
>         stats->rx_packets++;
>
> +       /* Raw 0 is a legal counter sample on the wrap boundary */
> +       if (READ_ONCE(priv->hwts.ready)) {
> +               u32 raw =3D FIELD_GET(REG_FRAME_META1_TIMESTAMP, d->hdr1)=
;
> +
> +               skb_hwtstamps(skb)->hwtstamp =3D loongson_canfd_hwts_ts(p=
riv, raw);
> +       }
> +
>         netif_receive_skb(skb);
>
>         return 0;
> @@ -1696,6 +1931,7 @@ static void loongson_canfd_tx_interrupt(struct net_=
device *ndev)
>         bool processed =3D false, tx_ok =3D false;
>         u32 tx_frame_cnt, tx_stat, dummy_len;
>         enum loongson_canfd_txbuf_sts sts;
> +       struct sk_buff *skb;
>
>         guard(spinlock_irqsave)(&priv->tx_lock);
>
> @@ -1727,6 +1963,19 @@ static void loongson_canfd_tx_interrupt(struct net=
_device *ndev)
>                 processed =3D true;
>                 switch (sts) {
>                 case TX_BS_VALID:
> +                       skb =3D priv->can.echo_skb[buf_id];
> +
> +                       /*
> +                        * The controller does not latch a per-frame TX s=
tamp,
> +                        * so the instant the handler reads the counter i=
s the
> +                        * best estimate of the end of the frame.
> +                        */
> +                       if (skb &&
> +                           (skb_shinfo(skb)->tx_flags & SKBTX_IN_PROGRES=
S) &&
> +                           READ_ONCE(priv->hwts.ready))
> +                               skb_hwtstamps(skb)->hwtstamp =3D
> +                                               loongson_canfd_hwts_now(p=
riv);
> +
>                         dummy_len =3D can_get_echo_skb(ndev, buf_id, NULL=
);
>                         (void)dummy_len;
>                         stats->tx_bytes +=3D priv->tx_len[buf_id];
> @@ -1983,10 +2232,12 @@ static const struct net_device_ops loongson_canfd=
_netdev_ops =3D {
>         .ndo_open           =3D loongson_canfd_open,
>         .ndo_stop           =3D loongson_canfd_close,
>         .ndo_start_xmit     =3D loongson_canfd_start_xmit,
> +       .ndo_hwtstamp_get   =3D can_hwtstamp_get,
> +       .ndo_hwtstamp_set   =3D can_hwtstamp_set,
>  };
>
>  static const struct ethtool_ops loongson_canfd_ethtool_ops =3D {
> -       .get_ts_info =3D ethtool_op_get_ts_info,
> +       .get_ts_info =3D can_ethtool_op_get_ts_info_hwts,
>  };
>
>  static const struct regmap_range loongson_canfd_reg_table_wr_range[] =3D=
 {
> @@ -2129,6 +2380,7 @@ static int loongson_canfd_probe(struct platform_dev=
ice *pdev)
>
>         priv =3D netdev_priv(ndev);
>         spin_lock_init(&priv->tx_lock);
> +       spin_lock_init(&priv->hwts.lock);
>         priv->regmap =3D regmap;
>         priv->mem_res =3D mem_res;
>
> --
> 2.52.0
>
