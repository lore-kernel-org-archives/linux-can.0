Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314253;
	b=dZTyfr2vfCM29Ko/l/MwhQNh250XtEX8vy1vN4AT6QiVzZKnzMU4YeOZMR0P8Z7WIIiV
	 u507Y0fzkpPtt6HDJlfHQNNbd1nWaufHOLEyFyOHXNfL6Ru6c+DcWDTN7RK9Hm3mSpWH8
	 A8L+0kYGoVyxRa0u1c69itCXUv3HRwdVkewuCsGUgw2bzTBcv/hHpvw/RkRCxUhjJS/0Y
	 +GTW/ZSHw9Qww3HZNFTTG5BpTpt4bkCQtdnX9vpU22tJL1yB+eXi/90hXXYPmITp3Lt/b
	 f42YGgcjecY9PE6KzB854SAuGOiCCG7q5TMkmuZ6VNCQ60wXsTa5MNEQeZ3+aaaw7YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7mBI+aJA00DBILabCgSC4JqvfHRxNkAbQpuA85sVA7Y=;
	b=Byx441PxM+r+SVc0PWFXJ3IvweWNzkqRpe9ujnKmlUpbOsK+UkMnxEu7BJlKvzb63DJ1
	 jBHQc1sUQ3410dEaCnC0b2VBd11OEzQoglvJLx4gtN6o/4yUsrZuKIQKNurq99wPO07Ei
	 73K4OUX4edd6Oqm4nR61T3H6tiIO4y95vr0S7AtI3+O0WsfIodVA1fBJAilCM6OuiRyvN
	 w2ELzlT57wtrWv712ssR7kuYuIAlZJVzenJ0yHJDtMe42yo/DW35lQHSgRjfMlyhXXT/C
	 8wmnKr3qkxr4ibU8LXW77+VHa9gC4ha+0ihZpOguNSzfVlm53Q4ExOA0h7kNczAQSzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i995atly;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F98606A31D
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 05:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i995atly
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 107C11F00936;
	Tue, 15 Dec 2026 05:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797314253;
	bh=7mBI+aJA00DBILabCgSC4JqvfHRxNkAbQpuA85sVA7Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i995atlyk3C3ObvONmsH3/AjGNu5iDTOkr5sD2LPD78TESYFXFsuqX9qv2pfBnI5j
	 job4o0pEGiLdrADYNNDyG9UfDakSjXAa0b8QkM5DprH5Q4zhz4MruYuel1wG33RvUb
	 U7Mclp2S7Gf24vlH/bcwtPq6Tbm/2j1YeKmY7ECBN/fCcUFyYt2UPF9wdfEALc7LSn
	 EMxQ46wHMrRp85o8PuqhaqEuUr8SZXgAf1U/Xx/Hux+rvuleUWDq8w3gXoPh1ajqmG
	 CuRgxPeXynQ9YkQFCAnWdTgvNYvu34O6FlyRb/r/4tB3yKyPOeG6fPGc45m2AYYcuF
	 umbQb4d0tkvfQ==
Message-ID: <sashiko-outbox-270028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can 3/4] can: j1939: transport: abort a receive session
 on a DPO past the message
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oleksij Rempel" <o.rempel@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>
In-Reply-To: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-3-aff464566204@pengutronix.de>
References: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-0-aff464566204@pengutronix.de>
 <20261215-ore-j1939-rx-fixes-2026-12-13-v1-3-aff464566204@pengutronix.de>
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
Date: Tue, 15 Dec 2026 05:57:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: j1939: abort timer cancel race in j1939_xtp_rx_dpo_one()
--

commit c5f0babfba60939836c5458854e4fa2b68a3470f
Author: Oleksij Rempel <o.rempel@pengutronix.de>

can: j1939: transport: abort a receive session on a DPO past the message

This commit checks the packet offset in j1939_xtp_rx_dpo_one() for
receiving sessions and cancels the session with
J1939_XTP_ABORT_BAD_EDPO_OFFSET when the offset is at or past
session->pkt.total.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index d97124bc78796..a3351e17dab5c 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -1855,6 +1855,7 @@ static void j1939_xtp_rx_dpo_one(struct j1939_sessi=
on *session,
>  				 struct sk_buff *skb)
>  {
>  	const u8 *dat =3D skb->data;
> +	unsigned int dpo;
> =20
>  	if (j1939_session_aborted(session))
>  		return;
> @@ -1864,8 +1865,19 @@ static void j1939_xtp_rx_dpo_one(struct j1939_sess=
ion *session,
> =20
>  	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
> =20
> +	dpo =3D j1939_etp_ctl_to_packet(dat);
> +
> +	/* a receiving session holds no data past its last packet */
> +	if (!session->transmission && dpo >=3D session->pkt.total) {
> +		netdev_warn_once(session->priv->ndev, "%s: 0x%p: DPO offset %u beyond =
%u packets\n",
> +				 __func__, session, dpo, session->pkt.total);
> +		j1939_session_timers_cancel(session);
> +		j1939_session_cancel(session, J1939_XTP_ABORT_BAD_EDPO_OFFSET);
> +		return;
> +	}

[Severity: Medium]
Can calling j1939_session_timers_cancel() before j1939_session_cancel()
cancel a concurrently armed abort rxtimer and wedge the session?

CPU0                                    CPU1
j1939_xtp_rx_dpo_one()
  j1939_session_aborted() -> false
                                        j1939_tp_rxtimer()
                                          j1939_session_list_lock()
                                          hrtimer_start(&session->rxtimer,
                                                        ...)
                                          __j1939_session_cancel()
                                          j1939_session_list_unlock()
  j1939_session_timers_cancel()
    j1939_session_rxtimer_cancel()  <-- cancels abort rxtimer
  j1939_session_cancel()
    /* state is J1939_SESSION_WAITING_ABORT,
       skips re-arming rxtimer */

j1939_xtp_rx_dpo_one() runs without active_session_list_lock, so a
concurrent j1939_tp_rxtimer() can transition session->state to
J1939_SESSION_WAITING_ABORT and arm the abort rxtimer before
j1939_session_timers_cancel() cancels it.

j1939_session_cancel() then sees J1939_SESSION_WAITING_ABORT and skips
re-arming session->rxtimer, leaving the session stuck on
active_session_list with no timeout to clean it up and leaking the
session and its receive skb.

In that same race, j1939_session_cancel() also emits a duplicate
J1939_ERRQUEUE_RX_ABORT notification when !session->sk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-ore-j1939-=
rx-fixes-2026-12-13-v1-0-aff464566204@pengutronix.de?part=3D3
