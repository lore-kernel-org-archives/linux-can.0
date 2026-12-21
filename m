Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890387;
	b=ZB5KVXTj7lS7UogEuGUMrD1jz03TE5BS7Jcfw32Z2CiwTYh4AyI3r9ssWEVvel35M+5v
	 zrtpUEVUlJTT2ycENkcSz8h2oV8mIx1uAw7d9Xypnlnu7rYYNSSzhVLMrCfrTcTu50kKq
	 /ggHKmVcttSbmHHIDTAT7pAlLwwyA+tTZtf5Zz9Ncul/NThUssogodNn2bw0GC43tdMPC
	 G5ivspRZxVYRAzCYvzg9ezOPCYZ1cpySNkDuTPsySp4xEd2Zygs5mQd+td5acb3Rwtm2T
	 Hi46ULcctE/4tUUJ8p7jbqiNRP32jaKTY8+6d3UhhA+MQZ4OU8SdUtcZiCDir5uAWIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890387;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bZAiHznbth+ui8QD/pbq5HxkI6Kqi5YaZHv1XbiLwmw=;
	b=zk/+yqun2PzAvS8c36YYjTldC0ZT+YF4S6Z1TxjAucirJRvWffa8h3LhdQa4jkjn/hvi
	 L93n34ps8hSlh8TQzPYXZBIEMKqtzqUY9iIo8liGwIpuL0VafaQiJlA/KRc1BTaxX7fJX
	 YMQMw1XNQl3K9GCnxgO0CyhAphiRwgyrvOghkAZOtM3zjnxpTY4K1Zfz1RkKoJXZbwgKj
	 eQY/d90a1yTEdqzTUzOiKNqnU+C9/j1m5iHtmjj2QuDBVrNr7ocDwvHFHOsj7OkCv1vzK
	 AXfGKula2t4ls1qF1hdqyg9LR/PplKGuVJjgLqtD5fVMTezvi19bLWc9w4QPdL71R7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKJRPEvO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A38606A31A;
	Mon, 21 Dec 2026 21:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKJRPEvO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0916B1F000DA;
	Mon, 21 Dec 2026 21:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890387;
	bh=bZAiHznbth+ui8QD/pbq5HxkI6Kqi5YaZHv1XbiLwmw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BKJRPEvOuehnRl7tBPTlvFLXoBSpt60MfY/7hGoD/laHfnXO3mjFunO0SNGfYkbZi
	 txTEz9HiQtSeYPQ36EMVFoi28Wo8UKRUSi3wFUapJLGFf+EvZIjJVxOe9gURwfbtwL
	 h/a6oe82ZL1FfQY4hhrCu8v7s3/e/XRBeXoisKgfYXUDreesaTKvw8dciHW/SJCgV7
	 YFHbiME3F2F7AxmmZjc97fNKVvdd+eSAnlbdiozZc/nHf4WP00w/b2RdbxZ6E5+icG
	 EY9yOVPH144vT/Z+E6+jaNPfeDJs9NVn6oN6VGcc6nW81c2ksMfxuYqHrexIJQeMzp
	 r+oxjkft6OAIg==
Subject: Re: [PATCH can-next v2 1/2] can: dev: export can_flush_echo_skb()
From: netdev-bot+sashiko@kernel.org
To: angelo.compagnucci@gmail.com
Cc: mkl@pengutronix.de, mailhol@kernel.org, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 kuba@kernel.org
Date: Mon, 21 Dec 2026 21:59:46 +0000
Message-ID: <179789038654.3130.16760932688168439055@kernel.org>
In-Reply-To: <20261220084426.3333841-2-angelo.compagnucci@gmail.com>
References: <20261220084426.3333841-2-angelo.compagnucci@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch exports can_flush_echo_skb() in
  drivers/net/can/dev/skb.c (lines 27-42) for drivers to use, but the…

--

can: dev: export can_flush_echo_skb()

This commit exports can_flush_echo_skb() so CAN drivers can call it. The
first driver user will be sun4i_can, which uses it on suspend to drop the
frame still waiting in its TX buffer.

> diff --git a/drivers/net/can/dev/skb.c b/drivers/net/can/dev/skb.c
> index 738d5968dfa68..382ca332b51b1 100644
> --- a/drivers/net/can/dev/skb.c
> +++ b/drivers/net/can/dev/skb.c
> @@ -39,6 +39,7 @@ void can_flush_echo_skb(struct net_device *dev)
>  		}
>  	}
>  }
> +EXPORT_SYMBOL_GPL(can_flush_echo_skb);

[Severity: Low]
This isn't a bug, but now that can_flush_echo_skb() is a public API,
should it have a comment of its own that states its contract?

The only comment above it is the "Local echo of CAN messages" block. That
block covers IFF_ECHO fallback for the whole echo skb section. It doesn't
say that the function frees every pending priv->echo_skb[] entry and counts
each one in tx_dropped and tx_aborted_errors.

The function also takes no lock while it walks priv->echo_skb[] and updates
dev->stats. The neighbouring exported helper can_put_echo_skb() documents
the locking rule:

    /* Put the skb on the stack to be looped backed locally lateron
     *
     * The function is typically called in the start_xmit function
     * of the device driver. The driver must protect access to
     * priv->echo_skb, if necessary.
     */

The only place the flush's locking assumption is written down is in the
core caller, can_restart() in drivers/net/can/dev/dev.c:

    /* No synchronization needed because the device is bus-off and
     * no messages can come in or go out.
     */
    can_flush_echo_skb(dev);

That reasoning holds only for the bus-off restart path. A driver that calls
this export before it stops its xmit path and its TX-done interrupt would
race with both of them on priv->echo_skb[].

The planned sun4ican_suspend() user does stop both first, with
disable_irq(), cancel_delayed_work_sync(), netif_tx_disable() and
sun4i_can_stop(), so nothing in the tree is affected today.

Would a short kernel-doc comment help here? It could say that the function
drops all pending echo skbs, updates the TX drop and abort stats, and that
the caller must make sure TX and TX completion can't touch priv->echo_skb[]
concurrently.

>  
>  /* Put the skb on the stack to be looped backed locally lateron
>   *

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220084426.3333841-1-angelo.compagnucci%40gmail.com
