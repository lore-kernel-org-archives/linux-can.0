Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762310;
	b=CnohSdy2OSTtfVEznZxWifibt1gova7qPc7n37Kz6//NhLKZRexDJQ+DFHVcHeOcABvY
	 zEuygzR/b7hC5NhdncIi5Ns57Qezvq7NTjhCQxMrGhj3HYVUcb7nsAmHKR4V94NrXxMSz
	 AnLGuqvobaXuDys7TNDnaonHnW6B6TAa7dXRnkZr3gAsQzlleAS2d5lunt3ICJMlkO0yF
	 bu8n+KrCX9T8ACR0XMjbVXWRcLCNvKccbR6rwBVSlaM0+j9m6xppDJUy63E3PW0pELXXp
	 IOQ6gB5clfRHeUnQQLlsfv9oPB5vAH2l4X6JJCnubvHpnh+YL8F9nvExPNSHONBlVuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=jxOLT511RK3zF2vIC+Nn9qtL2qSzDDXg62Pvix9DtemaVvQrI0WuT6x5hDDLoL4nvJUK
	 hqNzYLyauPb8TDPv80fXSRJn8SJgG1y4rSCANpHMPmXQgo/Pko7G4aaW+yQYv6ZYQ2Ri/
	 y5Ynv2ULw44GAylSq5JZDewPSRhwaSyrbncqVwpgPx7i1QrnciQum7/cXvbLdCUJCBpoP
	 ORDsuaBF6Oois0GOAHt+/C6uBqG3H3P9QUG41ESmQSPb7jSTyL0fBJoG8mbP+46uDXLeQ
	 IgG2IiiIid4eZNfkustfGdSOElI4npBgEbPnAKnEcV2nKIZ2Tlkf+FbCBfCHW1IDlHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YkR/VZTL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE55606A31D;
	Tue,  8 Dec 2026 20:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkR/VZTL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EBAF1F00A10;
	Tue,  8 Dec 2026 20:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762310;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YkR/VZTLIDW+MWq01oXba5yQrd00PowR2sVM+peyftSbnPE34OyJC126EbBToX8wB
	 Do1pzVuZwzHMvan0NINR4DCQz51sGAa4iHOTz32g+AQiSwII3bDTKW5/zqYvHc05a9
	 n5MH1zjxpIeCeot8t5C1PrzGq7b4gdolfzFwEhJCNHw1WPokraQtU9ZKtg7KDOtIcZ
	 AU1bT95i/OXd5JqmZ6lK33W/jOFl7AMK1wDihfSChP6edNYdmAnKtW0V+THXwKEbO8
	 y2wVT9OEJbb81LNpnGn6xrtwlcnMSEdlRA+qxFVT3nt9KAbcxoBGdXg2Tq8IPdcVEB
	 5mOAiDoMFqofA==
From: netdev-bot+sinfo@kernel.org
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH net-next 01/33] selftests: can: install net/lib.sh with
 the CAN tests
Date: Tue, 08 Dec 2026 20:38:28 +0000
Message-ID: <179676230895.3307.29352569514239016@kernel.org>
In-Reply-To: <20261208203310.3507667-2-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
 <20261208203310.3507667-2-mkl@pengutronix.de>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
