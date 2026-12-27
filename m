Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338657;
	b=tFGzSJ3R1FAEyHqc+IsxtQHomZI99T/eog/iFqf16lJNTHEXoCGDx/JvMUPbZGPaiqCA
	 /Z7FsP3VOZwZbbSQogjBsuFW5XBFF5pHUvA7WUL3BFF6HPtzGi3wZIYKJUHogdb4slei7
	 FlikCoj3hFhzcEfIR2YLKG/P4mwYUYSE14UIEl8eZlPdo1C65ee/5TPUnvNoraebeQctq
	 NhTiIJkOWFQIXdArfFLHLa5LJMAVZPZVZLhpKJTjVDNDyR/21vER+KCKkTa4Eav2vZfn6
	 w4QJLcP6UD52bKplEz76Cg6xqkNK0CJ1RX5pSJQDrwtmwkKOfKy9aROiMhn3Suv7Qzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338657;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aU+fmUKx0JIYHSduhL+2Tk3xzefF7DEZlDBJNWNWMLQ=;
	b=XM3A5YFKaCVgH9++X8VZDVpsIwaywJoS0ktmKlLP3ZUpiX73dodCQX3iRmGTNzn3fq7m
	 6qQKqHPpEVNXymx5Aeq1Qd4NvMnjicf1lxuQSRjgBu/ZxoOADwjMUDxdSp+B4GCOU+Liq
	 YZCR5c/yQZJKAy/6CWcMR1GwcJdY1X1ugsOPIS/IywijsICFgmNLXpXsWbWlbvlFFJJAS
	 uAQr0HTjDQ8ebaOVbjYPApZ27ECMn4cwUrCYFyp450jfqhhuaTE4+Xbb2Sv0mBg7yUsl9
	 kQ8KLPbFusniAwqxejNzJvRABGOHr0OXDyoeURsot0l0NBQtRnJh98UMuCgNqFtjJuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwRp+YsQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE1C606A31A
	for <linux-can@vger.kernel.org>; Sun, 27 Dec 2026 02:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwRp+YsQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA1061F000DA;
	Sun, 27 Dec 2026 02:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338657;
	bh=aU+fmUKx0JIYHSduhL+2Tk3xzefF7DEZlDBJNWNWMLQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OwRp+YsQ1lRYx4juqfOJlNhfoH+WLS3rMoQPQB5B3ZHtctgdmSY8IvyIgpRWEEMb+
	 AruhcGgTf2OIeI2/Ftj9ykohX4d7xN+TmzQ+MkiBnuuN/w4mSauXk9qhdACbaCxd5G
	 Nt6fqjaAbzjZEdft0qas/YZlyhFmJmxp/34Gzmz/m0u75mwSRUuQawsocnNMUaAngK
	 iLQloPWQ3fWy6tU+ksp18uDOIKVTLwZEgJ+Uwi52zfduxeXh0DAcdN8A36eEMeF59T
	 dc0Hywwrc2mudg+gF2fCIYHs9+LU0lGT4jUmqaEgYztup5FryrFsOCigt00KxBKv3l
	 Ch55y/1igC0Ow==
Subject: Re: [PATCH v2] can: j1939: fix possibility of UAF on module unload
From: netdev-bot+sashiko@kernel.org
To: penguin-kernel@I-love.SAKURA.ne.jp
Cc: linux-can@vger.kernel.org, kuba@kernel.org
Date: Sun, 27 Dec 2026 02:30:56 +0000
Message-ID: <179833865642.3130.7831633610688489914@kernel.org>
In-Reply-To: <5f5b5eb9-342e-4118-b63c-54cb62a8bf1b@I-love.SAKURA.ne.jp>
References: <5f5b5eb9-342e-4118-b63c-54cb62a8bf1b@I-love.SAKURA.ne.jp>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 (1) · Medium: 0 · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch is titled "fix possibility of UAF on module unload",
  but a use-after-free of module text on unload is still reachable…
- [Low] The changelog says a refcount leak in "struct j1939_*" "(if any)"
  will make rmmod fail.
- [Low] The changelog misdescribes how module removal fails.
- [Low] j1939_priv_create() in net/can/j1939/main.c now returns NULL both
  for allocation failure and for try_module_get(THIS_MODULE) failure.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  __j1939_ecu_release() in net/can/j1939/bus.c calls…
- [High] This problem wasn't introduced by this patch, but
  j1939_session_cancel() in net/can/j1939/transport.c can deadlock…
- [Low] This problem wasn't introduced by this patch, but the comment in
  j1939_can_rx_unregister() (net/can/j1939/main.c) says the last…

--

can: j1939: fix possibility of UAF on module unload

This commit ties the can_j1939 module refcount to the lifetime of struct
j1939_priv, which is held by struct j1939_ecu and struct j1939_session until
they are destroyed. j1939_priv_create() now takes a module reference and
__j1939_priv_release() drops it. The error paths in j1939_netdev_start() are
converted to use j1939_priv_put().

> Fix this problem by also associating module refcount with "struct
> j1939_priv" (which is held by "struct j1939_ecu" and "struct j1939_session"
> until their destruction completes). A refcount leak in "struct j1939_*"
> after this change (if any) will cause "rmmod can_j1939" to fail with EBUSY.

[Severity: Low]
Should the changelog name the known struct j1939_session refcount leak
instead of saying "(if any)"?

The notes below the --- line say this leak is already known, and that its fix
has not landed in net.git yet:

  [PATCH v5] can: j1939: fix "struct j1939_session" refcount leak
  https://lkml.kernel.org/r/ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp

Those notes are not part of the committed message, so a stable backporter
would not see the dependency.

A leaked session never reaches this put in
net/can/j1939/transport.c:j1939_session_destroy():

	j1939_priv_put(session->priv);

so the new module_put() in __j1939_priv_release() is never reached either, and
can_j1939 stays pinned.

Could the changelog mention the companion fix, or could the patches be sent as
an ordered series?

[Severity: Low]
Is EBUSY the right errno here? For a non-forced removal of a module with a
nonzero refcount, delete_module() gets its error from
kernel/module/main.c:try_stop_module():

			return -EWOULDBLOCK;

Also, is the failure limited to refcount leaks? It looks like unload can now
be refused temporarily in normal operation, after the last socket is closed.

For example, net/can/j1939/bus.c:j1939_ecu_timer_start() takes an ECU
reference and arms a 250 ms timer:

	hrtimer_start(&ecu->ac_timer, ms_to_ktime(250),
		      HRTIMER_MODE_REL_SOFT);

The ECU holds a priv reference, so the module stays referenced until
j1939_ecu_timer_handler() runs. A receive session with a pending timeout, as
armed in net/can/j1939/transport.c:j1939_xtp_rx_rts(), has the same effect.

Could the changelog give the correct errno and say that unload is refused
until outstanding timers and sessions drain?

> diff --git a/net/can/j1939/main.c b/net/can/j1939/main.c
> index 77adb817b36c8..c73368e1da539 100644
> --- a/net/can/j1939/main.c
> +++ b/net/can/j1939/main.c
> @@ -132,6 +132,11 @@ static struct j1939_priv *j1939_priv_create(struct net_device *ndev)
>  	if (!priv)
>  		return NULL;
>  
> +	if (!try_module_get(THIS_MODULE)) {
> +		kfree(priv);
> +		return NULL;
> +	}
> +

[Severity: Low]
Can this make bind() report out of memory when the module is really being
removed?

j1939_priv_create() now returns NULL for both allocation failure and
try_module_get() failure, but its only caller, j1939_netdev_start() in
net/can/j1939/main.c, still does:

	priv = j1939_priv_create(ndev);
	if (!priv)
		return ERR_PTR(-ENOMEM);

and net/can/j1939/socket.c:j1939_sk_bind() passes that to userspace.

The bound socket already holds a module reference through j1939_proto.owner,
so this branch should only be reachable during a forced unload.

Given that existing reference, would __module_get() fit here and remove the
extra failure path? Alternatively, could j1939_priv_create() return an ERR_PTR
that distinguishes the two causes?

>  	rwlock_init(&priv->lock);
>  	INIT_LIST_HEAD(&priv->ecus);

[Severity: Critical]
This isn't a bug introduced by this patch, but can priv->ecus be corrupted by
an unlocked final j1939_ecu_put()?

net/can/j1939/bus.c:__j1939_ecu_release() modifies the list without taking or
asserting priv->lock:

	list_del(&ecu->list);
	netdev_put(priv->ndev, &ecu->priv_dev_tracker);
	kfree(ecu);

In net/can/j1939/address-claim.c, j1939_ac_recv() and j1939_ac_fixup() both
call j1939_ecu_put() after the lookup helpers have dropped priv->lock.

If the ECU's only other reference is the mapping reference, can this happen?

CPU0                                 CPU1
j1939_ac_recv()
  j1939_ecu_get_by_addr()
    takes a ref, drops priv->lock
                                     j1939_ecu_unmap_all()
                                       takes priv->lock
                                       drops the mapping ref
                                       continues with other ECUs
  j1939_ecu_put()
    final put, no priv->lock
    list_del(), kfree()
                                       list_del() on a neighbouring entry

A concurrent walker such as j1939_ecu_find_by_name_locked() could also find
the ECU after its refcount reached zero, and use it after it is freed.

The notes below the --- line list this as item (3), with a separate fix posted
but not present in this tree:

  [PATCH v3] can: j1939: fix possibility of list corruption in
  __j1939_ecu_release()
  https://lkml.kernel.org/r/49a742ed-5723-4b97-8702-a128554a61ff@I-love.SAKURA.ne.jp

>  	priv->ndev = ndev;
> @@ -165,6 +170,7 @@ static void __j1939_priv_release(struct kref *kref)
>  
>  	netdev_put(ndev, &priv->dev_tracker);
>  	kfree(priv);
> +	module_put(THIS_MODULE);
>  }

[Severity: High]
Is a use-after-free of module text on unload still reachable through
net/can/j1939/socket.c:j1939_sk_release()?

j1939_ops does not set .owner:

static const struct proto_ops j1939_ops = {
	.family = PF_CAN,
	.release = j1939_sk_release,
	...

so the module_put(owner) after ops->release() in net/socket.c:__sock_release()
is a no-op, as is the matching try_module_get() at socket creation.

The only per-socket module reference comes from j1939_proto.owner. It is
dropped in sk_prot_free(), which runs from the RCU callback queued by the
final sock_put() here:

static int j1939_sk_release(struct socket *sock)
{
	...
	sock_put(sk);

	return 0;
}

On a preemptible kernel, can this sequence occur?

closing task                         other contexts
j1939_sk_release()
  sock_put(sk)
    sk_destruct()
      call_rcu(__sk_destruct)
  <preempted before return>
                                     __sk_destruct()
                                       j1939_sk_sock_destruct()
                                         last j1939_priv_put()
                                           module_put()
                                       sk_prot_free()
                                         module_put()
                                     rmmod can_j1939
                                       module text is freed
  <resumes in freed module text>

The new priv reference does not close this window, because the last priv
reference can be dropped from the same RCU callback. The preempted task is not
in an RCU read-side section, so it does not hold up the grace period.

Would setting .owner = THIS_MODULE in j1939_ops, in addition to this change,
close the gap?

[Severity: Low]
This is a pre-existing issue with no runtime effect, but is this comment in
net/can/j1939/main.c:j1939_can_rx_unregister() accurate?

	/* The last reference of priv is dropped by the RCU deferred
	 * j1939_sk_sock_destruct() of the last socket, so we can
	 * safely drop this reference here.
	 */

ECUs and sessions hold their own priv references, and can drop the last one
from j1939_ecu_timer_handler() or j1939_session_destroy().

j1939_sk_netdev_event_unregister() and the j1939_sk_bind() error path also
drop the socket's priv reference directly and clear jsk->priv, so the
destructor does not do the put for those sockets.

The module reference added by this patch exists because priv can outlive the
sockets. Could the comment be updated to match?

[Severity: High]
This isn't a bug introduced by this patch, but can j1939_session_cancel()
deadlock against j1939_tp_rxtimer() in net/can/j1939/transport.c?

j1939_session_cancel() sets the receive timeout with active_session_list_lock
held:

	j1939_session_list_lock(session->priv);

	if (session->state >= J1939_SESSION_ACTIVE &&
	    session->state < J1939_SESSION_WAITING_ABORT) {
		j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS);

and that ends up waiting for a running callback in
j1939_session_rxtimer_cancel():

	if (hrtimer_cancel(&session->rxtimer))

The callback takes the same lock in its final else branch:

CPU0                                 CPU1
j1939_tp_txtimer()                   j1939_tp_rxtimer()
  -EOVERFLOW or unexpected error       past the WAITING_ABORT and
  j1939_session_cancel()               J1939_SIMPLE checks
    j1939_session_list_lock()
    j1939_tp_set_rxtimeout()
      hrtimer_cancel(rxtimer)          j1939_session_list_lock()
      waits for CPU1                   waits for CPU0

j1939_tp_txtimer() does not cancel rxtimer before calling
j1939_session_cancel() on these paths, so would both CPUs spin here
indefinitely?

In that case the session would also never release its priv reference, so the
module reference added here would never be dropped.

The notes below the --- line list this as item (6), with a follow-up patch
planned.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/5f5b5eb9-342e-4118-b63c-54cb62a8bf1b%40I-love.SAKURA.ne.jp
