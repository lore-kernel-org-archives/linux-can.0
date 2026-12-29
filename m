Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548675;
	b=uOC1irYcgCuSczrsHHfjuprkmniTH9aEr43YHEZG8loNomk9PcriD2mFO7YHZ7JL9uq0
	 wGtiHum0eX4bt37N9rkoXv+VZJSccH7RtMN5gtFh3nBtGNrCws7Q5l8XYyv98jexocEyN
	 JUQqrhrcCg6YZypXVLlin8nCT94YDTkfzFNkRnK2A8Pz8njHcbo2RlZp82wmxqWdWCTQY
	 C2MXdWD7NWcJEm+vxHWw3I+oDWwxf9vkcgzFU+7GoLlCDcDA8/n11ya+f4k5yCUKBQyKU
	 Bbc+GaIzHHR1kM3G5OUbR9CsAac0jaLcpLmt+hBjHnCIJIKmjqXSNTGVdfyBbqzXEJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548675;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Zmbx1TcU+hW7o3ZjiZvfCFOEcvSbg+4nNMlIeRWr7eo=;
	b=cOhWvrJmnNbC0lCxzmBGUGBg/2XFiFmTj5Lr1vWA+thsovzGrvCBcqBRw6hDaq2lVjic
	 m3m72o1nEx/icqLaB+ks7fvWo3evxc9fYJNEARPk0zOy5DwZHU3OwtiSRy60VkIO6SLoB
	 dUlZDLBdpozTipDZfNoB+4p+PlixfqXqnfvgjVAsfWOgH8hBR7ITZdAuUKTin1dWFEKPu
	 DCD8I6ZbuewdNsRi3SVq2k70YJV0IL3Agw/HaWZsjfbzGpHtUv+E1+4yrmN9aBGdDmuw4
	 M2jBO9wgu49mRUkFVLBsdQDxvt0xbeAjNuAPial47gfeqjqgK0P9ZYIBuHHwlvpXeSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K0GShWJN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B1C606A31F
	for <linux-can@vger.kernel.org>; Tue, 29 Dec 2026 12:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K0GShWJN
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B5D6F2001F2;
	Tue, 29 Dec 2026 13:51:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798548671;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Zmbx1TcU+hW7o3ZjiZvfCFOEcvSbg+4nNMlIeRWr7eo=;
	b=K0GShWJNCldzydlEz2b5x+DcMDEwzBqVNWwlDtT0vH7OBTmwoQUpxOnDoZQzQzES0Rd+va
	quBmfPp9n5oaWW79WHxDcjjZdxiI3RxcLuN/cContu5cIBdHmYacNHpRsB7itymcJqBtcZ
	76WSpDTGKqa4HRN8HyyIRxkaUfjZdLytGvz1E1mynigzFFMgiWIdHi/dgb3IBmjQSUy0LF
	SuvyWxpGFf+OJh3b58i2riE1X4qyqXeDGQydGRbgtdnTdTK0bD99CbTydpAr4lXu/0jy16
	fav7tHt3nza6a/iEa2W/9IRVUV463e6nnPFRj+0wKG0s8eRHB8STikQ/maf7OA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798548671; a=rsa-sha256;
	cv=none;
	b=CnSr8h+ZMwMyHdj9GbWUDMbfnANUdls+lY8FBNk5vGQv4V2GZ17DERU5ocmlQD388dkbYi
	Lpt80lfOclkjxxDIiJrNIBbgGjly8LoR2yvPkmtC3lrO5/XZ8fXvtNZADtxE7PZsMC5uBP
	rWe40WlCtADbrQZ8MTfcfpKz2SXnTE+KQaSMwo8baw41nIFkkP3RZvb+RvWJTN+PieiJdK
	W1VV9yZKjQSf2gJvlAhetfsFbq/9W8wgTx/J42fZF2NIM5HMlJW/R+mM2dw5M+Oyk45lIU
	iJ5BqRKNq5U7agDHPjRVqhXxk85RhLIbil2D7dIHcnvI47YvIUC3OnzXJJ2T/w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798548671;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Zmbx1TcU+hW7o3ZjiZvfCFOEcvSbg+4nNMlIeRWr7eo=;
	b=YWdW3jPSM49Xmr5xcEsOuvRwjGSySuy5hBHfdHoYPvv15fft5PfFLl4GfLXw5uHBDZRXFc
	lPNhUkN2wLPfY6GO8+dY8IzCh+LvUq7T8YNYRFTY8MNmyY9ZlNf6akZNFoQAXLpgMprbVq
	SGk1cxccQoyhmal3pzOBzCciueFT+QKrFP8fz0w50wkCnTWynBujhKD5C2fee6lrZe09fh
	CETg4E2+kypSdrQY00u1FHFC6gF/X9UyQHpMPU4CDJrBH/jYcbfXbE4E7VbITHVFrnglC1
	xpghd06QQZsxygU6av5z38QEGweqGRrOF+a4LvoywBC2HP8DmsQr1S46udr2WA==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 9A1A81BFB70; Tue, 29 Dec 2026 13:51:11 +0100 (CET)
Date: Tue, 29 Dec 2026 13:51:11 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org
Subject: Re: [PATCH v3] can: j1939: fix possibility of UAF on module unload
Message-ID: <azOsvzLB2_GcSpcF@pengutronix.de>
References: <b87eee7f-f257-4ea3-be25-417d46de7e6e@I-love.SAKURA.ne.jp>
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
In-Reply-To: <b87eee7f-f257-4ea3-be25-417d46de7e6e@I-love.SAKURA.ne.jp>

On Sun, Dec 27, 2026 at 07:10:32PM +0900, Tetsuo Handa wrote:
> Since module refcount is currently associated with lifecycle of j1939
> sockets, we need to make sure that all resources associated with socket
> ("struct j1939_priv", "struct j1939_ecu", "struct j1939_session") are
> synchronously destructed before socket is destructed. Otherwise,
> j1939_module_exit() can complete and memory for this module is unmapped
> and cause UAF.
>
> Fix this problem by also associating module refcount with "struct
> j1939_priv" (which is held by "struct j1939_ecu" and "struct j1939_session"
> until their destruction completes). After this change, "rmmod can_j1939"
> immediately after the last socket is closed will be temporarily refused
> until outstanding timers and sessions drain. Also, after this change,
> a refcount leak in "struct j1939_*" (if any) will cause "rmmod can_j1939"
> to fail with EWOULDBLOCK.
>
> Also, set .owner = THIS_MODULE in "struct proto_ops j1939_ops" in order to
> make sure that module_put() from __sock_release() can wait for completion
> of j1939_sk_release().
>
> Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>

Thank you!

Marc, can you please take it.

Best Regards,
Oleksij
