Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579013;
	b=WlDPVMXnb9NS8wzH8tuQCtr8D0mOR/bC5IZ6M1eOAuTEdR3t+OeevbGnL/m1wAYAtt4e
	 Xld3J2TC9NnpPoO7RiHS1Zq11T6aeNkB2r28cohPG+u+YEyXoVrbe2f09WvqDBUnfMSkp
	 lJNUNSVrrcBDNuvhdgFMG9lh1I+GrPIsku9eNxj8VhmD6U4TMaXu20qQpU/StNQ+4oTFn
	 jB0LwS3FshgdISepZNMEBIkC/DulRz9iLr4c247hcjCY0uGfgeGNy3uQ6LHuTAUegT6jH
	 KyHBe+QpcQxXlqgPun45JIhSOjGbWU1A+MkPJ4y/EKl8ytTx+2ASw7/ThLe2Acyne6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579013;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=asrHnwygFLqLHGb297oUlE661P/djzLJF1QFOV4B20jLGymAfnrXluvKyMQnUTyFd/lK
	 9nc7Hzvzw7zLvAZJJY1VI1HwuNKknlEN+qme5jjkVIv4nrUKuJz5SB/ko7AIYQoQ5NPiP
	 k05C6zcEBY/Vqi+bhuH7e/FKXfJs5+Y37lfspAOAPjhs+ExD6iPxklhmZS3pc94OABaaA
	 KnT5tbozMntGBAUSZpTPj9u5A5NQehpok6KfKEEZ1v/LBWEyMNikc8krVgTEk39w8eqAB
	 nT8YzxaJkt+ovKrST1SnOWJwfWMQ5xfcGS+CjZjnbCzXBAsD0pCBpOCSjgV5f0Yse7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCv+u6P4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E44606A31F;
	Sun,  6 Dec 2026 17:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCv+u6P4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E5081F0093B;
	Sun,  6 Dec 2026 17:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796579013;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BCv+u6P4T4XKhR978YVdkrcCRWPHj3lzPJFefXke32FgvhNiaBLS8yfdOTDMviChF
	 LxiAlMqf/fwIkc4wivV/vwWzCut1JuEjEI//kwDw5aRQU4aU7QkuvLRYKTo/10gHnr
	 B5Br4rmvZQpm6rh3ioT54AZV+L3fKhGplI+xzyasQ3xLcV8WM//cAmJsSj7KP7dQhY
	 5QGDk0odgQV/EqJ+op+UF//Cjdn/XOp4oW0e36fNi+MDrH/vjybNgKnOzlHZVlYrcq
	 +WYrwc/KO2vuOOenvqC41QvsmfZjF4cq0TwfJ6jULWHCeFez8LBZPrvdWGBGRhkgE4
	 rExkecnHCm7kA==
From: netdev-bot+sinfo@kernel.org
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, kernel@pengutronix.de,
 Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH net-next 01/24] selftests: can: install net/lib.sh with
 the CAN tests
Date: Sun, 06 Dec 2026 17:43:32 +0000
Message-ID: <179657901267.3307.8512175148814175011@kernel.org>
In-Reply-To: <20261206173931.2992820-2-mkl@pengutronix.de>
References: <20261206173931.2992820-1-mkl@pengutronix.de>
 <20261206173931.2992820-2-mkl@pengutronix.de>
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
