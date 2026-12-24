Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109839;
	b=fuN4pqOxq+RyobazbmMZzUtjx3OqFSbzZxYSiH8N9bYSTmZeoQ+HA/Q7HIpSfOqOi5fy
	 n2A9XPWJNA8t/ZjoRxtVm2kOj5hNOsaj0LDrocm8RYBgUU56geE/Amhzzj8JWgydnYnUJ
	 RjJqBsALyNPKG/m5sOFBC4N021nRPwZ8ZRfIwT8abG5icBigB6pdzEJZkILR1grATnCyp
	 vf7l4P4xk9jMvOl2ohupe1qZGmMMKMGX+htXbh4Axy/3DgzIJi0DFxhBZi9OYg+Tqosdv
	 /KWfTyRxv0p8IG6FI9KHFVbgb1Q3ygi4fh4ipPEY6udewOoV5XGBJGBz8nK1ceA2Waw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109839;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xDR/+chPX6dwewqejefYPqPBDC+dGdCxjzdYV8OJnVk=;
	b=N6d5MC1brQOOTUSvEki93JQkuA3bM2iXVmVv+lgsKC6h1fUyI9DUTn9QvbJZXHI93Rx8
	 9iqa+xHSaFKgZMf/CV6HSnf31dmRBO+C+TNaNM/zX049Z2hNjabsfGse5lS9fnjA8uM+J
	 mjwR15j43kDglsXolyb19gJ23q84YsyEr7O+RtLtCd7qsQoNpvPjAVL1m6RuzsGD42POM
	 YaWNc2ss3BUX3M+z26AbDh5Bw3CP9Xj3znhzdLzP0mklkh48otPsYkTZnzSkJLKxi7Pmk
	 KUne2LYAMWEeIJi19fCit4kVE3DXxYERiU2v0Rt0F6DC5GvI80DY4E//qA25WbIWyHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P/p0m5K/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA0D606A31A;
	Thu, 24 Dec 2026 10:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/p0m5K/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53AB81F000D9;
	Thu, 24 Dec 2026 10:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109838;
	bh=xDR/+chPX6dwewqejefYPqPBDC+dGdCxjzdYV8OJnVk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P/p0m5K/teHqIHe0jSmCWuzP6IodeaWunhuLfgBdAEkBLGiSlfj8lvs7pPO6fs59+
	 +Z68uoeCszb2L6ol+h6wIuGiVxwXxc1ddldpG79pDKNN0TDRFaG6u3AzgYNaVTUUz/
	 zpWHQCnGFKznqXbNUBSY8Ghiyt0TwRG96bURw5DcXiRpesydoi2JoYy0fXKW4nCmVC
	 yq2jiiyvHdftLHUKGoB8Q7zzLzpScAoPM1xkXjnC5rMRfQkswj/M/6rMCyRbn8MAok
	 GO+65tfBryiZ+Y4kbc5m5qehlz1noRy/UKm3ryNSzInRYIcwilM8Kt5uK+TXPY39tl
	 eSb63btxtsTkw==
Subject: Re: [PATCH can-next v2 02/14] can: j1939: annotate the locks for
 context analysis
From: netdev-bot+sashiko@kernel.org
To: o.rempel@pengutronix.de
Cc: mkl@pengutronix.de, socketcan@hartkopp.net, robin@protonic.nl,
 shuah@kernel.org, penguin-kernel@I-love.SAKURA.ne.jp,
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel@pengutronix.de, kuba@kernel.org
Date: Thu, 24 Dec 2026 10:57:17 +0000
Message-ID: <179810983790.3130.18091388654975202876@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-2-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-2-e3a5f622780f@pengutronix.de>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 (1) · High: 0 · Medium: 1 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In net/can/j1939/main.c, j1939_priv_create() now initializes
  priv->lock with guard(rwlock_init), and j1939_netdev_start()…
- [Low] The commit message says that with this patch 'clang then warns
  about an access to one of these fields without its lock'.
- [Low] j1939_netdev_start() in net/can/j1939/main.c now uses
  scoped_guard(rwlock_init, &priv->j1939_socks_lock) while it keeps its…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  j1939_ac_fixup() and j1939_ac_recv() in net/can/j1939/address-claim.c…
- [Medium] This problem wasn't introduced by this patch, but a failed re-
  bind() can leak queued TX sessions.

--

can: j1939: annotate the locks for context analysis

This commit marks the j1939 lists and tables protected by the priv and
socket locks with __guarded_by() and enables clang context analysis for
net/can/j1939. It annotates the active session list lock helpers, and uses
the init guards or context_unsafe() for initialization and final release.

> Mark the lists and tables that the priv and socket locks protect with
> __guarded_by(), annotate the helpers that take the active session list
> lock, and enable context analysis for net/can/j1939. clang then warns
> about an access to one of these fields without its lock.

[Severity: Low]
Is the last sentence accurate for accesses made through the *_locked()
helpers in net/can/j1939/bus.c, transport.c and socket.c?

Those helpers only contain lockdep_assert_held(), which tells clang to assume
the lock is held and doesn't require it from the caller:

include/linux/lockdep.h:
#define lockdep_assert_held(l)		\
	do { lockdep_assert(lockdep_is_held(l) != LOCK_STATE_NOT_HELD); __assume_ctx_lock(l); } while (0)

For example, in net/can/j1939/bus.c:j1939_ecu_find_by_addr_locked():

	lockdep_assert_held(&priv->lock);

	return priv->ents[addr].ecu;

Neither the helpers nor their prototypes in j1939-priv.h carry __must_hold()
or __must_hold_shared(), so a caller that doesn't hold priv->lock would
compile without a warning.

For priv->ecus, every use outside of initialization and final release goes
through such a helper, either j1939_ecu_create_locked() or
j1939_ecu_find_by_name_locked().

Could the helpers and their prototypes be annotated, or the claim in the
commit message be narrowed?

> diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
> index 455f3a4e51bd2..d74d896b5cacf 100644
> --- a/net/can/j1939/j1939-priv.h
> +++ b/net/can/j1939/j1939-priv.h
> @@ -46,7 +46,7 @@ struct j1939_ecu {
>  };
>  
>  struct j1939_priv {
> -	struct list_head ecus;
> +	struct list_head ecus __guarded_by(&lock);

[Severity: Critical]
This isn't a bug introduced by this patch, but can priv->ecus be modified
without priv->lock when the last ECU reference is dropped?

j1939_ac_fixup() and j1939_ac_recv() in net/can/j1939/address-claim.c both
call j1939_ecu_put() after priv->lock has been released. If that is the last
reference, the release function in net/can/j1939/bus.c unlinks and frees the
ECU with no lock held:

static void __j1939_ecu_release(struct kref *kref)
{
	...
	list_del(&ecu->list);
	netdev_put(priv->ndev, &ecu->priv_dev_tracker);
	kfree(ecu);
	j1939_priv_put(priv);
}

With an unmapped ECU that is only referenced by a bound socket, could a
re-bind race with a queued address claim like this?

CPU0                              CPU1
j1939_tp_txtimer()
  j1939_send_one()
    j1939_ac_fixup()
      j1939_ecu_get_by_name()
        refcount 1 -> 2
                                  j1939_sk_bind()
                                    j1939_local_ecu_put()
                                      refcount 2 -> 1
      j1939_ecu_put()
        refcount 1 -> 0
        __j1939_ecu_release()
          list_del(&ecu->list)      j1939_local_ecu_get()
          kfree(ecu)                  walks priv->ecus

CPU1 holds priv->lock for the walk, but CPU0 doesn't, so this looks like it
can lead to a use-after-free of the ECU or corruption of the priv->ecus list.

The new __guarded_by(&lock) doesn't catch this, because the release function
modifies the list through ecu->list and never names priv->ecus.

Would doing the final put under write_lock_bh(&priv->lock) close the race?

[ ... ]

> diff --git a/net/can/j1939/main.c b/net/can/j1939/main.c
> index 77adb817b36c8..6d09954a3fb5c 100644
> --- a/net/can/j1939/main.c
> +++ b/net/can/j1939/main.c
> @@ -132,7 +132,7 @@ static struct j1939_priv *j1939_priv_create(struct net_device *ndev)
>  	if (!priv)
>  		return NULL;
>  
> -	rwlock_init(&priv->lock);
> +	guard(rwlock_init)(&priv->lock);
>  	INIT_LIST_HEAD(&priv->ecus);

[ ... ]

> @@ -270,8 +271,8 @@ struct j1939_priv *j1939_netdev_start(struct net_device *ndev)
>  		return ERR_PTR(-ENOMEM);
>  
>  	j1939_tp_init(priv);
> -	rwlock_init(&priv->j1939_socks_lock);
> -	INIT_LIST_HEAD(&priv->j1939_socks);
> +	scoped_guard(rwlock_init, &priv->j1939_socks_lock)
> +		INIT_LIST_HEAD(&priv->j1939_socks);

[Severity: Medium]
Do priv->lock, initialized in j1939_priv_create(), and
priv->j1939_socks_lock, initialized here in j1939_netdev_start(), now share
one lockdep class?

With CONFIG_DEBUG_SPINLOCK, rwlock_init() creates its static key where the
macro expands:

include/linux/rwlock.h:
# define rwlock_init(lock)					\
do {								\
	static struct lock_class_key __key;			\
								\
	__rwlock_init((lock), #lock, &__key);			\
} while (0)

For the guard, that expansion is inside the single static constructor
generated by this line in include/linux/spinlock.h:

DEFINE_LOCK_GUARD_1(rwlock_init, rwlock_t, rwlock_init(_T->lock), /* */)

Both guard users in main.c would then get the same key and the same name,
"_T->lock". The two rwlock_init() calls had separate keys before this patch.

The existing nesting seems to form a cycle through the merged class:

session->lock -> priv->lock (write)
    j1939_tp_txtimer()
      j1939_simple_txnext()
        j1939_send_one()
          j1939_ac_fixup()
            j1939_ecu_unmap()

j1939_socks_lock (read) -> sk_session_queue_lock -> session->lock
    j1939_sk_netdev_event_netdown()
      j1939_sk_queue_drop_all()

If a bound socket sends an address claim through a queued session and the
interface later goes down with a J1939 socket still bound, can lockdep print
a false "possible circular locking dependency detected" report and then turn
itself off?

Keeping a plain rwlock_init() for at least one of the locks, together with
context_unsafe(INIT_LIST_HEAD(...)), or assigning separate lockdep classes
would avoid the merge.

The spinlock_init guards in j1939_tp_init() and j1939_sk_init() are used once
per file, so those locks keep their own keys, but they also show up as
"_T->lock" in lockdep output now.

[Severity: Low]
This isn't a functional problem, but should scoped_guard() be used in
j1939_netdev_start() while the function keeps its goto-based error cleanup?

	ret = j1939_can_rx_register(priv);
	if (ret < 0)
		goto out_priv_put;

include/linux/cleanup.h says:

 * expectation is that usage of "goto" and cleanup helpers is never
 * mixed in the same function.

Moving the j1939_socks_lock and j1939_socks initialization into a helper
without goto cleanup, or using plain rwlock_init() with
context_unsafe(INIT_LIST_HEAD(...)), would avoid the mix.

[ ... ]

> diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
> index 53f09bcc8e124..fafa9cd7902c2 100644
> --- a/net/can/j1939/socket.c
> +++ b/net/can/j1939/socket.c

[ ... ]

> @@ -669,7 +669,8 @@ static int j1939_sk_release(struct socket *sock)
>  		j1939_netdev_stop(priv);
>  	}
>  
> -	kfree(jsk->filters);
> +	/* no receive path reaches the socket any more */
> +	context_unsafe(kfree(jsk->filters));

[Severity: Medium]
This is a pre-existing issue, but can a failed re-bind() leak the TX sessions
queued on jsk->sk_session_queue?

On a re-bind, j1939_sk_bind() in net/can/j1939/socket.c first calls
j1939_jsk_del(), which takes the socket off priv->j1939_socks and clears
J1939_SOCK_BOUND. If j1939_local_ecu_get() then fails, for example with
-ENOMEM from the atomic allocation in j1939_ecu_create_locked(), the error
path doesn't touch the queue:

	ret = j1939_local_ecu_get(priv, jsk->addr.src_name, jsk->addr.sa);
	if (ret) {
		j1939_netdev_stop(priv);
		jsk->priv = NULL;
		synchronize_rcu();
		j1939_priv_put(priv);
		goto out_release_sock;
	}

After that, neither cleanup path seems to reach the queued sessions:

  - j1939_sk_release() only drops the queue for bound sockets, inside
    if (jsk->state & J1939_SOCK_BOUND)

  - j1939_sk_netdev_event_netdown() only visits sockets that are on
    priv->j1939_socks

If the interface goes down before the sessions drain, and another socket
keeps priv registered, are the queue references ever dropped? It looks like
the sessions would leak together with their socket, priv and netdev
references.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f%40pengutronix.de
