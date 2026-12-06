Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534274;
	b=U/zsWaw/1nda9O2vl8rZFGpzrwCGsyd6PkFaClj3neVDRsEnTRs06tNNNyCaTmhdsWVE
	 IwskCjlb6tY45vaeNotcUhUFeFHKc4RvGyMZj73ELIQtu0a1vDd+fhgt4tHmYA4c5Bc9D
	 2ytO50Kcbmr4BSQ8y1GnTrG+zOl8H8JneGWMFfJztchO6St5VO/eLzbFLEY+qPLzO2jb5
	 nF2oVpNpXKLoc4CZJn54eMwynara4g/DqGvDiElLW78iQ8/l2dNcx/rzqFhEkz7J+noXz
	 g3qEbVYeVZeyP4GigBfDjlqLKrFzxGWDFt2c6J+ef0fNNoRxjKo4mn2rfSB4gMpTRug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534274;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=n6ZaN/XkUtVjk2ioZR+1GRMxOasQYSQFCCLqY/4a5Cg=;
	b=XeILE9j1v+2GxM+M3l7GthenBDNSQkBA4kAB2P7HEoQGb4f86Lm2PjHvHhV6w0WowxTA
	 +JNjxSNdeDScA6qtx50jPOlWv4TapIG086DyZ3V/kqHkn63qdTR5K57RgdiH5T0X555cZ
	 UIA5Qb4hRZSw9Ha0ib9CQV7zxqhM4xzQay3x5KDRB0hTLR0CzdoTWhBe5/QQMFo5mL1HS
	 qsUDIL5Hx4AITC81X2M99TiINtd8+FWCUE5tQnkaHrAyf6W1sosn+aBR2782+gK1MliO7
	 VRDt226h5t5lrGocKqbcb85cey31oaCLcX5NhjVO0ERDaQ5/K8lf4V9raviMXu/TVaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFTZKNwO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AF1606A31F
	for <linux-can@vger.kernel.org>; Sun,  6 Dec 2026 05:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFTZKNwO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 554911F0092B;
	Sun,  6 Dec 2026 05:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534274;
	bh=n6ZaN/XkUtVjk2ioZR+1GRMxOasQYSQFCCLqY/4a5Cg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nFTZKNwOIIOc9QjMlhR7NMUkIn44DXK8SSVNTlnciTaW0nC46LfOHmVocttaDY1n6
	 w/mlwSxLPZU4AIkQqICF3EdZqMPi0Ua4XF8NdiyR3Ys0G3T32+Yh6TqsCI5C1YwEUk
	 lHt2Y7Vrkz4crJPgWW7KOeN8kM4TQpxj0UhrosIcDcayLw091JWlMGMV66auBcxWhi
	 ppg2Q0bmMiG9nxxBPPztYfceSfAFyy8yuysewGLPOZDvnlmWq+WI7wBOFLaxV7b7R6
	 AQ+0tp2oyjsCiO86OP897mpLf73thtEuZWXjmxYB7vJynE1a0AQwBqX/5XeUIF2FvW
	 6NN+fwf5QJ2rw==
Subject: Re: [PATCH v16 3/5] can: j1939: fix possibility of UAF on j1939_ecu
 upon module unload
From: netdev-bot+sashiko@kernel.org
To: penguin-kernel@I-love.SAKURA.ne.jp
Cc: linux-can@vger.kernel.org, kuba@kernel.org
Date: Sun, 06 Dec 2026 05:17:53 +0000
Message-ID: <179653427390.3144.12227640390222759379@kernel.org>
In-Reply-To: <0d53f460-b7b7-4cb0-a74a-42f122549e18@I-love.SAKURA.ne.jp>
References: <0d53f460-b7b7-4cb0-a74a-42f122549e18@I-love.SAKURA.ne.jp>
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

- [Medium] The commit message describes a failure that cannot happen as
  written and leaves out what the patch actually protects.

--

can: j1939: fix possibility of UAF on j1939_ecu upon module unload

This patch moves the release steps of struct j1939_ecu out of the kref
release callback and into a work item queued on j1939_wq. The work item
calls hrtimer_cancel() on ecu->ac_timer. After that it drops the netdev
reference, frees the ecu and calls j1939_priv_put().

> can: j1939: fix possibility of UAF on j1939_ecu upon module unload
>
> There is a possibility of UAF that j1939_priv_put() from
> __j1939_ecu_release() allows j1939_module_exit() to complete before
> __j1939_ecu_release() completes, for destroy_workqueue() from
> j1939_module_exit() does not wait for completion of __j1939_ecu_release()
> after j1939_unload_blocker_count reached 0.
>
> Fix this problem by deferring release steps of "struct j1939_ecu" to WQ
> context. As a side effect of this change, we obtain a chance to call
> hrtimer_cancel() before kfree(), which is important for avoiding UAF on
> an hrtimer object.

[Severity: Medium]

Can the module unload race described here actually happen?

Every j1939_ecu_put() caller that can also drop the last j1939_priv
reference runs with BH disabled:

  j1939_ecu_timer_handler()
    (HRTIMER_MODE_REL_SOFT callback, softirq context)

  j1939_ecu_unmap_locked()
  j1939_ac_process()->j1939_ecu_timer_cancel()
  j1939_local_ecu_put()
    (all under write_lock_bh(&priv->lock))

The other callers are j1939_ac_recv() and j1939_ac_fixup(). Their caller
always holds a separate priv reference (j1939_can_recv(), a socket or a
session), so their put can't be the final priv put.

free_module() waits for all BH-disabled regions before it frees the module
memory. This also holds on PREEMPT_RT, where local_bh_disable() implies
rcu_read_lock():

kernel/module/main.c:free_module() {
    ...
	synchronize_rcu();
    ...
	free_mod_mem(mod);
}

So module text can't be unmapped while __j1939_ecu_release() is still
running.

The subject's "UAF on j1939_ecu" also looks inaccurate. The old
__j1939_ecu_release() called kfree(ecu) before j1939_priv_put(), so
nothing touched the ecu after the priv put.

The "UAF on an hrtimer object" wording has a similar problem. The hrtimer
core doesn't touch the timer after the callback returns HRTIMER_NORESTART.
Freeing the ecu from inside the callback was therefore not a UAF on the
hrtimer either.

The patch seems to fix an ordering problem with priv instead. In
__j1939_ecu_release_work():

	WARN_ON(hrtimer_cancel(&ecu->ac_timer));
	netdev_put(priv->ndev, &ecu->priv_dev_tracker);
	kfree(ecu);
	j1939_priv_put(priv);

hrtimer_cancel() waits for a j1939_ecu_timer_handler() that is still
running. That handler ends with:

	j1939_ecu_put(ecu);
	write_unlock(&priv->lock);

So the ecu's j1939_priv_put() now happens after that write_unlock(). This
keeps struct j1939_priv and priv->lock from being used after free. The
commit message doesn't mention this.

The code change looks correct, and the later patch "can: j1939: fix
possibility of list corruption in __j1939_ecu_release()" builds on it.

Since this patch carries Cc: stable, could the subject and changelog be
rewritten to describe the j1939_priv and priv->lock use-after-free
instead?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/02d9f333-d774-4cec-9d12-cb181395fd8a%40I-love.SAKURA.ne.jp
