Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314276;
	b=vCVkzKCEmHM1akRMsmGVPFB++EXcwr6dZcRzEwSxyMsaujnF8AmiLyzb/XT8S0UG4YXT
	 pKUVZralPtM+qOQhpQSkqJpuhzEYuvYv5vEJPYO//F6wfHBUD07DfSLrutb1Stw9zHObZ
	 LIsTS1D+1r7j/tg8IwV9351DvT6fDTCX7yd3KWzYQq5esBCHWb0rV73iiZ1tZyCz3VtfM
	 seqe3aushyuWAcSiBlbnP6ZVqAU3VQQkDKtZUbcQMGtlLkS5xT+rFBORxem5mCrPe7mpj
	 A2YDuNsbSFm16ShbNWt/cdvUjDNQufI3LM8BBTaNKGJyDlcnquG0XgpopXqG088e6YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XKr66vLVkmnbEJlN2e9bjUPnlbz4tv7q6pjH3QAoQ4k=;
	b=HI6FIWAo3ltJCtOJ6yNH/w5SGdaBUmULxh7RHvxbwJaKuC0AnuNePnuCDPi1+t0e7fyv
	 05DHIStKXOXn5gyeytj0MMbcL4Nsc5Z/zMPfsCDOs9GgnG2ui9u1LuM47AeqeWg+MowtR
	 vyGiRvj1HW3/22XOqE+8on8Jk1clNhkE7/SYLJgHNyqKUEwiQcIh8BJL/6uqMm+T+QWeO
	 kEl8cPNlwD8d4UcHkRgMc1V4g3s/JVTsWd3+VsIkPkJk+3bqpWDjeTxyxwb0gTU9R+qPk
	 TrzvX3TzVFDEReHCgdpmGEk8OE5Sw1a1lwnfYU7QMVnDooXtNo+3EMs4f+hXgV8LMSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/kA89Rx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3331606A31D
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 05:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/kA89Rx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F44B1F00936;
	Tue, 15 Dec 2026 05:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797314275;
	bh=XKr66vLVkmnbEJlN2e9bjUPnlbz4tv7q6pjH3QAoQ4k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d/kA89RxDC/bAssSXFWCvPkQDsycvxQ+izigmDC0uyGRzGOHaC/1rEvSbLCJYy2Fw
	 Dcn6aQE/r3wWVr4AvlLH17kT7+XDI9Do/uvJIbAQ70LsDdYVB35Ih5MU3iFtUmxvfZ
	 wD4WAaYpH7N4MF6fCdjJHM7tzRA7G+uWxZiw+QV71GqsOxygqH61ILW2/0Ph1yxiRU
	 7d0alLxqjjh5lfWTv5rvUQl3A3wEZwxtHIEbc44XhDYlM4VUV0jcsY03+OR2nfosLq
	 xrOs7zSzaivfS2lNeYYbi0yRbQ6iZR74rXy40KgWjruHAPQ279vyLpZFm09zu+qX5l
	 KqaXZdUiKZWpQ==
Message-ID: <sashiko-outbox-270030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can 4/4] can: j1939: transport: honour the packet count
 of an ETP DPO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oleksij Rempel" <o.rempel@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>
In-Reply-To: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-4-aff464566204@pengutronix.de>
References: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-0-aff464566204@pengutronix.de>
 <20261215-ore-j1939-rx-fixes-2026-12-13-v1-4-aff464566204@pengutronix.de>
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
Date: Tue, 15 Dec 2026 05:57:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] can: j1939: j1939_xtp_rx_dpo_one() computes block end from
  pkt.dpo
- [Medium] can: j1939: lockless race on pkt.last in
  j1939_xtp_rx_dpo_one()
--

commit 752e1f907d2dcf219a38128e329b0f67e1e61cc9
Author: Oleksij Rempel <o.rempel@pengutronix.de>

can: j1939: transport: honour the packet count of an ETP DPO

This commit updates j1939_xtp_rx_dpo_one() to lower session->pkt.last to
session->pkt.dpo + dat[1] on receive sessions when an ETP.CM_DPO announces
fewer packets than the current CTS block.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index a3351e17dab5c..400701dad2cfc 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -1879,6 +1879,15 @@ static void j1939_xtp_rx_dpo_one(struct j1939_sess=
ion *session,
>  	/* transmitted without problems */
>  	session->pkt.dpo =3D dpo;
>  	session->last_cmd =3D dat[0];
> +
> +	/* The originator may send fewer packets than the CTS allowed. The
> +	 * DPO announces how many follow; end the block there, so the next
> +	 * CTS is sent after them instead of waiting for packets that will
> +	 * not come (ISO 11783-3:2014, 5.11.4.1, NOTE 4).
> +	 */
> +	if (!session->transmission && dat[1] &&
> +	    session->pkt.dpo + dat[1] < session->pkt.last)
> +		session->pkt.last =3D session->pkt.dpo + dat[1];

[Severity: High]
Should the shortened block end be anchored to session->pkt.tx_acked rather
than session->pkt.dpo?

j1939_xtp_rx_cts_one() sets session->pkt.last from session->pkt.tx_acked,
while ISO 11783-3 allows any dpo <=3D session->pkt.tx_acked whose ETP.DT
sequence numbers fit in 1..255.  With j1939_tp_block =3D 16 on block 2
(tx_acked =3D 16, last =3D 32), ETP.CM_DPO(count=3D16, dpo=3D0) lowers last=
 to 16.

Because session->pkt.last is then <=3D session->pkt.rx, j1939_xtp_rx_dat_on=
e()
triggers a mid-block ETP.CM_CTS via j1939_xtp_txnext_receiver().  Once that
looped-back CTS sets session->last_cmd to J1939_ETP_CMD_CTS, the next
in-flight ETP.DT aborts the session with J1939_XTP_ABORT_FAULT.

Computing the end as session->pkt.tx_acked + dat[1] and ensuring it stays
greater than session->pkt.rx avoids this regression.

[Severity: Medium]
Is this lockless read-modify-write of session->pkt.last safe against
concurrent RX and timer handlers?

j1939_session_get_by_addr() releases active_session_list_lock before
returning, and struct j1939_session has no lock protecting session->pkt.las=
t.
On vcan or non-IFF_ECHO interfaces, a looped-back CTS and a peer DPO can run
in NET_RX_SOFTIRQ on different CPUs:

CPU0 (peer DPO)                   CPU1 (looped-back CTS)
j1939_xtp_rx_dpo_one()            j1939_xtp_rx_cts_one()
                                    pkt.last =3D pkt.tx_acked + dat[1]
                                    if (pkt.last > pkt.total)
  if (pkt.dpo + dat[1] < pkt.last)
    pkt.last =3D pkt.dpo + dat[1]
                                      pkt.last =3D pkt.total  <-- overwrites

This loses the DPO block shortening and causes a T1 rxtimeout abort.  The
update also races with unlocked reads of session->pkt.last in
j1939_xtp_txnext_receiver() (HRTIMER_SOFTIRQ) and j1939_xtp_rx_dat_one().

In addition, reading session->pkt.dpo twice instead of using the local dpo
variable allows a concurrent DPO update between the comparison and assignme=
nt
to store a value larger than the previous session->pkt.last.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-ore-j1939-=
rx-fixes-2026-12-13-v1-0-aff464566204@pengutronix.de?part=3D4
