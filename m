Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531414;
	b=A6NMdrkNGl2lvqJbsmRqhjFV3K0m7FvVG1U1i4dYoTTTo4RuI81n4AZaaTClIQnrZpJl
	 dakNodRn3w5GIECPOeIfJBKuEMjdjMNzaEAcGZzPwy1XjledqSGYOaM/QVj/dJ3z7Sdi2
	 sUbn75HBAJL5y10Nazdau27yJpCs+yA8aOzrWFz5V98FnGRmK5qvEkpP92uixeoXUo99T
	 7kGRf8uiVjE2YLpSTVfUmwRnFdV8/ZWu1YgbjmdWF+QAFMo6Axb2b/AOc7KkUf9XiLZ2x
	 jDkMhONdEEF4hL/PJYlRB1d+4QZJ2GgcAWQPytYqeaf5wRUcuQ7UAyOp7SzUTlM75dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531414;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6izu3vDtvqc6rsqXcuse4MJ7rAqTEWh1EbIIyEvdoXc=;
	b=mMyb0KI59ZbzshQPTkbgpexuCh+pNKlKVDaeJtLLZrAcPHxS7ju8JpPuaqcDRaqYoSqh
	 EghGd0cX1qoV9Gui7e9dZ8dJGMyIF/r9qT3/wxuNA8vVAn1kvwXw2pN6lmIiNjxIgxnP/
	 zD61C5eT4IfG8PRFYY+jGb3EStOFU33pya0/DeI62mHaVKB10+LaKaSOG9qe8D0T6nZ8F
	 u8heEKI12cSIcA+ch+lNOLlEr9/W1nXFtOvgMC6eNBgvPweuX7jB6raVoxLmfX1DxOrzY
	 +JbTkT71v7B/PlbCT7DkV4p9E243LGErxPoi7qXGE0y/z04Pp13FoB1aBgaUsnqvX4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvZ6MWfi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7383606A32C;
	Thu, 17 Dec 2026 18:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvZ6MWfi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983EB1F000DB;
	Thu, 17 Dec 2026 18:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531413;
	bh=6izu3vDtvqc6rsqXcuse4MJ7rAqTEWh1EbIIyEvdoXc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TvZ6MWfiQqTiGPG7r8F+gzrc+9OwI2tgR488p9kkW6b/a3RGg4oM77KEgNsqG/p/I
	 W3TS67f7bvHz62Ylb0pL9uU3QG9eJM2EhJ4KmFn8HfybvxSwCAo9n5kAht5eGboxvR
	 cZ7YOPrDfCg1StgfRDwbxLbPDAqc1xAMiqQyHQ0qvLAH4Qyyr66zyRPBcLTlDssiJa
	 rytbZ4JCasNxXWYPlhlLUNq4MaRO34Qh+FIZSfl1ee9D7v1V3A7PBgLTYBxS5C/waH
	 DclVwgULr+AuYrnA2178sJFZgPgC45jrvPvNAefRd80olaothq1GRT4fnVLit0oVeB
	 GgCQfDXnQTx6Q==
Subject: Re: [PATCH RESEND net v10 08/10] can: rockchip_canfd: retry the
 outstanding TX buffer
From: netdev-bot+sashiko@kernel.org
To: 1579567540@qq.com
Cc: mkl@pengutronix.de, kernel@pengutronix.de, mailhol@kernel.org,
 heiko@sntech.de, socketcan@hartkopp.net, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 wg@grandegger.com, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Date: Thu, 17 Dec 2026 18:16:52 +0000
Message-ID: <179753141219.3144.5327008314506793874@kernel.org>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-8-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-8-5343c16241a2@qq.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The retry guard does not cover the retried frame's own self-
  received copy (RXSTX).
- [Low] In rkcanfd_get_effective_tx_free()
  (drivers/net/can/rockchip/rockchip_canfd-tx.c), the new comment "The…

--

can: rockchip_canfd: retry the outstanding TX buffer

This changes rkcanfd_xmit_retry() so the erratum 6 retransmission uses
the tx_tail slot instead of tx_head. While a retry is pending, a new
guard stops the queue and makes new submissions return NETDEV_TX_BUSY.
A delayed worker polls the TX request bits and releases the guard once
they clear. Retries are disabled on bus-off, restart and close.

> diff --git a/drivers/net/can/rockchip/rockchip_canfd-tx.c b/drivers/net/can/rockchip/rockchip_canfd-tx.c
> index 7e3f478422e0e..745029c23645e 100644
> --- a/drivers/net/can/rockchip/rockchip_canfd-tx.c
> +++ b/drivers/net/can/rockchip/rockchip_canfd-tx.c
> @@ -39,6 +39,10 @@ unsigned int rkcanfd_get_effective_tx_free(const struct rkcanfd_priv *priv)
>  {
>  	lockdep_assert_held(&priv->tx_lock);
>
> +	/* The original echo can precede completion of a retry. */
> +	if (!priv->tx_retry_enabled || priv->tx_retry_pending)
> +		return 0;
> +

[Severity: Low]

This isn't a bug, but the comment only explains the tx_retry_pending half
of this condition.

The !tx_retry_enabled half makes tx_retry_enabled a second TX gate next to
tx_enabled. Whenever retries are disabled, it blocks every submission and
every queue wake from rkcanfd_start_xmit(), rkcanfd_rxstx_filter() and
rkcanfd_tx_retry_work().

That covers two cases. One is the rkcanfd_stop() window before
rkcanfd_tx_disable(). The other is a restart racing close. There,
rkcanfd_tx_retry_start() sets tx_retry_enabled from netif_running(),
which is false, while rkcanfd_chip_start_finish() sets tx_enabled to
true.

Could the comment say this?

The new tx_retry_enabled and tx_retry_pending fields in struct
rkcanfd_priv also have no comment. The tx_lock comment ("Serialize TX
submission/completion with bus-off and restart.") was not updated to say
that tx_lock now protects them.

>  	if (priv->devtype_data.quirks & RKCANFD_QUIRK_RK3568_ERRATUM_6 &&
>  	    rkcanfd_tx_tail_is_eff(priv))
>  		return 0;
> @@ -46,6 +50,68 @@ unsigned int rkcanfd_get_effective_tx_free(const struct rkcanfd_priv *priv)
>  	return rkcanfd_get_tx_free(priv);
>  }
>
> +static void rkcanfd_tx_retry_work(struct work_struct *work)
> +{
> +	struct rkcanfd_priv *priv = container_of(to_delayed_work(work),
> +						 struct rkcanfd_priv, tx_retry_work);
> +	const u32 tx_req = RKCANFD_REG_CMD_TX0_REQ | RKCANFD_REG_CMD_TX1_REQ;
> +	unsigned long flags;
> +	u32 reg_cmd;
> +
> +	spin_lock_irqsave(&priv->tx_lock, flags);
> +	if (!priv->tx_retry_enabled || !priv->tx_retry_pending)
> +		goto out_unlock;
> +
> +	reg_cmd = rkcanfd_read(priv, RKCANFD_REG_CMD);
> +
> +	if (reg_cmd & tx_req) {
> +		schedule_delayed_work(&priv->tx_retry_work, 1);
> +		goto out_unlock;
> +	}
> +
> +	priv->tx_retry_pending = false;
> +
> +	if (rkcanfd_get_effective_tx_free(priv) >= RKCANFD_TX_START_THRESHOLD)
> +		netif_wake_queue(priv->ndev);

[Severity: Medium]

Is it enough to release the guard based only on the TX request bits? The
retried frame's own self-received copy may not be covered.

With RKCANFD_REG_MODE_RXSTX_MODE set, the retry issued by
rkcanfd_xmit_retry() puts its own self-received copy into the RX FIFO.
Clear TX0_REQ and TX1_REQ bits only mean the retry has gone out on the
bus. They do not mean that copy has been drained.

Take the PREEMPT_RT delay case from the commit message:

1. Extended frame E has already been sent. Its self-received copy E' is
   still in the RX FIFO, behind a matching standard frame from another
   node.

2. rkcanfd_rxstx_filter() treats the standard frame as erratum 6, and
   rkcanfd_xmit_retry() writes TX_REQ(tx_tail). E is sent a second time
   (E2).

3. E' then matches echo_skb[tx_tail], so E is completed and tx_tail
   advances. The driver no longer holds an echo slot for E2.

4. E2's self-received copy E2' lands in the RX FIFO.

5. rkcanfd_tx_retry_work() sees both TX request bits clear, clears
   tx_retry_pending and wakes the queue.

If nothing is pending when E2' is processed, rkcanfd_handle_rx_int_one()
skips the filter:

drivers/net/can/rockchip/rockchip_canfd-rx.c:rkcanfd_handle_rx_int_one() {
    ...
	err = 0;
	if (rkcanfd_get_tx_pending(priv))
		err = rkcanfd_rxstx_filter(priv, cfd, header->ts, &tx_done);
    ...
}

E2' is then delivered to local sockets as ordinary RX.

If a different successor is at tx_tail, E2' fails the header/data
compare. It then returns early from the erratum 6 path because it is an
extended frame:

drivers/net/can/rockchip/rockchip_canfd-rx.c:rkcanfd_rxstx_filter() {
    ...
	if (!(cfd_nominal->can_id & CAN_EFF_FLAG) ||
	    (cfd_rx->can_id & CAN_EFF_FLAG))
		return 0;
    ...
}

so it is again delivered as RX.

The commit message says:

    In RK3588 tests, the peer
    received the current extended frame twice and local sockets received the
    extra copy as ordinary RX.

The limitations paragraph at the end only mentions the duplicate seen by
the peer. Is the local RX duplicate still expected in this case?

Now suppose the guard has already been released and an identical
successor S was queued, as with constant periodic traffic. Wouldn't E2'
match echo_skb[tx_tail] == S? That would complete S's echo, BQL and stats
while S is still pending in hardware:

drivers/net/can/rockchip/rockchip_canfd-rx.c:rkcanfd_rxstx_filter() {
    ...
	if (rkcanfd_can_frame_header_equal(cfd_rx, cfd_nominal,
					   cfd_rx->flags & CANFD_FDF) &&
	    rkcanfd_can_frame_data_equal(cfd_rx, cfd_nominal,
					 cfd_rx->flags & CANFD_FDF)) {
		unsigned int frame_len;

		rkcanfd_handle_tx_done_one(priv, ts, &frame_len);

		WRITE_ONCE(priv->tx_tail, priv->tx_tail + 1);
    ...
}

After that, the erratum 6 check in rkcanfd_get_effective_tx_free() (tail
is EFF) no longer blocks TX. Another frame could then be written to the
shared TX registers while S's TX_REQ is still set.

Erratum 6 mangling of S could also no longer be detected or retried.
S's real self-received copy would later be delivered as RX.

The later patches in the series, which stop the timestamp work from
rearming after bus-off and serialize timecounter timestamp conversion,
do not appear to change the retry, echo or guard logic.

> +
> +out_unlock:
> +	spin_unlock_irqrestore(&priv->tx_lock, flags);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2%40qq.com
