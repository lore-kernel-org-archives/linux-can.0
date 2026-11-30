Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036478;
	b=J+3wDcOZ14dOsZ0Ch0NuOY1YB63FKAo4yr+CO0uBoT4PQTRJj0NFRK4p/n7rrblGR7l/
	 ce0AH555TAGWu/OfNSRESHB5wtm4aL/MPGXsp68tm2rQmE/mar0D3f6tQI1nYoH1ES+NW
	 HtUD9amo9aloxZjoPVBGCGCnZcTf/BO8WADAdH9JNFmkLCdXyg1IcZVQwKKu6yP9ds2uZ
	 mGv8KD54O1l+2LmpPdUG3Owyp7WY0GlMLIWywPEiEBrpoYRg5yKusS4twlmG35kwgS64s
	 tIrb30x5tr2XWMf9CwktLrJf104H82VzFhfyyF1Zdiz7aELgGvBSOxuaizNVwAjyxVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=XtFg0qmWHk+X8As9K7BK80ZbfzRARXFDYSwdL8MiRlI=;
	b=Sw+edl/UmXN6CR73Zc6TFtXgw9RrtM79tKskPAo7WWk5r5RrlW7ouMpqRnz/nlpr9DlW
	 29z9bWFUflXf45D0Flgb0a1g1qGk+JhX00U9lcY8f/SlqRZnjuE7qkyVcdRD3tTyXG4L0
	 twt5frJ5mc0eFzJSlIaA22xgv2NFFf+d00OuJQ0x5A/52uYX75fnGjGffJRWodqR5Svyx
	 Q4kTEBYTQkdDEoLetNORcKjD2OKNKsWg8a2MQ6afNf108iym2UeO7EMdMTstO4au7vujI
	 NwFDLdxcGUYXSQat7/F3mo55aWAKkXbMzxlGsfsoua1GNpQTSjgNf4Z4OUAyUVHDYXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="KicpG/pl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB51606A33C
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 11:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB51606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=KicpG/pl
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so12973142a12.0
        for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 03:01:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796036470; cv=none;
        d=google.com; s=arc-20260327;
        b=FY6RLiQ30c1xYZcN5XRAc0lUM8G2Fchd6z5pHSsod9SGQXTHd5OgEwyP8na0lBqGWp
         hNwfqEU1l7C2LTuKDOGmgCh8PHNeV2ZfVFC5gzbqThVvdTrNg9dZ4uSfeAZkIiAoBeLc
         OV2X6q2mqQoMytA4QPla+SyUta7LIi0VCQ067DbAhFIMtL0GdDYtfqvnRw+5EvYQqO0n
         dlWm2Mb3yCTYMrajiROLAyq/ezsCwJINE1ZwrQODCGjAv87JwHlVWqGs4dDVxrB+ZObH
         r9frBVd+tSgOYLYA5GOchCDReQNQ71NKxix8XO5uN2k2J/eK+eq2mVb1jqycDxCej9oW
         iy+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XtFg0qmWHk+X8As9K7BK80ZbfzRARXFDYSwdL8MiRlI=;
        fh=EYppPWqt0ve+8FrjsPNSlr404kKNTZB/OLr5frGKqEQ=;
        b=Cg3OiJUDjW2WOA7CHLJC5zAXYsTqKIkU8+Jk/kus6QAaav/7oStgaqYPz3+MwFkkmV
         hUHqDsL1gRyvJqgpWcfx0UYCpqZubGg1zYVA9FF2YAkBQd+BTAv5uHZ/hjY1kaps4eEP
         q1T8ikTuPrGewN0CiGpL8uvFECkTe9WksbgfzjDhvpxgqLZV1aAt7BzX/YIph1c0hXOH
         g/WIknO6yY+FkzD2BqK3clMg0qJVz2byIVPj1toOrFgaRfMUiX+9W/JUz6Rlwv+4GtOq
         jRhT78riaTUyPq3KjP7yQSRQJUC5nYo3dhsFEFa8cGEop/21cODBmEJ3H/Ow6VZKCDc6
         bmnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796036470; x=1796641270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XtFg0qmWHk+X8As9K7BK80ZbfzRARXFDYSwdL8MiRlI=;
        b=KicpG/plHjmVVoN7EMaRPuIj/Gvs2RKjl+p78ytDfZiJO33daenNKP2Cy4VDUcO3Kf
         4cFU1rAPLvvXewopLfB3ZOQNxU1iOK6CKZ1+IEJqzc/Hrh8ma682BTFSuwcwaUTHTdE6
         MpOz8uQOcxCJHvQUDDLf2lQfCns9rJ2cqaptQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036470; x=1796641270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XtFg0qmWHk+X8As9K7BK80ZbfzRARXFDYSwdL8MiRlI=;
        b=YqK8Bh3jZhekis4ao6S1CDSAdBZHeJ5Qmqk1e5C5yLhnAc8YkjQa1Tvl6MJgbSScSs
         nSJFBbsgMmN907advim5eivxIDSZP0TJRpIPuNzluJEFgpULiFeHD3BQw0AAvS4tOiKT
         kk3CS2fZHS3Ig0eERke+SqxXmes8/6s83hcSUgB/xJk/odoGFADThRltFcwBievZ2O/Q
         2V78UPPJNLFsBRsIHn1rWd7lAOoXNqzNFKGrP9h65PuBnJj5wm0DjL/hbRflXR6N7iPI
         93o8NkUDgF462mQSvNRXFViPzssilMVC+3YsFzcFcz8WVU/ZyhhEtUNRCulMuzbzzZwD
         v9hg==
X-Gm-Message-State: APuU4Z/s5E2gITA+dh3VVHcvTLRjRi7N2cCW9tzUiTvctdTSxJ9uausl
	ep9NW4KCKyDPd2MyWmyqoK8DCIDKw2FQF1smwAQGzF4fmvDrWFBScCeVLLwDGwTuYQ7pp62XCyN
	dopfhkg+yM80T700sg56DBfC7xxy16AyzuqEdj25rYA==
X-Gm-Gg: AZFdTZfLIWT0PkRYK3aL1C7/YNJHXWRDrULcGh5fDaOMdh12IUCHwdDIazwBzz+urAE
	y7TizUTd3jdMVXegJW42lvBCQ3Km5BNauC0AoiaKus53zt9RKh9+gNNaCj9b7HKNRy1Cdxdn9SP
	du0x/pQ6srfvmpwBOR6UyQooQu/qBHLCbqF2NnmfXvKnHtbL/SxfzPzXWpBDxu4zUg3lJBo2PpC
	02voP8O4n4g4+XoqtXlEybM6bCMXXJknXtwyg5VUXuF67bp74Pcz0Og+9ng2zfmwrLaCdPndHRo
	q4MVgqyjoBJTA31qVilyPMLqBJTabbbE2P/oLdqTyHyXfDzEmnuCXF7vnwccvMAYYbKNhEryZ6B
	sGxNXRQqz7/XvuV+VWsGJc89JT3FyAjm+anll+AUwvt4oERiRhes6MQ+F3CFxxPMCQBtMWHkjNo
	aJgN8fg4LfAmDrKBILsZnTs1gGh7hSx6E3HxwP6MBOyb9S5PFM/e6uO/s=
X-Received: by 2002:a05:6402:795:b0:6b8:b0d6:53e4 with SMTP id
 4fb4d7f45d1cf-6ba37d3e0e2mr16913944a12.3.1796036469059; Mon, 30 Nov 2026
 03:01:09 -0800 (PST)
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130033422.2143435-1-piyus@iiitd.ac.in> <20261130033422.2143435-3-piyus@iiitd.ac.in>
 <sashiko-outbox-240339@kernel.org>
In-Reply-To: <sashiko-outbox-240339@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Mon, 30 Nov 2026 16:30:55 +0530
X-Gm-Features: Aa3M54rPZg7eS9ciK8Hg92LBM7pVdmFmzadJmcqjfHqRJuf6DdeaMWSEIOBOZsI
Message-ID: <CADq=QSwGCYq+B7XTG_F1Ne3RCFbaEKLznAc5c17nhxdeNBQT6Q@mail.gmail.com>
Subject: Re: [PATCH net v4 2/2] can: j1939: reject an out-of-range data packet offset
To: sashiko-reviews@lists.linux.dev
Cc: linux-can@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Oliver Hartkopp <socketcan@hartkopp.net>, Vincent Mailhol <mailhol@kernel.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

Thanks for the review! We tried to fix these issues in another
version: https://lore.kernel.org/all/20261130105233.2512536-1-piyus@iiitd.a=
c.in/

Best,
Piyus Kedia
Kapil Vaswani

On Mon, Nov 30, 2026 at 9:21=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] can: j1939: session and netdev leak in j1939_xtp_rx_dat_one()
>   after bad DPO
> - [Medium] can: j1939: j1939_xtp_rx_dpo_one() processes DPO on
>   WAITING_ABORT session
> - [Medium] can: j1939: TOCTOU race on was_dying in
>   j1939_xtp_rx_dpo_one() leaks session
> - [Medium] can: j1939: wrong abort code used for bad DPO in
>   j1939_xtp_rx_dpo_one()
> --
>
> commit 133f5c5fbbb6cfa752a4d3f573aecb398ca549b9
> Author: Piyus Kedia <piyus@iiitd.ac.in>
>
> can: j1939: reject an out-of-range data packet offset
>
> This commit validates the ETP data packet offset against
> session->pkt.total in j1939_xtp_rx_dpo_one(), ignores EOMA frames on
> cancelled sessions, and fetches the completed receive skb from offset 0.
>
> > diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> > index fa30273df3263..187a7e6849eb6 100644
> > --- a/net/can/j1939/transport.c
> > +++ b/net/can/j1939/transport.c
>
> [ ... ]
>
> > @@ -1831,14 +1846,36 @@ static void j1939_xtp_rx_dpo_one(struct j1939_s=
ession *session,
> >                                struct sk_buff *skb)
> >  {
> >       const u8 *dat =3D skb->data;
> > +     unsigned int dpo;
> >
> >       if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
> >               return;
> >
> >       netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
> >
> > +     dpo =3D j1939_etp_ctl_to_packet(dat);
> > +     if (dpo >=3D session->pkt.total) {
> > +             bool was_dying =3D session->state >=3D J1939_SESSION_WAIT=
ING_ABORT;
> > +
> > +             netdev_info(session->priv->ndev,
> > +                         "%s: 0x%p: data packet offset %u is not below=
 the %u packet(s) of this session\n",
> > +                         __func__, session, dpo, session->pkt.total);
> > +             j1939_session_timers_cancel(session);
>
> [Severity: Medium]
> Can reading session->state into was_dying before cancelling the timers ra=
ce
> with j1939_tp_rxtimer() and leak the session?
>
> CPU0                                  CPU1
> j1939_xtp_rx_dpo_one()
>   was_dying =3D session->state >=3D ...
>     (false)
>   netdev_info(...)
>                                       j1939_tp_rxtimer()
>                                         j1939_session_list_lock()
>                                         hrtimer_start(&session->rxtimer, =
...)
>                                         __j1939_session_cancel()
>                                           session->state =3D
>                                             J1939_SESSION_WAITING_ABORT
>                                         j1939_session_list_unlock()
>   j1939_session_timers_cancel()
>   j1939_session_cancel() (no-op)
>   if (was_dying) (false)              <-- session stranded with no timers
>
> j1939_session_timers_cancel() cancels the abort rxtimer started by CPU1,
> j1939_session_cancel() sees J1939_SESSION_WAITING_ABORT and does not
> restart it, and was_dying is stale so
> j1939_session_deactivate_activate_next() is skipped, leaving the session =
on
> active_session_list with its skb and netdev references held forever.
>
> > +             j1939_session_cancel(session, J1939_XTP_ABORT_FAULT);
>
> [Severity: Medium]
> Should this pass J1939_XTP_ABORT_BAD_EDPO_OFFSET instead of
> J1939_XTP_ABORT_FAULT?
>
> transport.c defines J1939_XTP_ABORT_BAD_EDPO_OFFSET (reason 12, mapped to
> EPROTO) specifically for a bad EDPO offset, whereas J1939_XTP_ABORT_FAULT
> sends SAE J1939-21 abort reason 5 (retransmit limit reached) on the bus a=
nd
> reports ENOTRECOVERABLE to local sockets.
>
> > +             if (was_dying)
> > +                     /* j1939_session_cancel() is a no-op once the sta=
te is
> > +                      * WAITING_ABORT, so it does not restart the time=
out
> > +                      * cancelled just above.  Deactivate instead, as
> > +                      * j1939_xtp_rx_rts_session_active() does, or the=
 session
> > +                      * stays on the active list with no timers and ho=
lds its
> > +                      * skb and netdev references for good.
> > +                      */
> > +                     j1939_session_deactivate_activate_next(session);
> > +             return;
> > +     }
>
> [Severity: High]
> Does rejecting an out-of-range DPO still leak the session and its netdev
> reference when the ETP.DT data packet that follows it arrives?
>
> In ETP, the sender transmits ETP.DT frames right after ETP.CM_DPO without
> waiting for an acknowledgment.  When the first out-of-range DPO is reject=
ed
> here, session->state becomes J1939_SESSION_WAITING_ABORT with a 500 ms
> abort rxtimer and session->last_cmd remains at RTS or CTS.  When the
> following ETP.DT frame reaches j1939_xtp_rx_dat_one(), the last_cmd check
> fails and jumps to out_session_cancel:
>
> net/can/j1939/transport.c:j1939_xtp_rx_dat_one() {
>         ...
>  out_session_cancel:
>         kfree_skb(se_skb);
>         j1939_session_timers_cancel(session);
>         j1939_session_cancel(session, abort);
>         j1939_session_put(session);
> }
>
> j1939_session_timers_cancel() cancels the 500 ms abort rxtimer and
> j1939_session_cancel() is a no-op because session->state is already
> J1939_SESSION_WAITING_ABORT, stranding the session on active_session_list
> with no timers and leaking its queued skb and netdev reference.  Also, if=
 a
> prior block had left session->last_cmd at 0xff, j1939_xtp_rx_dat_one() do=
es
> not check for J1939_SESSION_WAITING_ABORT and continues copying ETP.DT
> payload into the previous DPO window and rearming txtimer on the cancelle=
d
> session.
>
> > +
> >       /* transmitted without problems */
> > -     session->pkt.dpo =3D j1939_etp_ctl_to_packet(skb->data);
> > +     session->pkt.dpo =3D dpo;
> >       session->last_cmd =3D dat[0];
> >       j1939_tp_set_rxtimeout(session, 750);
>
> [Severity: Medium]
> Does j1939_xtp_rx_dpo_one() still accept in-range DPOs and queue duplicat=
e
> abort notifications when session->state is already
> J1939_SESSION_WAITING_ABORT?
>
> Because session->state >=3D J1939_SESSION_WAITING_ABORT is only checked
> inside the dpo >=3D session->pkt.total branch, an in-range DPO on a cance=
lled
> session still updates session->pkt.dpo and session->last_cmd, resets
> rxtimer to 750 ms, queues J1939_ERRQUEUE_RX_DPO after
> J1939_ERRQUEUE_RX_ABORT, and lets subsequent ETP.DT frames write into the
> session skb and schedule txtimer.  Even when dpo >=3D session->pkt.total =
on
> an already-cancelled session, calling j1939_session_cancel() still reache=
s
> j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_ABORT) outside the state gua=
rd
> and queues a duplicate RX_ABORT on the socket error queue.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130033422.21=
43435-1-piyus@iiitd.ac.in?part=3D2
