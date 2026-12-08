Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735514;
	b=eBTN/16BTRDsTVNWt2Cd23thlzHGbJmWkd1VmdZDv1njKu/P5vO07eSwkiMmVS0DcCgF
	 WQVM6DYj8eYH2tIzASLXhjzNxlAcpiN92Oh+hJSJDhnC/19ALfrjurc23mtBHw1A3AKI1
	 NaKZ1LYDRkVt6tb9n+Lvm0aGTxMcJ/QUZmVR6UPhBLu3a1X8FMOhsBXIMeq6h7kdhD7YJ
	 ydoPCSit2Ao9hghDtRATfyZyv/s/PZxgnl/jL7eGM2FLusUu47beYOxRr7NAbY1O0QRL0
	 rLa+aOjT8R/Q0dubk+HQ83fh+MhkIBTZnrhd/hsfewu5thQk8mxMrIe/HjIkcdCnlwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735514;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vYsIH3xrP1KhnM11zPmW0/PN/OHxwDcyJeXPpsD1EcM=;
	b=IwVqx/6PeweIjaQ2TrMribja490W8d4r2VT9c8GsXXOToJadFvPvT2XvwBumBl2Bhxj8
	 nSAClUjiW+t3rl5MzGIPhJXyQ8trTIA/WtrJSfqH7r4Y0a7I4AnyQb+gIDU7XV0ZV73Ib
	 jEnXaPKDlf8AQfLZDQ70WjtvwDJBb79hnPvMoijFTDvUieJ/wMeEsAi2xXaKPspCIAcbh
	 xdKZI8+YOJVhoUgbQwi0Snpo2/nonCNJpFPFv4s8ym0uoHP6Tb0dCUnWjz7Bvz4I8vki8
	 Yf9UQBWPehwT4chSdM1HSobb3qLaZtD3mnNnpUVTigCbV7P+gdGxNIrwQrxZcIR6W7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWqLvHTw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9262E606A32F
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWqLvHTw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6AE41F00A13;
	Tue,  8 Dec 2026 13:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735514;
	bh=vYsIH3xrP1KhnM11zPmW0/PN/OHxwDcyJeXPpsD1EcM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PWqLvHTwsmr+ur4ydB8Bf9GylDKp/i8Vn3tRdsDQOIvdQrvSKQ8g821dLqNwy5jHJ
	 6l8yA8FlOcXngEixfA54SqOPcq5IKwQv1aiG1ifYkhRZzogltEWBoLJAc6dmNRoLX8
	 6+MeFEMmfbBVEJ2HcXHYhBuKDbLrBJch9zotrpY6nIZWt17R4BcbXLlzZBoc2XC4EH
	 tIB/q75aoLv4n2tX4NHDOIKijIenYzOkZ+25X7ZgpDzxbZ8SrU9wJCus+lqlCySro2
	 u53oqHj1jQYDfWrrPPfcDdTcCYjFF+r8V7RfOG4Tat0EzjOIi1XbeTG0P2LHxEHAWr
	 0jNgeZrkl+XHw==
Subject: Re: [PATCH net] can: m_can: m_can_start_xmit(): change m_can_clean()
 to SKB free
From: netdev-bot+sashiko@kernel.org
To: bilik@timothy.software
Cc: msp@baylibre.com, mkl@pengutronix.de, mailhol@kernel.org,
 linux-can@vger.kernel.org, tnizan@witekio.com, kuba@kernel.org
Date: Tue, 08 Dec 2026 13:11:53 +0000
Message-ID: <179673551337.3144.15508885809521682374@kernel.org>
In-Reply-To: <20261207000424.88280-1-bilik@timothy.software>
References: <20261207000424.88280-1-bilik@timothy.software>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

--

can: m_can: m_can_start_xmit(): change m_can_clean() to SKB free

This patch removes the m_can_clean() call from the CAN_STATE_BUS_OFF
branch of m_can_start_xmit(). That branch now increments tx_dropped and
frees the skb. The goal is to fix a NULL pointer oops in
m_can_tx_handler() seen from the mcan_wq workqueue, and an skb leak.

> diff --git a/drivers/net/can/m_can/m_can.c b/drivers/net/can/m_can/m_can.c
> index 16f80607e150e..15be1004025a6 100644
> --- a/drivers/net/can/m_can/m_can.c
> +++ b/drivers/net/can/m_can/m_can.c
> @@ -2036,7 +2036,8 @@ static netdev_tx_t m_can_start_xmit(struct sk_buff *skb,
>  	frame_len = can_skb_get_frame_len(skb);
>  
>  	if (cdev->can.state == CAN_STATE_BUS_OFF) {
> -		m_can_clean(cdev->net);
> +		dev->stats.tx_dropped++;
> +		kfree_skb(skb);
>  		return NETDEV_TX_OK;
>  	}

[Severity: High]
Is this fix complete? The same NULL skb oops and skb leak still look
reachable through the two m_can_clean() callers that remain.

The commit message says:

    m_can_clean() is still called when restarting the controller through
    m_can_set_mode(), so pending transmit state is cleaned up during
    recovery.

m_can_clean() does not synchronize with cdev->tx_wq, though. It clears
every pending op's skb without freeing it, and without cancelling or
flushing the work:

drivers/net/can/m_can/m_can.c:m_can_clean() {
    ...
	if (cdev->tx_ops) {
		for (int i = 0; i != cdev->tx_fifo_size; ++i) {
			if (!cdev->tx_ops[i].skb)
				continue;

			net->stats.tx_errors++;
			cdev->tx_ops[i].skb = NULL;
		}
	}
    ...
}

A non-NULL tx_ops[i].skb means the queued work has not run yet. The
worker then passes the pointer on without a NULL check:

drivers/net/can/m_can/m_can.c:m_can_tx_work_queue() {
    ...
	struct sk_buff *skb = op->skb;

	op->skb = NULL;
	m_can_tx_handler(cdev, skb);
    ...
}

m_can_tx_handler() dereferences skb->data first thing. That matches the
quoted oops (m_can_tx_handler+0xc called from m_can_tx_work_queue).

For the restart path, restart-ms or a manual restart goes through:

can_restart()
  priv->do_set_mode(dev, CAN_MODE_START)
    m_can_set_mode()
      m_can_clean(dev);
      m_can_start(dev);
      netif_wake_queue(dev);

Neither this path nor m_can_handle_state_change() drains tx_wq. Also, the
lockless cdev->can.state == CAN_STATE_BUS_OFF check in m_can_start_xmit()
can race with the bus-off transition, so work can still be queued as
bus-off begins.

With slow SPI and up to tx_fifo_size ops queued, could a work item still
be pending when m_can_set_mode() runs? It would then hit the same NULL
dereference.

The close path seems to have the same problem:

drivers/net/can/m_can/m_can.c:m_can_close() {
    ...
	m_can_clean(dev);

	if (cdev->is_peripheral) {
		destroy_workqueue(cdev->tx_wq);
    ...
}

destroy_workqueue() drains the pending works after m_can_clean() has set
their skb pointers to NULL. Would "ip link set canX down" with a TX
backlog oops in the same way, and leak the cleared skbs?

There is also a related issue on restart. A work item may run with a
valid skb after m_can_clean() has done these things:

- freed the echo skbs
- called netdev_reset_queue()
- zeroed tx_fifo_in_flight

In that case m_can_start() has also already re-read tx_fifo_putidx. The
frame is then written and submitted without being counted.

When it completes, m_can_finish_tx() could drive tx_fifo_in_flight
negative. netdev_completed_queue() could also report bytes that BQL
already dropped at reset.

Could that trip this check in dql_completed()?

    BUG_ON(count > num_queued - dql->num_completed);

One option is to flush tx_wq, or cancel the per-op work, in m_can_clean()
before clearing tx_ops, and to free any skb that was never consumed.
Another is to make m_can_tx_work_queue() tolerate a NULL skb.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207000424.88280-1-bilik%40timothy.software
