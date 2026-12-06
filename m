Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534274;
	b=dLzx+QN8MpdZwP+d1kEs0C3bn3KBWZ+kC2d7jw74Q1eyIXe/r08GaH9ycXgUfP0b44/7
	 f/U29ckUPbhavQoPkkmVva5TtaLOsZurj8yXXQNZ7z2z31ykqVxJycSGcBVEyfRl66uys
	 AA7yKyJnxQXeSwKp3dYwqJeW7N6ZoLwNvss28Tp6vIhdywT2SXdJ5uQGvP3L+tDj8lYCl
	 CIEIee9qPv/8mzArmEQVEMOHvk98LHUhWDDwx7x3ONVv4arsSWvIviJ2S4TiA3fjSZ2lJ
	 KtBW69bI9LRbQ+7PyMsEsPfMjsnZE6cl5hNrODfwOIw/sGSQzvbgeDDYNv4nDaEee+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534274;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SumhPQV7l95SWmPkiGQUYf+B6T83bH9uwtJbhpQWN24=;
	b=VJVnsd5XTNiAVu0HS4+ZjO4v51ahQWh/1nK0Vn7k2sgqA4RyXugZlMvJg5Vubz1woZOR
	 WZrG2WzygXN7zuw/8xsF9BOYLHcnaWQeRtX5Qa77cR0gnpzAHzr3uSFza/2D+fg30vAtP
	 XSJ59ftVV7cemDHn3ZPNjHtzyuX65VTjoBxsdF1muEY+T++Ioiagli91TzusMFTdVmG2I
	 a8wd5AY+XHM2FeKQ2YZGRNSxV++LDYr2ORqLlGFMVs13IWnw77U5aTKSoClYJuReoIcdd
	 Ht90MDvfTce2XzFDqbw/ETFgG4f9+GqCRqFa9grUXgGH6xxdIfzQR3dk5f5JnjLzfQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhpMqYQ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B053606A31F
	for <linux-can@vger.kernel.org>; Sun,  6 Dec 2026 05:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhpMqYQ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BFA41F0092B;
	Sun,  6 Dec 2026 05:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534273;
	bh=SumhPQV7l95SWmPkiGQUYf+B6T83bH9uwtJbhpQWN24=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AhpMqYQ7ujY0iN1Ve6L5gGLLszdaaGLz16OHpujOynhlcVz21Nwq86IiC37Hdm1OH
	 83M/+aUeJFOxDY0XbB7fcbDmBP6B558N43/VqLU/ikaEG3AMTvlzF8bl9wB4jFqM59
	 ySx9Y24jnt3grcBKhV+7VI9XMrPetPqzBthMMod03WsVufFe324Zf8o+qpuEtxg2se
	 QR3Pagf9HCffVeQyLC89t5Q6LArqafpYcxYvQYGhQDgCnAZdlXfDnlFqAP9NzDpyrI
	 h0UzVpjCfNT6AJi0tKy3ybvotKOzDzufXvdqQI2kQ20IWvXq7rsQmDuJfdLg410YMg
	 uaq/QZeaACysQ==
Subject: Re: [PATCH v16 2/5] can: j1939: fix possibility of UAF on
 j1939_session upon module unload
From: netdev-bot+sashiko@kernel.org
To: penguin-kernel@I-love.SAKURA.ne.jp
Cc: linux-can@vger.kernel.org, kuba@kernel.org
Date: Sun, 06 Dec 2026 05:17:53 +0000
Message-ID: <179653427312.3144.2875298289520449653@kernel.org>
In-Reply-To: <0f2790b7-4586-4a3c-80a3-d329a3fce1de@I-love.SAKURA.ne.jp>
References: <0f2790b7-4586-4a3c-80a3-d329a3fce1de@I-love.SAKURA.ne.jp>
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

- [Low] The comment above destroy_workqueue(j1939_wq) in
  j1939_module_exit() (net/can/j1939/main.c:462-465) says it waits only…

Pre-existing issues:
- [Low] Concern: __j1939_ecu_release() in net/can/j1939/bus.c still frees
  the ecu and then calls j1939_priv_put() directly in the caller's…

--

can: j1939: fix possibility of UAF on j1939_session upon module unload

This patch moves the final release steps of struct j1939_session (netdev_put,
kfree and j1939_priv_put) into a work item on j1939_wq. With that change,
destroy_workqueue() in j1939_module_exit() waits for them to finish. It also
cancels the txtimer and rxtimer hrtimers before the session is freed.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..4345921ede073 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -259,6 +259,24 @@ static void __j1939_session_drop(struct j1939_session *session)
>  	sock_put(session->sk);
>  }
>  
> +static void j1939_session_destroy_work(struct work_struct *work)
> +{

[ ... ]

> +	netdev_put(priv->ndev, &session->priv_dev_tracker);
> +	kfree(session);
> +	j1939_priv_put(priv);
> +}

[Severity: Low]
Should the comment above destroy_workqueue() in j1939_module_exit() be
updated now that j1939_session_destroy_work() also runs on j1939_wq?

net/can/j1939/main.c:j1939_module_exit() {
    ...
	/* Wait until __j1939_priv_release_work() completes
	 * before unmapping memory for this module.
	 */
	destroy_workqueue(j1939_wq);
}

The final j1939_priv_put(priv) here can queue __j1939_priv_release_work().
That can bring j1939_unload_blocker_count to 0 and wake the wait_event() in
j1939_module_exit() while j1939_session_destroy_work() is still returning
through module text. Only the destroy_workqueue() drain keeps the module
mapped until this function finishes.

The code is correct today because both work items are on j1939_wq. The
comment is still the same at the end of the series, and by then
__j1939_ecu_release_work() depends on the same drain.

Would it help to say in the comment that session and ecu teardown also
depend on this drain? Otherwise a later change could move this work to
another workqueue, or replace destroy_workqueue() with a targeted flush of
the priv work.

> +
>  static void j1939_session_destroy(struct j1939_session *session)
>  {
>  	struct sk_buff *skb;
> @@ -283,9 +301,8 @@ static void j1939_session_destroy(struct j1939_session *session)
>  		kfree_skb(skb);
>  	}
>  	__j1939_session_drop(session);
> -	netdev_put(session->priv->ndev, &session->priv_dev_tracker);
> -	j1939_priv_put(session->priv);
> -	kfree(session);
> +	INIT_WORK(&session->release_work, j1939_session_destroy_work);
> +	queue_work(j1939_wq, &session->release_work);
>  }

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch.
At this commit, __j1939_ecu_release() in net/can/j1939/bus.c still has the
pattern this patch removes for sessions:

net/can/j1939/bus.c:__j1939_ecu_release() {
    ...
	list_del(&ecu->list);
	netdev_put(priv->ndev, &ecu->priv_dev_tracker);
	kfree(ecu);
	j1939_priv_put(priv);
}

j1939_priv_put() is called outside j1939_wq, so destroy_workqueue() in
j1939_module_exit() does not wait for this function to return.
ecu->ac_timer is also not cancelled before kfree(ecu).

The next patch in this series, "can: j1939: fix possibility of UAF on
j1939_ecu upon module unload", fixes this. It queues
__j1939_ecu_release_work() on j1939_wq, and that work does list_del() under
priv->lock, hrtimer_cancel(&ecu->ac_timer), netdev_put(), kfree(ecu) and
j1939_priv_put(priv).

So the gap only exists between these two adjacent patches. Is that
bisection window acceptable for the stable backports, given both patches
carry Cc: stable?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/02d9f333-d774-4cec-9d12-cb181395fd8a%40I-love.SAKURA.ne.jp
