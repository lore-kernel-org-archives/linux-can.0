Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534275;
	b=h9KLSda+4lKzPfeqXgR4W/shzm/qx15D5aqOTOqjtbgGmlgtcBd6vPyaNBpCzxZgmsEc
	 k8xIHC/DX3VSpab/nr2UHW10RM22iHrnGj6375unKkuYit+CbJOmEosxOv9wh1NZzC1wt
	 RrgBxVa3Wr4MuUxF+9wlJ5LaogkViPvIohOdUJzvVC0EprOPRbiIYkeAv4EBCUwy+EGhL
	 wltyTEKRO/DkIlszXyit3K9uJaMsg3UG5xs0dclKEZzanxiTkUjB/KgGYnaISk5G+y/7P
	 PmLGuREcbNg4epxAFV0dN0NpKzAfBCTV5PjcvUoRBtcSiAwatjHvHVi/Nc4qLmCLyjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534275;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6GIM11mquMV9d42dA9oRqT83n/Eqd6DEjrZSfnNu6aY=;
	b=f8B3vxbRhw5yRoOBMYs43mi4xr7/LvMBYDta+wmKOad7eAfQdrHVrDbwBMWRr1yTpZEn
	 WWhrl7A3GqgWu/ThW6fPkhi6pN3LoPf2LIWMufMnPfXEk4AVvYnG5nLMIk5YslS9Bcqit
	 3ryLqNusoxrgfQMnDeaqSE/mviLzC6JPBJ+4lc48z9zugclsCOvAOFXMpuUa+RmvO9/T1
	 0mP0R5uBUq2rUPih4Ur32ikn35MIuee3VNYyH6J6AJnKx0S+Ya1T1teIX5ZFSrbwTGMt/
	 9LnTYzJUFH5UlwKvqtelYVRrT8Kui3bF0IpBfvZdL6n7/JJhqHwSaKHyy/jqyK1zbNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lo0Mw5sL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CAD606A31F
	for <linux-can@vger.kernel.org>; Sun,  6 Dec 2026 05:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lo0Mw5sL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1993E1F0092B;
	Sun,  6 Dec 2026 05:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534275;
	bh=6GIM11mquMV9d42dA9oRqT83n/Eqd6DEjrZSfnNu6aY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Lo0Mw5sLNnUcvkwM9p9i77g+r9fg96C/QKjs7B0cK04UkvMr9++hsA/jV3k4pkDCS
	 s3nfCS5BI4g9zOGjrLS1HvDvQHyivkUFU0ofD/wrsb5qElUuRk0MQr2nWhi/txYMl8
	 UdvVvl9u5FW6/aZssFjEEEjR3316XMc7NxuB4NtbpDAnZuB3iZj5mbdptjVIAVLkMc
	 wzEKkLXWeDmPrfIaGOtSqs/AdyL3bX3WkodaOElOvkUDQMtZR+zFwezZ1MRzkCTnHX
	 xq7iIQO/ovGi2wWAEzIPEU3qL2IKw5LrerdMnI2tRMH1IjjwU2RsiMXFD+jVc5Osfl
	 lW0Wroczm6Quw==
Subject: Re: [PATCH v16 4/5] can: j1939: fix "struct j1939_ecu" refcount leak
From: netdev-bot+sashiko@kernel.org
To: penguin-kernel@I-love.SAKURA.ne.jp
Cc: linux-can@vger.kernel.org, kuba@kernel.org
Date: Sun, 06 Dec 2026 05:17:54 +0000
Message-ID: <179653427468.3144.4299135877252410959@kernel.org>
In-Reply-To: <29d5b6ac-93c1-4925-97ec-f94047d26a14@I-love.SAKURA.ne.jp>
References: <29d5b6ac-93c1-4925-97ec-f94047d26a14@I-love.SAKURA.ne.jp>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] can: j1939: undocumented stable dependency in
  j1939_ecu_map_locked() fix

--

> diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
> --- a/net/can/j1939/bus.c
> +++ b/net/can/j1939/bus.c
> @@ -74,6 +74,8 @@ static void j1939_ecu_map_locked(struct j1939_ecu *ecu)
>  	struct j1939_addr_ent *ent;
>  
>  	lockdep_assert_held(&priv->lock);
> +	if (!kref_read(&priv->rx_kref))
> +		return;
>  
>  	if (!j1939_address_is_unicast(ecu->addr))
>  		return;

[Severity: Medium]
This early return is only safe with the earlier patches in this series
applied. In j1939_ecu_timer_handler(), when j1939_ecu_map_locked() now
bails out, the j1939_ecu_put(ecu) that follows drops what may be the
last ECU reference while priv->lock is still write-held. Without
"can: j1939: fix possibility of UAF on j1939_ecu upon module unload",
__j1939_ecu_release() runs synchronously from that put, calls
j1939_priv_put(priv) and can kfree(priv), so the following
write_unlock(&priv->lock) operates on freed memory. Before this patch
the leaked reference kept priv alive, so taken on its own this change
turns a refcount leak into a slab use-after-free.

The patch carries Fixes: 9d71dd0c7009 and Cc: stable, and the hunk
applies cleanly to older trees by itself, but the changelog does not
mention that it depends on the j1939_priv and j1939_ecu "UAF upon
module unload" patches, which themselves need manual adaptation for
older kernels (WQ_PERCPU). If the stable team picks only this one, the
UAF above is what they get. Could you spell out the prerequisites,
for example with dependency annotations on the Cc: stable line as
described in Documentation/process/stable-kernel-rules.rst?

Separately, in the v15 review Oleksij asked for the ECU leak fix to be
sent as a small standalone series on top of a kfree_rcu() conversion
of j1939_priv, instead of stacking it on the workqueue based release
rework, and for a description of how the fix was tested. That would
also make the stable backport self-contained. Was there a reason not
to go that way?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/02d9f333-d774-4cec-9d12-cb181395fd8a%40I-love.SAKURA.ne.jp
