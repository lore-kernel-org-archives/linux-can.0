Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150795;
	b=q76xqGPoybsgRerz9nsqkq/Dg9+n1JMfC0giWXiRVMPgfUQSp2xnxLQwVMEjF8kpocdG
	 yypaQ+QG0nUWGqbGm8nKMsjZrrkibSsWyShxa0mWuuZsdZd8sdtb0hHj0atAwbiiWxijZ
	 b3xrFq7NDuGef/ZO+rNAFLkOHoHzgMAdNQ1NM2FtVI3rbPARP7ldxI/9lQ2KOXJifIDIK
	 KK2/t+lJhKZ+YrQwsM3hXe6SCXgKpEvJryShpt1zXX4hFqI8bnC0tlwkAytxA7/m2qgmX
	 bGGa6hx0/NFS2cKxjDqk+HLYTPXNBvPxpBNFlLUeQtN5DiJYizmfr43B7jWM9GMvWPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oyPZ3kTA3/SYRRn1VcROpigFsoE7Y0uF49gXtqGUD0Q=;
	b=bn8JkYhabxEaVgEARntiRa4dNagVUAGV1mk8hiRlg301GU8FYqmO616tBqMdfMWxxQIw
	 hJzQZ36T+pyCXgnv61kUVLx9CtCcZ5oI8V3hgGyoTiR6ENtY7Vk9Rtr6YCjmxncJzVlmx
	 CEZlrig1EN7E2C16AEr3Fch67CS2mjhnXxlvXH+3XltebvwWi8dH9Xm3Ke3V9hF3oVxsV
	 oMuDGx8XRmq7mEZnt94+gI7fytTozSJ0LzUQCEE8h0VayDdMHGRMMZwlVx1uQYD4pw4Pb
	 aj0cSlWL1iM1i+q/DxW3Kc4cJglhmINLS9zbULHJ/gksc5CGll6yjyPtWkHDimu9uCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UfpHsy0n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D42606A336
	for <linux-can@vger.kernel.org>; Sun, 13 Dec 2026 08:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D42606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UfpHsy0n
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 260952021D3;
	Sun, 13 Dec 2026 09:33:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797150792;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oyPZ3kTA3/SYRRn1VcROpigFsoE7Y0uF49gXtqGUD0Q=;
	b=UfpHsy0nDrT84fwGa6HpVOeZHWBmPAtIsl62SRfhWBIfo570U3OAeqXtYHmkQCcOS1HES4
	AejjAlxJ7xLAjY4paUPfwib8RLJzvTJX4NgIPUDPB5LjsC/GkrY+0p0ONGlccy+6KjhaA9
	OQD0sld09ubC4yiruHIey9imfeSqcZtLu1sESEglT1kwqlbcBrk2vAhVa7bh6/bTjiEw6Q
	DM7IH8LnFXv1oEC+h/n8UODyl2U0+FyHpzpGcfFAuL0dLALTGm8bvOSY+0xpYHR5jRuOGX
	HKzYOhj8bu0fpFdWNjmGZNjEJVQULQVR69ksnKOn4lXcKAg15Vi+6yJqGwNCow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797150792;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oyPZ3kTA3/SYRRn1VcROpigFsoE7Y0uF49gXtqGUD0Q=;
	b=aIutR6Yi+Sgs6jHjZ3ZIbnsjZ2N+UhglRk7c8oDStf7TxZddH+XYUcomAOLE40qlxSN2wN
	5sOmCzgLLSe4FXYUvvJSpZCIc8rS6hciBoIJ+y+z8wzS3Eeyok6Nq3Qse0GiqMAz0y5d72
	Ei5dFh/8jSElg1qpvgw0qk0xE8R7FXrBIP3zdB70810y+UPkgouFgsz9hidmZMLdqMo0kS
	If0kBWDPPOZhOPm9yYBTVo1wuWU9UqYPE1eMWl6QTZ7/C4S6hd8nYpvEYUmW+hBigKhzxs
	aY6hBLGecNV7l+p52mX81ROABGCds6bsm+gl9YI5//KI76qWcWOe4W8pq+MNQA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797150792; a=rsa-sha256;
	cv=none;
	b=K6kWDaAhUfLtutf/DjvrokzPZgTiADvILWDWWTyVWTxpgB7JzxE8xLSyOwwYr2EV869fQa
	azo0ml0jYwsLpz8M2QnrZLVlmeVlE0vqFuKqOptCVPBUgzVwPlhsETmUbusARtqgpkKlcP
	XRFgTnhIv9lBT5kesd7qg9/FTG6UT8/qKm/IFPqo8xEFI6ojIPM2nzCKJTFRI4kq90Vbua
	O/YKzGLaYlV5gwMOElUOO6cxqDCLTkBuBpMdE0M+UHQa0EbSIRgJTb5aoDLq+NYQF7QRwT
	MlViqZjAdiCm358ditmYI7xS0t5Ht8k9lTMZujHj8i6pVE7ZEi4o/X4jJjAM2w==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 083DA1BF719; Sun, 13 Dec 2026 09:33:12 +0100 (CET)
Date: Sun, 13 Dec 2026 09:33:11 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Cc: linux-can@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>,
	Robin van der Gracht <robin@protonic.nl>, kernel@pengutronix.de,
	Oliver Hartkopp <socketcan@hartkopp.net>
Subject: Re: [PATCH v2] can: j1939: fix possibility of list corruption in
 __j1939_ecu_release()
Message-ID: <ax5YR2k2YVDpodXG@pengutronix.de>
References: <33126ba5-1463-459d-85c8-215a4b93a3f3@I-love.SAKURA.ne.jp>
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
In-Reply-To: <33126ba5-1463-459d-85c8-215a4b93a3f3@I-love.SAKURA.ne.jp>

On Sat, Dec 12, 2026 at 12:21:34AM +0900, Tetsuo Handa wrote:
> Since j1939_ac_recv() and j1939_ac_fixup() are calling j1939_ecu_put()
> without priv->lock held for write, list corruption might happen at
> list_del() (or UAF read, or kref_get() with ->kref == 0, or dereferencing
> LIST_POISON pointers might happen at other locations) if the last user
> called j1939_ecu_put() without priv->lock held for write.
>
> Fix this problem in j1939_ac_recv() by introducing a helper function
> that replaces read lock => find and get ref => read unlock => conditional
> assign and unsafe drop ref sequence with read lock => find => conditional
> assign => read unlock sequence.
>
> Fix this problem in j1939_ac_fixup() by introducing a helper function
> that replaces read lock => find and get ref => read unlock =>
> conditional unmap with write lock and unsafe drop ref sequence with
> write lock => find => conditional unmap => write unlock sequence.
>
> As a clean up, mark j1939_ecu_find_by_addr_locked() a static function
> and remove no longer used j1939_ecu_{unmap,get_by_addr,get_by_name}().
>
> Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>

LGTM, thx!

Tested-by: Oleksij Rempel <o.rempel@pengutronix.de>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
