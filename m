Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798886520;
	b=WESqWjw4elyurScEcD6+PUbCYr9Mw5n2isp4uJZNOPEVfQNl/ae31mM8TZ0QfCUQCJZ2
	 BXFXbWORhMqaNCJUPN1Y3J1S28PAKqxNnkWME9Eoo2WMV1dw4o5oTvZC3+ag34uxbCKrs
	 gtpu7mTMuZdpQGdIbC+armDWp3Kii9wZfXDZDmFtbt2s9iiJIIZ8sE3X//hxuY+r8ujZS
	 Tdmuq6ScIK4pDTOY4soSUhaYeB2f02b8r2wAdEWJBRpAxLtUgMK+IyBTaMbqtsGF0/UZ+
	 oMcMdURTmuvTOORgCzK1zJDioxnUHMxf58ZiCFzEvwmKb3KrZglNTQp+NNsjddV9Nvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886520;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zAsW4R4QvoRklWRCfPvGgSfEkERInCRsS/TA7De9b/Y=;
	b=Ds0rYp4SNImZShAZpyjiCprMdDuy9rGyWcSk8MzPfpe8k1zDwO9+mT2SNjWuQuY7EXm0
	 /5MspuJSWRM8g0p0f1ABVLWnM8DpSPlDP9BZQGUxbUA389py7mqxzo9mGVYMyTFmnxF9R
	 DINjdLbvWnsHg75k1iRdN//8k3Nw8WvSxPd/IFf/ikomuLBw1BDgCqtphgZ2fpdkuRgwu
	 bXXDgkDkPQsCWN1XIJrglGm9Q0mbj6fCygtA96hQSMfPiV0oho0rRct1wc8RafV6TtynE
	 edLG1PHDK2X9m5EAk7QvfWD44QThsB3LpfiV7Tj20hOIHG8486770pv/C7hfR0YD/BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EDkMzn75;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6846606A31F
	for <linux-can@vger.kernel.org>; Sat,  2 Jan 2027 10:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6846606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EDkMzn75
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7405C20185E;
	Sat, 02 Jan 2027 11:41:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798886510;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zAsW4R4QvoRklWRCfPvGgSfEkERInCRsS/TA7De9b/Y=;
	b=EDkMzn757phkT6wck4HRP5mHSip9YIILLo+XypbrhrNpmV2tSk+E/9APuYUkm753L2oAWb
	NRvI2QJlLo1cQUZkt3g1wWH/THoW71ITgdlDKGjVvYbUwQ7+9/CfNOttx93oEYIP5HCuFy
	kaIfsXIDOkHA0g4yFQY3VVIRwOg8VAoJnzas+1FZtU20Ujoa9/5Fpzy7ry7mT3HQfFQrLx
	V6o7OApzPN7gaZfsjchAg+uEHBSuzL0S5lRYeP9FGbLH44zdsAl+3HqQSd8qXdYmNRzRGA
	xL2tuBG9+dgkEKXTA/ea/BHxY9uAqUN27jkv3FeiPSeRYwqV4IcA3QeAgir/hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798886510;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zAsW4R4QvoRklWRCfPvGgSfEkERInCRsS/TA7De9b/Y=;
	b=EdhAgh4gOwDXRYRjqFZcqMizG2gWYV8683Zy4jMSmR+z81DJYgUU/TJcVvMJdW1Ey79sMG
	jEi5m6821L2OA78jP3dtx+b/Z0R/zIbddt+1CrFCe9VKW3LanEIfSiraJ5NgF7ImztMun1
	UD2Oo4sCIE7lI/2OwWK6yEcR5q65jlDacuSKxzLitP2pM358qB2pRGMgz60+/47PRB8HVo
	NGmrPqHt8Ouh7RwoMCrKcDTG2nHfW8OGbiTaDM2A1BzDklnU+d4OB8lmtwozCgBtOvlcc/
	q3ExTP4c+Nv/t5InY0S49MmfGLS7lBRHfVK9LPPv1ncotXSE5QglWedePkQywQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798886510; a=rsa-sha256;
	cv=none;
	b=ImY9Rn6k6wBoqPqgX6s95iTszEzujV5gKX07xspf/iXSXSZhm/D7nmlCNdZC8vVE+6UF2c
	nHOcbsz34VZmg1xbqxvJFLSYlJaGvh4fEs7ZJqpIeqj2PD5cGXckRnDHHjli7N4zD9ghFM
	e55yaeCYKC6tIChhZoakHGzOO6oyAnFKY376IW1nsqtr2L+8M1Eo9cFz59xyJY7+ELkbZs
	bB+AeSlpKYAfdYOfFTJbfZx/j5naMbU9CDyq6iCPpYI5RBlbQ4V8nqN9kETlL5S0yHoPWE
	2bRcbFJEuP4KLY0RRb4c11bZTfOalFj2fBhyy2Jy1hAbVnz2zcb0o3B8Jkobng==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 3D64D1BF919; Sat, 02 Jan 2027 11:41:50 +0100 (CET)
Date: Sat, 2 Jan 2027 11:41:50 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Robin van der Gracht <robin@protonic.nl>, kernel@pengutronix.de,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Kurt Van Dijck <dev.kurt@vandijck-laurijssen.be>,
	linux-can@vger.kernel.org
Subject: Re: [PATCH v21 0/4] can: j1939: make module more robust
Message-ID: <azjUbttnLCfcoJhY@pengutronix.de>
References: <0416ef03-7d6c-40bc-9c78-d83b57a9ded7@I-love.SAKURA.ne.jp>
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
In-Reply-To: <0416ef03-7d6c-40bc-9c78-d83b57a9ded7@I-love.SAKURA.ne.jp>

On Thu, Dec 31, 2026 at 04:46:28PM +0900, Tetsuo Handa wrote:
> This is a re-check before applying a series which addresses 4 problems to net.git.
>
> Problem 1: There is a possibility of list corruption in __j1939_ecu_release().
>
>     [PATCH 1/4] can: j1939: fix possibility of list corruption in __j1939_ecu_release()
>     (which is a repost of
>     https://lkml.kernel.org/r/49a742ed-5723-4b97-8702-a128554a61ff@I-love.SAKURA.ne.jp )
>     is intended to fix this problem.
>
> Problem 2: There is a refcount leak in "struct j1939_session".
>
>     [PATCH 2/4] can: j1939: fix "struct j1939_session" refcount leak
>     (which is a repost of
>     https://lkml.kernel.org/r/ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp )
>     is intended to fix this problem.
>
> Problem 3: Module can be unloaded before all "struct j1939_*" objects are destructed.
>
>     [PATCH 3/4] can: j1939: fix possibility of UAF on module unload
>     (which is a repost of
>     https://lkml.kernel.org/r/493b74d5-86c9-4ecd-ac34-bc5663b78898@I-love.SAKURA.ne.jp )
>     is intended to fix this problem.
>
> Problem 4: There is a possibility of deadlock between j1939_session_list_lock() and j1939_session_cancel().
>
>     [PATCH 4/4] can: j1939: fix possibility of deadlock in j1939_tp_set_rxtimeout()
>     (which is added in v21 of this series) is intended to fix this problem.

Tested the whole series on net-next with the j1939 selftests, KASAN and
lockdep enabled. No issues found.

Tested-by: Oleksij Rempel <o.rempel@pengutronix.de>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>

Marc, can you please take it.

Best Regards,
Oleksij
