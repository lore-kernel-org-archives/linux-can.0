Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275815;
	b=lQXas40WU6ol7Xa5j64F5ekiA/0wwKhok8tAswPf5AgVSB2pT+FYXwmfhZRk5TO9nzo1
	 WiioVxupv9FdNNBmk1aC/o44g/PhSlJG9d4Fxmi3Jq/3rPVryseyC53SnhQZObSqnyaaC
	 OaHKwYE9N70AZd+e761LuP+MyoMs8y1NSGyHWUne7+67omYtRZgyQ1yQfcQA+BeznB4eQ
	 67w8UOgd8xsueQbFteZbNZKuTicKVLUCPCuc7uXgxSHUS8uuJMZuyE9gJ4cMIBZhqnpqf
	 mqdzZuEZ5VJaN1aZ5T+JmU/RMRHmq5I4DUeg52kk1zGLNIh7/bEN4a69mx1edfA1zOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275815;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=C/L/Ne26HyVfzyZVBk4ml8J7gK7bppZZmZrwbqV1uVs=;
	b=dEmczseDBtTSa8cux9XRFccNJ9qnbudKSas6/KlDPGF4+ayfMwWJEsJZS5ThH1yKDuYK
	 TjOM5raylbDEEChNFR9Z+bP5vQaiNosQVCNfpG84ATpPPKVlxyqySredPwF7Lw3pXby4L
	 qAtBFgxhOLo8neFr8+hCZXzADmG2i+pjjLc29K19xRh5+HlOx3xXzQ6WWebGLFTCdwSI6
	 POpvvlzz20B5874LL9KkMdzOF1Di3UHZC4o1+Ux0gDS7kSuayfK5x7BOpg+IWKgRj1ds1
	 VuS+bnnijD6BEbqZSA1swBNYzgLMr+RywwQI/15ejEKmE/UH+/NpsIZX2IaM46tkO9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebBbgr6M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE76D606A32C
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 05:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebBbgr6M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53F471F00893;
	Thu,  3 Dec 2026 05:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796275815;
	bh=C/L/Ne26HyVfzyZVBk4ml8J7gK7bppZZmZrwbqV1uVs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ebBbgr6Mca0q4vwqGolleVAxZcWlOvKq3r6ReSneda+I4H7RIicURedfvp/UNM0bB
	 M0oG3+lXgbQ6DZtRPOBrPjyjlxjt9lb/fid8HaUHWmXRdwovD1x5U4byr1kev5/hg2
	 foPz+R0k3Id5u/+XawykYUeoJd5x9F3AZFwo4+wEjrrrVsweeZaWWqGF5T6khPQisC
	 n38VBYidex+EaSApeQrXiQdCsCA8BeUHFWQyIU0SKUtMUw3Hajht732HDIc93d1TAj
	 KaupumnKyef2boqbZVdFhCHiYb68ulClyHslu6gFQqEfYkymJDgqkPaiRViqLxwNVL
	 NuwdXRCoLSchg==
Subject: Re: [PATCH] can: j1939: fix possibility of UAF on module unload
From: netdev-bot+sashiko@kernel.org
To: penguin-kernel@I-love.SAKURA.ne.jp
Cc: linux-can@vger.kernel.org, kuba@kernel.org
Date: Thu, 03 Dec 2026 05:30:14 +0000
Message-ID: <179627581487.3142.11386633307353405490@kernel.org>
In-Reply-To: <aa93c245-399c-499b-a89e-dddefbf42fcb@I-love.SAKURA.ne.jp>
References: <aa93c245-399c-499b-a89e-dddefbf42fcb@I-love.SAKURA.ne.jp>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] j1939_module_exit() now starts with
  wait_event(j1939_unload_wait,…
- [Low] The commit message body contains leftover MIME multipart text
  from the mail client, directly after the subject: "This is a multi-…
- [Low] The patch now makes j1939_module_exit() block forever in an
  uninterruptible wait_event() whenever any j1939_priv reference leaks.
- [Low] The new comment in j1939_module_exit() says the wait lasts "until
  all 'struct j1939_priv', 'struct j1939_ecu' and 'struct j1939_session'…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch's
  new unload wait now depends on it.

--

can: j1939: fix possibility of UAF on module unload

This commit adds a counter of struct j1939_priv instances and moves the
final release of struct j1939_priv onto a module-local workqueue.
j1939_module_exit() waits for the counter to reach zero and then destroys
the workqueue, so module text is not unmapped while j1939 objects are
still being released.

> can: j1939: fix possibility of UAF on module unload
>
> This is a multi-part message in MIME format.
> --------------M0teruDfX62dUvMUokgIwSJy
> Content-Type: text/plain; charset=UTF-8
> Content-Transfer-Encoding: 7bit

[Severity: Low]
This isn't a bug, but the mail client's MIME multipart boilerplate has
ended up in the commit body. Could these four lines be dropped before the
patch is applied?

[ ... ]

> Subsequent patches might also defer release steps of "struct
> j1939_ecu" and "struct j1939_session" to WQ context, for this patch will
> guarantee that "rmmod can_j1939" no longer cause UAF.

[ ... ]

> Cc: stable@vger.kernel.org

[Severity: Low]
According to the notes below the --- line, the reproducer now gets a hung
rmmod instead of a panic. The cause is the j1939_ecu refcount leak from
j1939_ecu_timer_handler()->j1939_ecu_map_locked(). Those notes won't be
recorded in git.

Should the commit message say that rmmod can now block forever in
j1939_module_exit() when a j1939_priv reference leaks? Should it also say
that the ECU leak fix is needed together with this patch?

The patch has Cc: stable but names no dependency. A stable tree that takes
only this patch would get a D-state rmmod with the reproducer. It would
also get one in the leak-only case, where rmmod used to complete.

> diff --git a/net/can/j1939/main.c b/net/can/j1939/main.c
> index d9384cf0e356f..858f9fa1a02ff 100644
> --- a/net/can/j1939/main.c
> +++ b/net/can/j1939/main.c

[ ... ]

> @@ -416,14 +441,28 @@ static __init int j1939_module_init(void)

[ ... ]

>  static __exit void j1939_module_exit(void)
>  {
> +#if defined(MODULE) && defined(CONFIG_MODULE_UNLOAD)
> +	/* Wait until all "struct j1939_priv", "struct j1939_ecu" and
> +	 * "struct j1939_session" are released.
> +	 */

[Severity: Low]
Is this comment accurate? j1939_unload_blocker_count is decremented only
in __j1939_priv_release_work(), after kfree(priv). ECUs and sessions are
covered only indirectly, through the priv reference each one holds.

j1939_session_destroy() drops the priv reference before it frees the
session:

net/can/j1939/transport.c:j1939_session_destroy() {
    ...
	netdev_put(session->priv->ndev, &session->priv_dev_tracker);
	j1939_priv_put(session->priv);
	kfree(session);
}

So the counter can reach zero while session teardown is still running in
module text.

This doesn't look like a reachable UAF. The remaining paths that can drop
the last priv reference run from a soft hrtimer, from the CAN rx softirq,
or from the netdev notifier under rtnl. The synchronize_rcu() in
can_proto_unregister() and the rtnl_lock() in
unregister_netdevice_notifier() cover those paths. The safety comes from
those barriers, though, and not from the counter.

Could the comment, and the "this patch will guarantee" sentence in the
commit message, describe what is really relied on?

Another option is to move j1939_priv_put() after kfree(session), which
matches the order in __j1939_ecu_release():

net/can/j1939/bus.c:__j1939_ecu_release() {
    ...
	kfree(ecu);
	j1939_priv_put(priv);
}

> +	wait_event(j1939_unload_wait, !atomic_read(&j1939_unload_blocker_count));

[Severity: Medium]
Can this wait forever? wait_event() is uninterruptible and has no timeout.
Its only wake-up is in __j1939_priv_release_work(), which runs only after
priv->kref reaches zero.

Every j1939_ecu and j1939_session holds a priv reference. Leaking either
one keeps the wait condition false.

There is a leak that can be reached today, and the hang log in the notes
seems to hit it:

j1939_ac_process()
  j1939_ecu_timer_start()      /* arms 250ms soft hrtimer */

last socket closes:
  __j1939_rx_release()
    j1939_ecu_unmap_all()      /* nothing mapped, timers not cancelled */
    j1939_priv_set(ndev, NULL)

timer fires:
  j1939_ecu_timer_handler()
    j1939_ecu_map_locked()     /* takes a new ECU reference */

After that, j1939_netdev_notify() can no longer find the priv, so nothing
drops the reference.

When that happens, rmmod stays in D state. hung_task fires, or panics if
hung_task_panic=1 is set. The module is left in MODULE_STATE_GOING, so
can_j1939 cannot be reloaded until reboot.

Before this patch, rmmod completed in the leak-only case.

Would a fallback be worth adding, for example a wait_event_timeout() loop
that reports the stuck priv?

[Severity: High]
This isn't a bug introduced by this patch, but the new wait above now
depends on it.

j1939_ecu_unmap_all() clears priv->ents[] under priv->lock. It does not
cancel pending ac_timers, and it does not mark the priv as being torn
down. j1939_ecu_map_locked() checks only ent->ecu before it takes a
reference:

net/can/j1939/bus.c:j1939_ecu_map_locked() {
    ...
	if (ent->ecu) {
		...
		return;
	}

	j1939_ecu_get(ecu);
	ent->ecu = ecu;
    ...
}

If j1939_ecu_timer_handler() runs after __j1939_rx_release(), the ECU is
mapped again into a priv that is already detached from the ndev. Does any
path still drop that reference?

The leaked ECU pins its priv reference and its netdev_hold() tracker, and
the priv pins its own netdev_hold().

Unregistering the CAN netdev would then seem to loop forever in
netdev_wait_allrefs(). That covers ip link del, USB adapter removal, and
netns teardown in cleanup_net(). With this patch applied, rmmod can_j1939
hangs as well.

Creating a J1939 socket needs no capability, and address claims can come
from remote nodes on the bus. Untrusted traffic can therefore drive the
timing.

> +#endif
> +
>  	can_proto_unregister(&j1939_can_proto);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/aa93c245-399c-499b-a89e-dddefbf42fcb%40I-love.SAKURA.ne.jp
