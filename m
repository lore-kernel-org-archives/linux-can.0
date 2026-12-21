Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861932;
	b=XKPrs5Iy4k6+JTo1GIWDELby6p6fxMXqdzOrlc3f2RANCG8cLbLakVg1YAKYUSv6mJjz
	 x1lHqb7bo+DWx/KOk6O5px4On8xvhZXJqa1uovNO0r0J44AjEP+6O/yqE09eINx/Nr7+s
	 pi8ftxDrK8OI8laPsFTacTQHOLv4NRCj/Fk7L29UCnDerDBi9vMdFrXLPGOc/WQU2E9Xg
	 Yte/LwIzzKdHXqoDjnmngySVsdsU5AWFWSWSVJbanKfpY6Hq6ghJKGJS+z1xfLywlIzjt
	 SX7knE+ed8mP3x81BvukJHToex8q5UXakqbyM/Ls41T+wPBZj9yJ6vvLlijotWKHqbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5gsbZqUfvtT9+1o68ecgKRTTnZdyLVCZohE0FRTUUB8=;
	b=yW3vFuQxq5ApI2vUXP717Bss5RgfS/MY8iR9YdVJgYMJksekWVgHJ7YllCRWGMz+uCJB
	 zwPo68kiXLXxpg8Ef65/WTTtidIjOmmqEl1+BBFLODXR5KE8ydqFr4CXjXc3Q/BuGwYGG
	 dHRswLbCbdybwIsaB8fPyfnUVaHWK9m3McNgdLcYRvo5GkkyfSyJKa9Hq8BhaPfrsd1EU
	 t+IIvj+X3rN99vY73uITjspuH5kmOXwa6hiN6xyv4YFwednxoiLThsl7Kw0RzHej4TdPR
	 YuCwWx6FQViHkndbErCO4xLLRwqqFNVDzyUhL0LzZ3wGtJw3SZ0iaM4PZ9b6nGd14fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfhMDwUU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB1D606A31A;
	Mon, 21 Dec 2026 14:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfhMDwUU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26FCD1F000DA;
	Mon, 21 Dec 2026 14:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861932;
	bh=5gsbZqUfvtT9+1o68ecgKRTTnZdyLVCZohE0FRTUUB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CfhMDwUU5KjH1eQ/FHCxskfhZ5g+gVLcJpRaYjU0yEP7MKrd79oYm1Oo7i8S2wskJ
	 iD+UAYcV1R8hclaXoka2JEx25OOUYee27oFFugp+lcLkuZEX0yTJkqCXV/5Tikk23L
	 JiJPcj18JzV4DGUNbKeOF/ZS7DDJV2dlOjk1zNKgC+A3sTyvDVErqyk2QVYJ4+O35S
	 B1waVOuiDPsVpbSHH1B8AyuDKCW6CUGVtSGm0zg7numfq67e7IMwLALF5rH5v1ecZv
	 UYdgHbNM7jQ/W/h53uzaTcxvfdh6MrQEP9KjaXGPTEl22Bfs8hoKLf/6Xr59Myqq3h
	 xIuZgQ717pfJA==
Message-ID: <sashiko-outbox-281769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 6/6] can: flexcan: add NXP S32N79 SoC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261221-flexcan-s32-v8-6-8c9c843df9ea@pengutronix.de>
References: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de>
 <20261221-flexcan-s32-v8-6-8c9c843df9ea@pengutronix.de>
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
Date: Mon, 21 Dec 2026 14:05:31 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] can: flexcan: ESR1 double read in flexcan_irq_esr() breaks bus
  error reporting
- [High] can: flexcan: unsynchronized skb_irq_queue access across
  multi-IRQ handlers
- [Medium] can: flexcan: flexcan_irq_mb() skips error-state recovery
  polling
- [Medium] can: flexcan: concurrent regs->timer read unlocks active RX
  mailbox
- [Low] can: flexcan: non-atomic dev->stats increments across concurrent
  IRQ handlers
--

commit 43becc8064efa35909df0a0c3a7b4ffd9163d853
Author: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

can: flexcan: add NXP S32N79 SoC support

This commit adds devtype data and the compatible string for the NXP
S32N79 SoC, enabling FLEXCAN_QUIRK_IRQ_BERR for its two-interrupt
FlexCAN integration.

> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/fle=
xcan/flexcan-core.c
> index 83db30b8c7599..282480290fda7 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c
> @@ -406,6 +406,15 @@ static const struct flexcan_devtype_data nxp_s32g2_d=
evtype_data =3D {
>  		FLEXCAN_QUIRK_SECONDARY_MB_IRQ,
>  };
> =20
> +static const struct flexcan_devtype_data nxp_s32n_devtype_data =3D {
> +	.quirks =3D FLEXCAN_QUIRK_DISABLE_RXFG | FLEXCAN_QUIRK_ENABLE_EACEN_RRS=
 |
> +		FLEXCAN_QUIRK_DISABLE_MECR | FLEXCAN_QUIRK_USE_RX_MAILBOX |
> +		FLEXCAN_QUIRK_BROKEN_PERR_STATE | FLEXCAN_QUIRK_SUPPORT_FD |
> +		FLEXCAN_QUIRK_SUPPORT_ECC | FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX |
> +		FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX_RTR |
> +		FLEXCAN_QUIRK_IRQ_BERR,
> +};

[Severity: High]
Does enabling FLEXCAN_QUIRK_IRQ_BERR break bus error reporting via the
double read of regs->esr in flexcan_irq_esr()?

flexcan_irq_esr() calls flexcan_do_state() followed by flexcan_do_berr(),
and both helpers read regs->esr separately.  In FlexCAN hardware, the
FLEXCAN_ESR_ERR_BUS status bits are cleared on read while
FLEXCAN_ESR_ERR_INT is write-1-to-clear.

The first read in flexcan_do_state() clears FLEXCAN_ESR_ERR_BUS without
processing it, so flexcan_do_berr() always sees zero in those bits,
acknowledges FLEXCAN_ESR_ERR_INT, and skips flexcan_irq_bus_err().  As a
result, CAN_CTRLMODE_BERR_REPORTING drops all bus error frames and error
accounting (the same regression affects flexcan_irq() on single-IRQ
platforms).

Reading regs->esr once and passing the value to both helpers would avoid
losing the clear-on-read bits.

[Severity: Medium]
Can priv->can.state get stuck in CAN_STATE_ERROR_PASSIVE or
CAN_STATE_ERROR_WARNING once the bus recovers?

With FLEXCAN_QUIRK_IRQ_BERR set, flexcan_open() binds dev->irq to
flexcan_irq_mb(), which only calls flexcan_do_mb() and never polls
flexcan_do_state().  FlexCAN has no interrupt for downward error-state
transitions, and flexcan_do_state() disables FLEXCAN_CTRL_ERR_MSK upon
entering CAN_STATE_ERROR_PASSIVE when CAN_CTRLMODE_BERR_REPORTING is off.

When normal RX/TX traffic later brings the error counters back down,
flexcan_irq_esr() never fires and flexcan_irq_mb() does not check state,
leaving priv->can.state stuck and missing downward state-recovery frames
(and leaving FLEXCAN_CTRL_ERR_MSK enabled if stuck in warning).

[Severity: High]
Can flexcan_irq_mb() and flexcan_irq_esr() corrupt
priv->offload.skb_irq_queue when both IRQs run concurrently on SMP?

FLEXCAN_QUIRK_IRQ_BERR registers dev->irq (flexcan_irq_mb()) and
priv->irq_err (flexcan_irq_esr()) as separate IRQ lines.  Both handlers
enqueue onto the unlocked priv->offload.skb_irq_queue via
__skb_queue_add_sort() and splice it in can_rx_offload_irq_finish():

CPU0                              CPU1
flexcan_irq_mb()                  flexcan_irq_esr()
  flexcan_do_mb()                   flexcan_do_berr()
    ...                               ...
    __skb_queue_add_sort()            can_rx_offload_irq_finish()
      insert =3D pos                      skb_queue_splice_tail_init()
                                        napi_schedule()
                                  <softirq>
                                    can_rx_offload_napi_poll()
                                      netif_receive_skb(pos)
      __skb_queue_after(..., insert, new)
        <-- use-after-free / list corruption

can_rx_offload_irq_finish() only takes offload->skb_queue.lock, which
does not serialize writers walking skb_irq_queue.  Concurrent inserts can
corrupt the list or write into an skb already spliced out and freed by
NAPI.

[Severity: Medium]
Can an unsynchronized read of regs->timer in flexcan_irq_esr() unlock an
RX mailbox while flexcan_mailbox_read() is still reading it?

In FlexCAN hardware, reading mb->can_ctrl locks the RX mailbox against
overwrites, and reading regs->timer globally unlocks it.  Because
flexcan_irq_mb() and flexcan_irq_esr() run concurrently on separate IRQ
lines without a shared lock, flexcan_irq_state() or flexcan_irq_bus_err()
can read regs->timer mid-read:

CPU0                              CPU1
flexcan_irq_mb()                  flexcan_irq_esr()
  flexcan_mailbox_read()
    priv->read(&mb->can_ctrl)       flexcan_irq_state()
    ... (alloc skb)                   priv->read(&regs->timer)
                                        <-- unlocks RX mailbox
    priv->read(&mb->can_id)
    priv->read(&mb->data[i])  <-- torn CAN frame

Once unlocked, an incoming frame can overwrite mb->can_id or mb->data[]
and silently deliver a corrupted CAN frame.

[Severity: Low]
Can concurrent flexcan_irq_mb() and flexcan_irq_esr() handlers race on
dev->stats.rx_errors and dev->stats.rx_fifo_errors?

Both IRQ handlers perform plain non-atomic increments on these fields
(for example in flexcan_mailbox_read() / can_rx_offload_offload_one()
versus flexcan_irq_bus_err() / flexcan_irq_state()), which can lose
counter updates on SMP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-flexcan-s3=
2-v8-0-8c9c843df9ea@pengutronix.de?part=3D6
