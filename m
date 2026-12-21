Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842515;
	b=z6NMXixhW8zDagIOJ+QkpH4IoZY+F3pvososSBoCD6/jo7/8exWPj4JsVEF8eM7bI0tp
	 HmY0f7Zt0ukD/olu7ZzZcx9eCNyHDdCvE3u6Og49aO/SXczlKiZP6Ub+r1DamTe8vFh67
	 KRIgndXMIISLX0HRzJWHE5dDFaHcoMbr2TY/i2l3PCbHPE42FtftqXIIjJvJWBX/SCqK7
	 FMqy9oBuFEWftUioMxgE4wZisYOn7Ga0ObcjTFs1ZEoWHYAgRtaACqb72UjuOKCbF6Muc
	 ZK3rX5zu91RsHAMhaRqwzZG3Xh/c7KgSF9/WwHCZiJMiBw66N0GIJXg6xPztcemqL4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4lrMfSe9kNuexHdRCwm+c6mCef4IsxiULEGKI3JVesU=;
	b=X990pCxCGJDTTdd5s0ugCW3qzFVCBaarqkBO4z16qAoAe/N6A7xwswGp1nKwHcVK+Gh0
	 KqA/7+ZokpMJ1jbTh4DhJga+LX/yvJSoggxwluDdgwKdTWQrGMi83bLAfHtshSRwkyF3R
	 HgJnYSScy9Oi3StLIJpCQvOMKKMVpnJbXXl3grHP1kJhy+b3eZksQka6e90MpOsnfEB8d
	 mBv4XNudM9h8M+RG+oOshrHO+q1VBF9HNWR+kWNhJQgAaDrDHlcdVbC8DkWMy0xvu4osv
	 GMA9C9nD/ZXKSs6YGdDM8YfOPuVPD4sEP2cCYz3eze/ge1Vs4Z2hbZi+L0VZ2bciiDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=CiToeQR7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F26E606A31A
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 08:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F26E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=CiToeQR7
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4AFCA202000;
	Mon, 21 Dec 2026 09:41:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797842512;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4lrMfSe9kNuexHdRCwm+c6mCef4IsxiULEGKI3JVesU=;
	b=CiToeQR7u3RxNXM++4LnvTA+ZDG3lvu6OrOvRfK1RVGbOkkijIBqEZ9cByZSNNNzCmY5YX
	MhpWrguiqWHCf9wjQ3wggFhVW7fClIt3zjNNsNBMGak6Pp68fYKNLDqeXb4MTdNFppHOvP
	h8nrdFlMspteLZudsa84Jw2AvAMoSKcxsIjx7lKoyOFi5ap5nzwHoA2PAiUWI0QPoI1NyX
	3P2tNVmkGNsvDho9wySo+um/Bvil1GRPaCWDZXcblI6BDyG8JOr5mvII1J+nmK0H+ZvYxP
	3MwAxhwUmTThXl9uy6vmyRtU0Ebxre9R9AuGzgHq/0upW6JpDiJ6k7BVaqXOHQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797842512; a=rsa-sha256;
	cv=none;
	b=QZGOGh7m4mogzV/YUKY+qVe8tnHDesS4u9bx0qrQ53oPciAQWmRSQdxty8iDAdNJ92Mc0E
	k28BAUS/XBq4qKSZNNGsVY1ICarMTiFwuyfrP3n6tv8oxfH2XmGo7Gq1lC3baV0Y+koSVA
	YfGimgGZc9LNxFP5ycMIVDJX37ETw28DXTNOhlkJV+EDz4SohVHojurkjTwyJaUrkkOv01
	oxJwynQ8uNZYO+jS6SqKESozH7uYUBPN/UmLMfiHpZesETHXogYa+g+nv4ogWHzJ7NmQB8
	2j42yept4WDup4o4fzk8MA02xKdZOfnNpj4kmbz2d7dw61gnHM/hjKV5XTkxCA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797842512;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4lrMfSe9kNuexHdRCwm+c6mCef4IsxiULEGKI3JVesU=;
	b=RcVrIHm1ofTIQ4vEWNfTeTSInSvQSewXzlWrtnyJfY/SAqG7wvsBPVD7B6HjNeOW2R+tti
	kiY/rjFoqUvZmAFJFFawndG9Ail29qjAFYexJXBIIuXXpyXcL2Eh5+wKUWdGU948RTjzKd
	qlHNNRMU42jb4mCgHzKijyRX0DuUgyiKLwQhE61YHN66aMGMRK1jdNtBK1XOKqquybpP5G
	m+M15QX457NaK/fMUoQwCpXNI8pfFchANWmYSUmCdyvH0ztqpfTowmxN8GL/w2x5xgXU0G
	DeeFL1OlDIzLpAyuSMgxVuYComTYmDX7CDy3YSbOn4nptOjybLcNkbxnPWXXGw==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 34EB91BF90B; Mon, 21 Dec 2026 09:41:52 +0100 (CET)
Date: Mon, 21 Dec 2026 09:41:52 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: sashiko-reviews@lists.linux.dev
Cc: linux-can@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>
Subject: Re: [PATCH can 4/4] can: j1939: transport: honour the packet count
 of an ETP DPO
Message-ID: <ayjmUNtDFlbLrP4D@pengutronix.de>
References: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-0-aff464566204@pengutronix.de>
 <20261215-ore-j1939-rx-fixes-2026-12-13-v1-4-aff464566204@pengutronix.de>
 <sashiko-outbox-270030@kernel.org>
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
In-Reply-To: <sashiko-outbox-270030@kernel.org>

On Tue, Dec 15, 2026 at 05:57:55AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] can: j1939: j1939_xtp_rx_dpo_one() computes block end from
>   pkt.dpo
> - [Medium] can: j1939: lockless race on pkt.last in
>   j1939_xtp_rx_dpo_one()

ack, more work to do.

pw-bot: cr
