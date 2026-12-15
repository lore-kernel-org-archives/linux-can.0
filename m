Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314624;
	b=Ji1cbjAT4XJRmlZHdhU5QGIT76peKFsXxh/7lV/SJRomsmIxHYisFyxFQW0zHGA4beJl
	 g0mC1tRAJwX+FSzDv4rY7wl8Jhh1bTUIXl8dseKu4hWPC9YVTlKjyKbZGfeEmLkd2rNcX
	 dv8QGaNhz2xFabkmmtuHyqA7SwzP8hKSbyqW6IhH+W246/snP61LXVgVpFEMP/F8/g6B2
	 s1V+w0z/N6ULTRmi87zOW4ZZ9vRu2cGS25S2M3uD91kVL1XBkCaFmDH+NBfJX68m9x+sB
	 wEUvKAVbNIqHRnZrR0GQUdOuwDPGTfbATx1IG+suIVKFZVOmiTZOlQN7ZGjLFiwApdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314624;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=75MfpBxf6RpJGvMedtZMhKEaMWFiKvAEFcxoPekGd2Y=;
	b=CPLJo3LUfA8+3II7U/p9fYWHr/RX9btblXP6Ivg+6dmq13g3zDKwdbszXsc6ObDVRvRO
	 Ky8lYb7P869D/Ic+yi0t2mk4LCXC6Qs4u6VjqoI5Fgk4Gl6nCHlsw3FhbG82kJllL8GbV
	 Cz0oglGqIlSeDHr6KgI1IpZYsbCEbjU7a+MUdU+o0hXvKY5EbhFAhFzq93hGeIkp+drpk
	 d3gm4TIGAtVpCkHGpGjPXjiyc2nV81K9IwShoSAXtDB4Rz7vlL/g8E5GkxN2+BFGa8W1Q
	 pbNhuPxoNa0eV3iHDwts1ahTCD/NhagnUAP3JvEUoYVSgn1S7ww4Fu6G5SyLWum1Aag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrKSUbKT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229DF606A31D
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 06:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrKSUbKT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 706141F01567;
	Tue, 15 Dec 2026 06:03:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797314623;
	bh=75MfpBxf6RpJGvMedtZMhKEaMWFiKvAEFcxoPekGd2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BrKSUbKTqH2tSPSJWbSMM/yxMj7BpDcKL/ZGYOX6sFbv8Uq2UOODGUQfbBlXIMiXm
	 Xw7sgpJvdGn9vVbX6nINra5Edpr4EQfv9ZQtwfnmvfQNCEXbCH3cSWs/3tm5B36ovP
	 Ul6zHj+s3y78v9LymAJpyOCLsxXxEeMB/hFwP7F/eQ1t7Yiio2nq0p0snaBBTrxtfp
	 MlQDEg7jqT4NR66UQToQ2NLaQtKdCkLYNRsG5OxcTVtei/zViTlvoJJ0VYxsiyLJ10
	 qkZBEJrFwPdYLxeLoTcdq8NJnhlg+nknIvqJ8kPD/gap5+VcvWmizGz2gQ9NC4yoVE
	 V/hAi/jA2ge+w==
Message-ID: <sashiko-outbox-270031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can 2/4] can: j1939: transport: ignore frames for an
 aborted session
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oleksij Rempel" <o.rempel@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>
In-Reply-To: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-2-aff464566204@pengutronix.de>
References: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-0-aff464566204@pengutronix.de>
 <20261215-ore-j1939-rx-fixes-2026-12-13-v1-2-aff464566204@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 06:03:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] can: j1939: unlocked session->state read and TOCTOU in
  j1939_session_aborted()
- [Medium] can: j1939: j1939_session_aborted() misses J1939_SESSION_DONE
  state
--

commit 0148df48ee582ba5a0a49c41da752dbc47d6cad3
Author: Oleksij Rempel <o.rempel@pengutronix.de>

can: j1939: transport: ignore frames for an aborted session

This patch adds a j1939_session_aborted() check at the start of the
EOMA, CTS, DPO, and DT RX handlers so frames arriving while a session is
in J1939_SESSION_WAITING_ABORT are ignored.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fc9316a16f98c..d97124bc78796 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -319,6 +319,12 @@ void j1939_session_timers_cancel(struct j1939_sessio=
n *session)
>  	j1939_session_rxtimer_cancel(session);
>  }
> =20
> +/* True while the session waits for its abort timer to expire. */
> +static bool j1939_session_aborted(const struct j1939_session *session)
> +{
> +	return session->state =3D=3D J1939_SESSION_WAITING_ABORT;
> +}
> +
>  static inline bool j1939_cb_is_broadcast(const struct j1939_sk_buff_cb *=
skcb)
>  {
>  	return (!skcb->addr.dst_name && (skcb->addr.da =3D=3D 0xff));

[Severity: Medium]
Does j1939_session_aborted() race with concurrent writes to
session->state?

All post-activation writes to session->state (in
__j1939_session_cancel() and j1939_session_deactivate_locked()) hold
priv->active_session_list_lock, whereas the RX handlers call
j1939_session_aborted() after j1939_session_get_by_addr() has released
that lock.  The plain unlocked read is a data race against concurrent
state changes, and it leaves a TOCTOU window between the check and
timer cancellation or completion:

CPU0                          CPU1
j1939_xtp_rx_cts_one()
  j1939_session_aborted()
    -> false
                              j1939_tp_rxtimer()
                                j1939_session_cancel()
                                  lock(&priv->active_session_list_lock)
                                  j1939_tp_set_rxtimeout(..., 500)
                                  session->state =3D J1939_SESSION_WAITING_=
ABORT
                                  unlock(&priv->active_session_list_lock)
  out_session_cancel:
    j1939_session_timers_cancel()  <-- cancels abort timer
    j1939_session_cancel()         <-- already aborted, skips re-arm

When CPU0 loses this race, the session stays stranded on
priv->active_session_list without an abort timer, reproducing the bug
this patch fixes.  On the normal path in j1939_xtp_rx_eoma_one() or
j1939_xtp_rx_dat_one(), CPU0 can also deliver an aborted session's
message to userspace.

[Severity: Medium]
Should j1939_session_aborted() also catch J1939_SESSION_DONE (for
example, by checking session->state !=3D J1939_SESSION_ACTIVE)?

After j1939_session_get_by_addr() drops priv->active_session_list_lock,
another CPU can deactivate the session (such as on abort timer expiry
in j1939_tp_rxtimer() or teardown in j1939_cancel_active_session()),
setting session->state to J1939_SESSION_DONE in
j1939_session_deactivate_locked().

Because j1939_session_aborted() only checks for
J1939_SESSION_WAITING_ABORT, it returns false once the session is
J1939_SESSION_DONE.  j1939_xtp_rx_eoma_one() can then still call
j1939_session_completed() and deliver the payload to userspace via
j1939_sk_recv(), and the other RX handlers can re-arm timers on the
deactivated session.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-ore-j1939-=
rx-fixes-2026-12-13-v1-0-aff464566204@pengutronix.de?part=3D2
