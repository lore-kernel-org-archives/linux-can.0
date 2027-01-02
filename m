Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798886758;
	b=qMfX4MHIzioxylMvgU/dwcz3DfgLn5av2ahTqwG92TRQSSxruzhHU9vx6lqvyPU8o4Tw
	 TqilcjabMlZZZCaOipTAAVzrD3kgaCjjxp7Q/5aNM5cx9RAIW85x59pjMG+bQqXVE69id
	 xPH8JQVZ790+oGOGhG6tjn3SySqr1XwbznlkH9jMINkSstB2NHU1ZiFnEdZiwbTmmICe7
	 XU6+KBs5g8XctU7Cv0OMR4877NXdlF+KYzsgMM2f5oxODbcb+8GdpbdhZyJtGHpyCtFis
	 diwbY0MhWLHyG2M8aietp+l9G7MNYxOFO5n/abGmajxj8zgf/RHY+hG7BtHykglzKYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ducebo0F15cUARJ0BY6UO0sSZQeq/9XV6JBtg8r6ojk=;
	b=bP5XtMhQLu1qt7T9aHMqr5wmChnGvQr1zcHwq0Wg31ZitdFvZT32gfFujOB9q32+uWDe
	 gcKCaaYbwmQAsHLIVo6PSW3L+kd+NY2G7VJaDgY0+2rFO/Rlqk4Fiv2Ri7w72WD+27PqF
	 29N5XgkuRkPoHNkBMmuZY5MYjMgwpJOUQJHlo6HEer1hbac/Jp+auptNOpTNdMSKvRgDZ
	 xB34z9NqN1UPhT3rdXcVin5hRSUNa8wQTBn7GyVxtzNZIItyloLDLiBrGpT8m8eXlhEqO
	 cbQbwqPTzsmoqbys5wERNuGQ3MfmkK3nB/Guk+Q/lz5BU/buq5QiRORStKnDzrSSlfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="XfH2Y/FO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4709C606A31F;
	Sat,  2 Jan 2027 10:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4709C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XfH2Y/FO
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8BEFD20185E;
	Sat, 02 Jan 2027 11:45:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798886755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ducebo0F15cUARJ0BY6UO0sSZQeq/9XV6JBtg8r6ojk=;
	b=XfH2Y/FOH4b4Ug1b8nNKzGefue7QX9QPT9TT+qiU77NGQyz0F9L3Bm88e/iXKx8gQdEENC
	/IOvi68ZzFyOrCqj59WdZ03lk8/qSj30dbPdMPXfhwLtMmNqWs2Lvp2it6DLqeNYHA2BRR
	zsiPnT686igiIY9D+gb3K1OGrc2yBVdwA2TbbAslqKinNri/lhywGeAw4XIuy7Yd1BsiQC
	R8pNS5e9130yuf4eKgVxypc5ncFuukWgrhtQM8NMC1xcHi+5WvGPJwuGSN2D/huecq8nJD
	XyTHY4RHvPZa+egy5tsG4NnvHmOIqVKyThMT8kq9Zh2nbsaJgTQqJzIrEIAaWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798886755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ducebo0F15cUARJ0BY6UO0sSZQeq/9XV6JBtg8r6ojk=;
	b=VHgaRaQZ6bD4zStVa/OXL4sMucYQlDslS6TPORBwsFVKhP0uBQnbpdpk1xmVIHgZHNJEzD
	WyHavhBEY54rx25BJbl1b8X1j7ISXAOz8/OSexKDyaOSGfrxAxq7PBw52x8xHmg7aJhgwB
	qAh9CMhKbF74NNvcJTf7zjfaLNkVqxNOoKpG7oAUGFi0RBIasjLBqzVzRWUe1lM2k8rjPw
	xX6iADTzIgm+p7Lj8E7v7uFql4KTjmDWwRux4XceXWr0kKTkgQFLBiAwZG+xBoFp/J0l6k
	2+upbiIcFAOa6SqnsDUx79h72rt2RorolbPJsV4mJjUyw1ikopuIkin+ZfOUyA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798886755; a=rsa-sha256;
	cv=none;
	b=BrZa6tKJXsmcnJ+J7N2btKXYtcpdB4nXJvc+7YFjE/ZApKWjYmzMToioQaNMtcHxZPWenM
	7RhvwHKqz2evJ1Kzp48TPisTJPfmaj9suTMp+mQkwD+iYOoWsAfvBSgCgrpSxm4wMvwQYB
	snLpKMG2ivKAY46ibv5s3JQxEycXyNyfgHeZUBlLa3pAjLmlD2t3UbdNidTNGwAGEjCfks
	teKVEv9FMQG6UFI8hFMF6AVMhpD6ygU+YLAlL/U/PyfWfmv31Az6a55M7nvFKT+00Xt1P1
	5dZbVUpqFSv94K6eiuAQF67jrzP3MgIpvugplPNafAjIF37+F/03IigRKSkblg==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 6E7461BFA4F; Sat, 02 Jan 2027 11:45:55 +0100 (CET)
Date: Sat, 2 Jan 2027 11:45:55 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Robin van der Gracht <robin@protonic.nl>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>, kernel@pengutronix.de,
	linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
	Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Subject: Re: [BUG] can: j1939: transport: deadlock calling hrtimer_cancel()
 under active_session_list_lock
Message-ID: <azjVYwN7ra0ClJW0@pengutronix.de>
References: <179785910097.243262.2512479665176790359@whu.edu.cn>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179785910097.243262.2512479665176790359@whu.edu.cn>

On Mon, Dec 21, 2026 at 09:18:20PM +0800, Keqin Zhang wrote:
> Hi,
>
> During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I found a
> deadlock in the CAN J1939 transport layer when j1939_session_cancel()
> calls hrtimer_cancel(&session->rxtimer) while holding
> priv->active_session_list_lock.
>
> I am sending this as a bug report rather than a patch because simply
> dropping priv->active_session_list_lock around hrtimer_cancel() when
> hrtimer_try_to_cancel() returns -1 races with j1939_tp_rxtimer() (or a
> concurrent j1939_session_cancel()) re-arming the abort timer and can
> leave the session stuck in J1939_SESSION_WAITING_ABORT without an
> active timer.
>
> 1. Deadlock in j1939_session_cancel()
> -------------------------------------
> In net/can/j1939/transport.c:1161, j1939_session_cancel() acquires
> priv->active_session_list_lock via j1939_session_list_lock() (line 1164)
> and calls j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS)
> at line 1168:
>
>   Path A (session cancel holding active_session_list_lock):
>     j1939_session_cancel()       (net/can/j1939/transport.c:1161)
>       -> j1939_session_list_lock(session->priv) (transport.c:1164)
>       -> j1939_tp_set_rxtimeout()               (transport.c:724, 1168)
>         -> j1939_session_rxtimer_cancel()       (transport.c:310, 727)
>           -> hrtimer_cancel(&session->rxtimer)  (transport.c:312)
>
>   Path B (rxtimer hrtimer callback):
>     j1939_tp_rxtimer()           (net/can/j1939/transport.c:1254)
>       -> j1939_session_deactivate_activate_next() (transport.c:1265)
>       or j1939_session_deactivate()               (transport.c:1275)
>       or j1939_session_list_lock(session->priv)   (transport.c:1277)
>          (all branches acquire priv->active_session_list_lock)
>
> If j1939_tp_rxtimer() is running concurrently and waiting on
> priv->active_session_list_lock while j1939_session_cancel() holds that
> lock and enters hrtimer_cancel(&session->rxtimer), both contexts
> deadlock.

Thanks for the report. The deadlock is addressed by this patch:
https://lore.kernel.org/r/f62b39df-19a2-4c16-bcfc-9668d74055db@I-love.SAKURA.ne.jp

Review is welcome.

Best Regards,
Oleksij
