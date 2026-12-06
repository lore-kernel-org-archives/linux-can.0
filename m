Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534273;
	b=mN1wqCJ34KCLFzoXd1b75LYHe/yBoISH1tWK5Jd+nKpROrcdqXBAwePMscASiRT8yfQi
	 AqXdrITbXJe58mBnhPX+dgGTtBnRZKyqIRnxext+uioXNtcwDnK9GkwLfm2/+6P8u4xgE
	 6UsEhvwzMjxuC+UrvSqQPKQjiU30d4JS2lueFvn6Gl+TVJ2uAiDX/HdUHr97060cy/ihO
	 w2ghmZM6sij7l2pyGzN2AKDi/eGNtyUW4Uwa5tzcWMucBtzCbGjpP+Ak4cUvTn4qxI4rC
	 URoB6X8ZW72e03NzgyxnF7Xzcjgfdf8+lpFRlNriOBtimiTW/8kGniMPudRK2UenuMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534273;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8xoqPe9Re2oAgxfYe3wT7OF3Xt9UHz7K/EcDp90S+xc=;
	b=25cd5navENBnfSSHASS2ignj/ekdB+NJQK0irjkTLz9m7EMoto2cWarsvI12PdsGpr9g
	 O0RJoB1Ly+hDrp+AKG3v+7RilyZuKP9h6UsTvUIsf03YV1VFppEBphdQFeV85igmzaGLe
	 VAZ40haoclhIr5/v4870RRqg/KJjF9Tf1NA4CvVpO32WjL0c1/I6r6mcb4bo3k6o/TEfO
	 5l61ftSW86ZdaLjY5pMpxIzUFl8xHfDjv58tFzHVl89AXmRmrPTEthfgRls+1Mz4ciIyF
	 knMd8wMWTZWDlrcGguzW3SwBmC5t6nmyTife14IY1166NVFYLUjQ7HhXHarHWfbJmbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZBq5n+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A71606A31F
	for <linux-can@vger.kernel.org>; Sun,  6 Dec 2026 05:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZBq5n+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEDD01F0093B;
	Sun,  6 Dec 2026 05:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534272;
	bh=8xoqPe9Re2oAgxfYe3wT7OF3Xt9UHz7K/EcDp90S+xc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eZBq5n+aUXeV/zCKDOM08YUTacV4OcVEc/GCSbbVsOSHeTc4cSc/Tqh3FeaLOIdoL
	 a++IjduzgG9L3QeZt1vVbVMabSbH03yaXRhJJrmnhTlzCkS+Imguh4KsI+nydlAkUa
	 v2AIdIbk7p0oQjx3vBG7i4/3HMnaVdRm8UgO84dONbaC0Wo13l64RQiBq/6GkaijbZ
	 dgKz5cSsk87UI9YxqTZbIw6ja1CoDIrzF0uv5jtBXmzLBOc9mOd1r7PBK8JIZxewp8
	 vEKk787tP+7lNXOEYKkziEM41TiwQ0EvyePHZsl/VEmmA0JvF+ZhvJ8NJlEbNWz4g2
	 4Rzd/Moc9ddzQ==
Subject: Re: [PATCH v16 1/5] can: j1939: fix possibility of UAF on j1939_priv
 upon module unload
From: netdev-bot+sashiko@kernel.org
To: penguin-kernel@I-love.SAKURA.ne.jp
Cc: linux-can@vger.kernel.org, kuba@kernel.org
Date: Sun, 06 Dec 2026 05:17:52 +0000
Message-ID: <179653427229.3144.15628492792888012475@kernel.org>
In-Reply-To: <d50ea9d8-b4c6-46b5-8b63-b3e5830575dd@I-love.SAKURA.ne.jp>
References: <d50ea9d8-b4c6-46b5-8b63-b3e5830575dd@I-love.SAKURA.ne.jp>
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

- [High] can: j1939: unbounded wait_event() in j1939_module_exit() hangs
  rmmod

--

> diff --git a/net/can/j1939/main.c b/net/can/j1939/main.c
> --- a/net/can/j1939/main.c
> +++ b/net/can/j1939/main.c
> @@ -416,14 +441,28 @@ static __init int j1939_module_init(void)
>   fail_sk:
>  	unregister_netdevice_notifier(&j1939_netdev_notifier);
>   fail_notifier:
> +	destroy_workqueue(j1939_wq);
> + fail_wq:
>  	return ret;
>  }
>  
>  static __exit void j1939_module_exit(void)
>  {
> +#if defined(MODULE) && defined(CONFIG_MODULE_UNLOAD)
> +	/* Wait until all "struct j1939_priv", "struct j1939_ecu" and
> +	 * "struct j1939_session" are released.
> +	 */
> +	wait_event(j1939_unload_wait, !atomic_read(&j1939_unload_blocker_count));
> +#endif
> +
>  	can_proto_unregister(&j1939_can_proto);
>  
>  	unregister_netdevice_notifier(&j1939_netdev_notifier);
> +
> +	/* Wait until __j1939_priv_release_work() completes
> +	 * before unmapping memory for this module.
> +	 */
> +	destroy_workqueue(j1939_wq);
>  }
>  
>  module_init(j1939_module_init);

[Severity: High]
This wait_event() runs after delete_module() has already moved the
module to MODULE_STATE_GOING, so there is no way to back out of it.
If j1939_unload_blocker_count never reaches zero, rmmod sits in
TASK_UNINTERRUPTIBLE forever and the hung task detector fires.
can_j1939 also stays wedged in GOING, so any later modprobe or
socket autoload fails with -EBUSY until reboot.

The commit message says this will hang if a j1939_priv reference
leaks. I think such a leak can be triggered from the bus.

In j1939_xtp_rx_dat_one(), the do_cts_eoma path calls
j1939_tp_schedule_txtimer(session, 0) without first cancelling a
pending txtimer. j1939_xtp_rx_cts_one() and j1939_xtp_rx_rts() do
cancel it first. j1939_tp_schedule_txtimer() always takes a session
reference before hrtimer_start().

Suppose a peer sends two DAT frames at the block boundary before the
soft hrtimer runs. We take two references, but j1939_tp_txtimer()
only drops one. The session holds a priv reference until
j1939_session_destroy_work() runs. So the counter is stuck and the
next rmmod hangs.

The ecu->ac_timer leak that a later patch in the series fixes also
hangs rmmod at this point in the series.

Even with no leak, __j1939_rx_release() does not call
j1939_cancel_active_session(priv, NULL). j1939_sk_release() only
cancels sessions owned by that socket. RX sessions with
session->sk == NULL keep running after the last socket closes.
rmmod then blocks until the rxtimer and abort timeout expire (about
1.75s), and the module sends ABORT frames from the exit path.

Would it be better to keep the module pinned while priv instances
exist, so rmmod fails with -EBUSY? Or should the remaining sessions
be cancelled when the last user goes away, so this wait is bounded?
Either way, the txtimer double get looks like it needs fixing before
an unbounded wait here is safe.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/02d9f333-d774-4cec-9d12-cb181395fd8a%40I-love.SAKURA.ne.jp
