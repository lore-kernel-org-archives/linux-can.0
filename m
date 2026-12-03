Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265193;
	b=aC9jaUOQpubmv/Y6xrawreVwQiq85W4BEDwYlXPgD6gjF2FbOc6csw3HIYf3z0VZMDLR
	 yDw3h4pbBQThw9Wb7s5NWyZCT7VscggA4TQGlV1gBfcu9T7zTj0LSXRujl5K54gGrDe3/
	 SL50LYg8D5EwRunnX0mnXZhwYiPo0obEYQKIHEJDrP1mIdyOBTLej0ehIfWBGUHFeW3kk
	 sWzQTW7zKbAJCdLVKSxc/BaDJg9lWcgtLt9W0U7Vs8+FTBWrS7rHsCbXn236CCn2DN7G8
	 PC+rKEOkg0uazbF3R/6Awwnz2Xt94qR+ZXSh9309Z++mo/FunDJyLTibda0Pen1Fe2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=nNrO2SyTD9fyM/JCvZQSCztnME/mcufHvzErMK6pNk/4OgNxRVMvKmLlu1CqhWF+CK4I
	 NWroB7Z2mPzwtfc2mZxtE2gvvf2LQJgdoyv+4IzSMrE4cCCMDH0wiUCz6PrtIolUKDZ+R
	 TcORU1X9u0OkrLfxEaOxSGzBdmAmFWJCQxZ2Jeu3gcrW/pXZydipoUSVfdjLLGThkkR3f
	 iI2rsQdZlMQVwU7yufMa0qG9s7ZjqP/8fJqfsmSSgI2Zjvou7mZPQ0MNKppiedF4cO+Nc
	 oDe8MBO2laZD4RwJIM9DlFWffYmWK4YxZw5+AMxRa4cslRCANSMyJqZpGJcB3W+Rq2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIDYvhct;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9CF606A334;
	Thu,  3 Dec 2026 02:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIDYvhct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C62421F000C1;
	Thu,  3 Dec 2026 02:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796265193;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OIDYvhctf3aD/h1NTw465LVXm0epURH68RCaSARbhNA+d1Jy7dWjHp1UI7qcxXiUW
	 MiiY6SA3u1/+CQBX8JzU+e0DnvzuhKmkj6umFAMI65kXg69Or+LZ88GWoTyZ31ew6R
	 HYdxVQAMyGTbGq2HAXHCu5yH4pUAslTdK6icYr7rrr6T2U4hutTJUY2HXqUmI+derk
	 CP5DS+rGNIYH5Wm4rV0+jxJmF2mt6iRsMaXOzoANVRhGUoNtSi2INaFvDOvU0RSM9a
	 u5Dnxc3bLni2t4UIhpf1BcJjx9v521RjVMTlPQFTOgt2JBPcX4JbGnOnpf/UKdxJXR
	 s+EVf0zBqLdGw==
From: netdev-bot+sinfo@kernel.org
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: socketcan@hartkopp.net, mkl@pengutronix.de, linux-can@vger.kernel.org,
 netdev@vger.kernel.org
Subject: 
 Re: [PATCH net-next] can: gw: reject frame format changes in UID updates
Date: Thu, 03 Dec 2026 02:33:12 +0000
Message-ID: <179626519230.3305.2687471770294019714@kernel.org>
In-Reply-To: <20261203023019.109-1-dennylin0707@gmail.com>
References: <20261203023019.109-1-dennylin0707@gmail.com>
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
