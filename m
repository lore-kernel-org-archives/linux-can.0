Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796253309;
	b=tKtee8RLRNf+JpwT5U0Kd3CGnjLJZ6dtMi2k3F1Vl33JgfigD7aV7KsynbGXfaC+ZJsa
	 rGViK/DL0d43bpHd+q5Be6pKiaHmH9N5Iiv2JafVhVaSgp75bOBRf8vUY/28+cFNd4Ol5
	 vV7EUL+k5lDzjFOWgXRX9bEDzbvET1g98kilb0KcDjiQNYEeJl9iarofBYTGxfjYiHdq3
	 WVWjrn8XQfeKEpmopp0b/+wP7W/FmGnr7fwrqR8IQISVXstHddklkOSMFlmPn58YxnhXs
	 FnLabMXevictExCb55W+DTrIqH6azuwhcaME4oe/alSW38N69CAcbLtsYTbVi3/5f4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=HT1KQ2pSvuQNAfRXBkNgh+4BpPa9tHxN0oaltznsN63Iq5rzvaR3UqkYuTvq4mwT5qti
	 IGUDD80M/PokoRFzh9x5Z2evIujl+Rna1OLNBzCCWlylv1qC1lvHXntWCOyX1RZvEcDdB
	 kJEaw+OtH7vb3cw4UL8Sg2FIx+vQjR03Jyuyty611wFsJd6GiqE/O4ZPxjwt4y9GWdLlL
	 7LJkNbZU3/J7xEpKcr740BZ/LCLcax8RYjYc79yZRrkrGGtk6HnMZ2lTP82BvwHBroU++
	 3dYSw3KR6wTK7Tb28RO8Wx9Mp0tv2dhEiBjaO8KEs2Qei26E0cErYg122+QhwFHX8hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiiBsjBi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DFB606A32D;
	Wed,  2 Dec 2026 23:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiiBsjBi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED7C61F000C1;
	Wed,  2 Dec 2026 23:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796253309;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QiiBsjBieWDgruDaaqotsDdS1MkHD6jJyWjxuEkzJfPsfBpDHP5aI+xGJe8VryPk1
	 rO3luM9jxKBz31uLPB0gkEnm3f/c2VzvMFiiTe/HCDX6ndO1VJBLuwvfzwXPfT4RNo
	 DmY8ipC5KF3A0xPad94Kxk1hvpNIimjFTFpY9Y6YtP01S23hTwKAjGP2gF8t3aRMqp
	 kELTeNq+1NQpSIyWyuiiyuxe5cjdJ+NCegrYxVohuLCKnGXY248P1j4fpENw5Ev1A7
	 MMJVg3hetXjvkoTHVsBryDy3+8Qek5GLqdQhZ52BfssGdvAwadH4mVhKdV6/XnP5CP
	 qpDV7LDESs4CQ==
From: netdev-bot+sinfo@kernel.org
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, kernel@pengutronix.de,
 Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH net-next 01/23] selftests: can: install net/lib.sh with
 the CAN tests
Date: Wed, 02 Dec 2026 23:15:08 +0000
Message-ID: <179625330852.3305.17445667683420105943@kernel.org>
In-Reply-To: <20261202230853.2665144-2-mkl@pengutronix.de>
References: <20261202230853.2665144-1-mkl@pengutronix.de>
 <20261202230853.2665144-2-mkl@pengutronix.de>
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
