Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610946;
	b=RfUm2SofkvwnSROUDvA4bThMZuHz1kvJyzTzcupbVPmDZ5R3b53x6hAuN/m2Zh60aVyj
	 456NcqYxtzjAxFRtdm9hi+rpAIPKi0+qdMHT11f+XCsCOL9ppOPX9fHsbJ1LYa4lZTfcG
	 PyES6BDBUE71yZEfXdn8PisTm1T7yBhAMBPVW0cdJMoUYGd/UzN8iWAlNZe03HgbvuFSI
	 DkppROmMKmmkGaj1dXJfxWfFMYv5i0ZehHoFswKTZwCc45TYoYgf7LbGSkZbpyQ4ZOvbO
	 K7Itim6vgYUkQCB0R6IVi2PfvbTg83RrPvw9k+dpIv1XUslhRMUTj7gk6CtJYoyY2EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=0NJLMTKhl6HzxaGahYMz5wBzGKKhUZTYnopGXT+Cu4IRIc8zKkzOhcoDLmG8BpuPtS08
	 OHc+ZuLWcD2szJ5IOHST2OUVPkReV3R6irWpcaWZBkP3+UkxJX2jPFsxmV+24mcRxPfL3
	 fziLp0UHrWLlf3Fasox6tX26cFVQbAzHwybhkxWz6QBKZ7GjK21Xy17XasGY2Gw8carGh
	 vGASWBSKJdW6AZOoDlO/M91hdSSBKtXRBTDT1Zvl6krvSQ4Weq8Il8p0bhmYBq+I+zQoD
	 PnIpkREPbsczOYW3t+6d489gX1qabZoC8AjbsQyVSBoV9zmZ3Xt0wt9WVqhqSxEDSRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pd4YC4jO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48343606A688;
	Fri, 18 Dec 2026 16:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pd4YC4jO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61F841F000DD;
	Fri, 18 Dec 2026 16:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610945;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pd4YC4jOY4138JhSZfQ4OowYla8ulgzFUc2ow4wzM/LWKMPdZGI4uf8Mn2GVcgwhs
	 aICS9o7jCbMO2WUogYLlxQMEpT1RaPjT6TF3Z0P+2vPWVSJKIFP4Mk3erisQxXvfFL
	 D6kv5BnHYgULdN4zAWkVreo94JVvCqOCd4/YfoCAogSriNO2k0jqK47QhD3lO5u6+r
	 ynJnwyPePHWfwa5x1uyqNElV2sZWCaNBHXcMO3uG51uYaIi3jpeb8BmnH9ccWy/NPm
	 Ic7oX+pHxZB0/e9wp93ycennHDcA3SjW9XneEpuAA2wB+6FSoyJqsEZR9/G5ZG3qnb
	 qpatajCwi/0Vw==
From: netdev-bot+sinfo@kernel.org
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, Ethan Nelson-Moore <enelsonmoore@gmail.com>
Subject: Re: [PATCH net-next 01/16] can: replace GPLv2 license headers with
 SPDX-License-Identifier
Date: Fri, 18 Dec 2026 16:22:24 +0000
Message-ID: <179761094493.382735.4107030127685068378@kernel.org>
In-Reply-To: <20261218102036.781628-2-mkl@pengutronix.de>
References: <20261218102036.781628-1-mkl@pengutronix.de>
 <20261218102036.781628-2-mkl@pengutronix.de>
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
