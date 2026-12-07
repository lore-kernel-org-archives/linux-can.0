Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652357;
	b=L5funRC/CtZTu+aOhga+iIpU1eSSK/91s5vp1aOQ4fIaRuYBZmA8IdrA89kPs/BX565i
	 3TM+mtPEBLZIeXwdRaK6KaFejCRP+xdLRABnTUCq9WFa/C2ZwkRpYB4EX7J2D5PkEVXai
	 vH2gjk/RioQENchx6KkZtMAeERx3bvdxXtSVJIHPTq8aggiMwqTBN0T1BqdgK1JCKaHx+
	 jBUSkO27NFLief4dFXiBXS5v/q8DLsPeNhKvHJa9DagrsOPDpJ0MRm3VpWPuRM+gsy0Ly
	 JxE+84v9qxOhltSMmdgHir3tClBhFTXBY3xi6DT2uZgruAYcnsynSnY9/O6W7zlG60g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KsgDJXGyvN1T5DMZ5rYY5IFjPT9ibJK6oYhYX7Z1TUU=;
	b=ZDeXL78DyFrpHLU3xFMWD8gU6VUKVlXw/OYI6HkJ58MkH96yKqjrp8dTuiNFmeHnGs9e
	 xKWlHj9vz5S9Pc3Tt6TR2ZDdsFc7Nsib+bHgIwtsVtiQZHeix4gSOHFQJ4XZtnd9XFGyc
	 kScywJAWPp8HPJqVd+dNIUvhHHm/Ij9N4atkl4qinH7Ubt4vbgRMt5LVw3JQhlywq6ZgK
	 eNNOV6ZKEenlnABRV7pMoF7GDUkT9hP6AFQ9vsKxMApwAXV9l6Psnvkhn3y9g7M++Ah3x
	 9ghKWsUl6FfUaTcJmeoypqJf/9QbQd7NYljPKZKGNkxpQtzLPuFcbLeH1o9QNzkP+Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPYOlNud;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A76606A33E
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 14:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPYOlNud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23DDF1F0093B;
	Mon,  7 Dec 2026 14:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652357;
	bh=KsgDJXGyvN1T5DMZ5rYY5IFjPT9ibJK6oYhYX7Z1TUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KPYOlNudGOuYAOuztPps7AUTHVZNE6WT2bTQ/TRPweZElg/FBj6kK4JiuXll9uwna
	 kl/a5IhfRKWxkDkUrCD6K6toSMFj/hM2DYYAJavN2jL3x06QgUTgIx4mp7rJa7IfHg
	 MGoaWruMWKMv3VP5ATM1yibAzZggKH9YsfdWDG6cYW8uNVzYgprbxD9AnL8NqByYJc
	 mcKgsPzVEXFZGmdNjaQxDDgYETuiMIa4PvC/JMX952pH2hYZRhjqJoxEOP5km/+REM
	 GdpfOjzclfAPNMiFA8s1SjHsn4wBWJdhCB49rZ0hVm7uWVpeJJUVN9SKrJL0b8TcOh
	 15umpRMML11iw==
Message-ID: <sashiko-outbox-254199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v7 08/24] can: isotp: add N_As timeout
 monitoring for SF/FF/CF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Hartkopp" <socketcan@hartkopp.net>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-8-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
 <20261207-getsockopt-memcg-isotp-v7-8-7f0eff3b5354@hartkopp.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:05:56 +0000
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] can: isotp: duplicated cfecho set and timer cancel in
  isotp_sendmsg()
- [Low] can: isotp: inaccurate FC echo uid-0 rationale in commit message
--

commit 8f445538a481d03c4a8e6e2a36df34e90ad38c79
Author: Oliver Hartkopp <socketcan@hartkopp.net>

can: isotp: add N_As timeout monitoring for SF/FF/CF

This commit adds 1-second N_As local echo timeout monitoring for SF, FF,
and CF transmissions, starts the N_Bs flow control timeout upon FF echo
confirmation, and unifies ISOTP_FC_TIMEOUT and ISOTP_ECHO_TIMEOUT into
ISOTP_TIMEOUT.

> The SF/FF/CF echo tag so->cfecho is set to zero when no local echo is
> pending. The local echo of the FF is now monitored and starts the FC
> timeout (N_Bs). A FC echo with skb uid 0 would restart this FC timeout,
> as it matches the zero tag ("no pending echo"). Set the skb uid for the
> FC, so that its local echo is not mixed up with the SF/FF/CF echo
> frames.

[Severity: Low]
Is the commit message rationale for setting the skb uid in
isotp_send_fc() accurate?

can_rcv(), canfd_rcv(), and canxl_rcv() in net/can/af_can.c all call
can_set_skb_uid(csx) before can_receive(), and can_set_skb_uid() loops
until csx->can_skb_uid is non-zero.  An FC echo therefore cannot reach
isotp_rcv_echo() with uid 0 or match so->cfecho =3D=3D 0.

The follow-up commit "can: isotp: add N_Ar timeout monitoring for FC"
uses this uid for so->fcecho, so can_set_skb_uid(csx) could move there,
or this paragraph could be updated.

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index d327b56333a07..37fc3d9fddc44 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c

[ ... ]

> @@ -1308,12 +1325,8 @@ static int isotp_sendmsg(struct socket *sock, stru=
ct msghdr *msg, size_t size)
>  			/* standard flow control check */
>  			new_state =3D ISOTP_WAIT_FIRST_FC;
> =20
> -			/* start timeout for FC */
> -			hrtimer_sec =3D ISOTP_FC_TIMEOUT;
> -			tx_hrt =3D &so->txtimer;
> -
> -			/* no CF echo tag for isotp_rcv_echo() (FF-mode) */
> -			WRITE_ONCE(so->cfecho, 0);
> +			/* set FF echo tag to start the FC timeout (FF-mode) */
> +			WRITE_ONCE(so->cfecho, csx->can_skb_uid);
>  		}
>  	}

[ ... ]

> @@ -1356,8 +1369,13 @@ static int isotp_sendmsg(struct socket *sock, stru=
ct msghdr *msg, size_t size)
>  			return err;
>  		}
> =20
> -		/* no transmission -> no timeout monitoring */
> -		hrtimer_cancel(tx_hrt);
> +		/* no transmission -> no timeout monitoring. A FC that has
> +		 * been received in the meantime may have armed the other
> +		 * tx timers as well.
> +		 */
> +		hrtimer_cancel(&so->txfrtimer);
> +		hrtimer_cancel(&so->txtimer);
> +		hrtimer_cancel(&so->echotimer);
>  		goto err_out_drop_locked;
>  	}

[Severity: Low]
This isn't a bug, but two small cleanups in isotp_sendmsg() are now
possible:

Now that the standard FF branch also sets so->cfecho to csx->can_skb_uid,
all three frame-type branches perform the same WRITE_ONCE() and could be
collapsed into a single assignment after the if/else block (dropping the
stale CF echo tag comments on the SF and CF broadcast branches).

Similarly, the can_send() error path now matches err_event_drop verbatim
and could jump directly to err_event_drop after logging pr_notice_once().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-getsockopt=
-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net?part=3D8
