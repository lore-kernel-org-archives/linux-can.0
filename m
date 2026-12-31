Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704002;
	b=jdp7FGd+56e597Lf+EXpu4UFoMrwCIvj+9i8qpApqbQ3gnRcKbUdcbOuDYUvATPof37j
	 2+YSqS+HPP9y0jHk2QY17XelxSsFLPqgUwy3rjIhFTBOl1HqTKMyl9ZwcdoZGW3RN6zSB
	 9/ejB5Gwv6mcmAUIJ2Bbchpz45mCQRjXmMsz8YAjqSg7k/iXQnhBg6CO1IhG/VSt9XFXG
	 rFB5Vy8ciIsYQO6lOB2dbGiym0XiAzR8pcFLq9rA+kRShSTGBJDq3ddtgNirAY3sHmOJl
	 RUxqHOkRaCg8o4eVrfn/8GVFMscbAACnimLldodTi1qidfkf3vhCTjUCXMJnCcxa1YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704002;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I0AkOHx4+qjVCzFtswYxGRwCUPHSwX9cgJVdfTr+mHQ=;
	b=s28R7Qk3nIkwqEtIyGwDKAbZljjrHMQe4QAacBNtHZbrxZUhz9Tf+SfzQUHSp+/4IedP
	 fSZtb1UQhkp7CT+ooxpMfAStZhJHQHN2Mw41VuHn7hToLQ771Pr1ko2XArBcCtL/xiNHP
	 BvtooNlcjek8poga88LeqL7osPkiEUz1uonljmRPsuw8lIM2y04hRkkKyTTqkVC3LVCc7
	 OWeLhAB2jWqzajeskIm6AIccMDGmLzCmkzS26Oaax+mr3IopFqmDL/qCIs3//7ehZAEcn
	 JkPm2IF9eNkcF/cRIWLz/PJBtnsw8jqkXzzxmF9McxH+3xZY4nwU321YBOoCfOj5vjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NC2CDxpV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F87C606A686
	for <linux-can@vger.kernel.org>; Thu, 31 Dec 2026 08:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NC2CDxpV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 002B51F000E4;
	Thu, 31 Dec 2026 08:00:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798704002;
	bh=I0AkOHx4+qjVCzFtswYxGRwCUPHSwX9cgJVdfTr+mHQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NC2CDxpV9CYTymtbPtEvEuTnUUR1kmd30JpLlRwEe/eWbFVNHFhc8O+4FIoIXbrlO
	 3Rz3G1OQIjpnSWcGfLqrN9vKGE+W7kynLmsa+36pk1xlIR/XRJ90//xCSdiixnZrNJ
	 SfnSe+a6KNio20829gLN+cqzlfJNMAtk8poTWMChSTEz49Ofsanj9n4KaiWei/q/Tq
	 wgs3DI9ib3ArgQIyF/ri2UFTwQmeoM3FdfKOswlnoEr834/HxzN/hpLN6THPTaUuNz
	 rh4P6YFA+0baNuAwPuYJivFFfJ20QUT1yrQ44QTgiZdkgHKe/CH2U/Lml4xVtGQOT9
	 FMLiPOhZP11Lg==
Message-ID: <sashiko-outbox-293698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 4/4] can: j1939: fix possibility of deadlock in
 j1939_tp_set_rxtimeout()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tetsuo Handa" <penguin-kernel@I-love.SAKURA.ne.jp>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <f62b39df-19a2-4c16-bcfc-9668d74055db@I-love.SAKURA.ne.jp>
References: <0416ef03-7d6c-40bc-9c78-d83b57a9ded7@I-love.SAKURA.ne.jp>
 <f62b39df-19a2-4c16-bcfc-9668d74055db@I-love.SAKURA.ne.jp>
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
Date: Thu, 31 Dec 2026 08:00:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] can: j1939: stale j1939_tp_rxtimer() races with
  j1939_session_cancel()
- [Low] can: j1939: j1939_tp_rxtimer() open-codes
  j1939_tp_set_rxtimeout()
--

commit 05c7cd56682d8b9760ff1ad0492d00c6831d050e
Author: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>

can: j1939: fix possibility of deadlock in j1939_tp_set_rxtimeout()

This commit removes the j1939_session_rxtimer_cancel() call from
j1939_tp_set_rxtimeout() to avoid a deadlock between
active_session_list_lock and rxtimer, and narrows the session->state check =
in
j1939_tp_rxtimer() to match j1939_session_cancel().

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/ac9afcc0-34af-42a=
2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index 9167d87c8437c..842717246e1d1 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -762,7 +762,6 @@ void j1939_tp_schedule_txtimer(struct j1939_session *=
session, int msec)
>  static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
>  					  int msec)
>  {
> -	j1939_session_rxtimer_cancel(session);
>  	spin_lock_bh(&session->timer_lock);
>  	if (!session->rxtimer_has_ref) {
>  		session->rxtimer_has_ref =3D true;

[Severity: Medium]
Can removing j1939_session_rxtimer_cancel() let a stale j1939_tp_rxtimer()
callback race with j1939_session_cancel() and deactivate the session
prematurely?

j1939_tp_txtimer() calls j1939_session_cancel() directly on transmit errors
without cancelling rxtimer first, and j1939_tp_rxtimer() checks
session->state =3D=3D J1939_SESSION_WAITING_ABORT without holding
active_session_list_lock or checking hrtimer_is_queued(&session->rxtimer):

CPU0                          CPU1
j1939_tp_rxtimer()
                              j1939_tp_txtimer()
                                j1939_session_cancel()
                                  j1939_tp_set_rxtimeout()
                                  __j1939_session_cancel()
                                    state =3D J1939_SESSION_WAITING_ABORT
  if (session->state =3D=3D J1939_SESSION_WAITING_ABORT)
    j1939_session_deactivate_activate_next()  <-- premature deactivation

This immediately deactivates the session and activates the next queued
session while the abort frame is still in flight, so the echoed abort frame
can abort the newly activated session.

Because j1939_tp_set_rxtimeout() already re-armed rxtimer,
hrtimer_is_queued() is true at the end of j1939_tp_rxtimer(), leaving the
500 ms timer and a session reference orphaned on a J1939_SESSION_DONE
session (and emitting a duplicate J1939_ERRQUEUE_RX_ABORT on RX sessions).

Inspecting session->state under active_session_list_lock and skipping the
timeout if hrtimer_is_queued(&session->rxtimer) is true under
session->timer_lock would avoid acting on a superseded timer callback.

> @@ -1336,7 +1335,7 @@ static enum hrtimer_restart j1939_tp_rxtimer(struct=
 hrtimer *hrtimer)
>  	} else {
>  		j1939_session_list_lock(session->priv);
>  		if (session->state >=3D J1939_SESSION_ACTIVE &&
> -		    session->state < J1939_SESSION_ACTIVE_MAX) {
> +		    session->state < J1939_SESSION_WAITING_ABORT) {
>  			netdev_alert(priv->ndev, "%s: 0x%p: rx timeout, send abort\n",
>  				     __func__, session);
>  			spin_lock_bh(&session->timer_lock);

[Severity: Low]
Now that j1939_tp_set_rxtimeout() no longer calls
j1939_session_rxtimer_cancel(), can this block call
j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS) instead of
open-coding the timer_lock, rxtimer_has_ref, and hrtimer_start() sequence?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0416ef03-7d6c-40bc-=
9c78-d83b57a9ded7@I-love.SAKURA.ne.jp?part=3D4
