Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335769;
	b=wsfdPD5C4+x+v6S5u8i074QBrkPx2t5hQFzInOPT0fQb4yE9kb3kfdzVZGlcsFUGRNqk
	 gKbkQP9B5Q0Zm0WQWAh/QE5slzk8CY2Fp4Q6rGlUjRP+AXdxmFvbo4NlKG3/TMZO+/zD1
	 0Oxa881PEUFWdTk2PmpSN4qRDE5+Mwfmtx4W4frn+5QKgztuRm7WaJXuG9ng1/+VscmYx
	 GqzuXXnmbZzSo02aUCUc3BZWUXqrvadPCgzSbF51pzSfJCiKKVGEFERM0vos2Chq+Vr0y
	 q8ldclLzfQB/+Yjtq3Q6g5ph7kI5t/HwSWOxwvwDzxSKVTmDUg6dNl3cuq3qUcXnUlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335769;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=Sx8Q0lpnr2CY9mfvLo8nfwKCLSFZuZNNGWufxCyrMX1UWLpnvZrtS9+LGXM6llP6hUYx
	 5Ft/VQl8LbnNXbGlW8njvmJJ6Z2Kazy83VImOSURzb0vCqc8whxjci1kqP3x16AF/j2zb
	 WKusncAHOY0cQFEBI5vNDxgA5tjCSxOeFGxKwM54M5SAC1sUC5VEeTxH7lEmhCWZYK6q1
	 Tein4vjyk+4E1uGG+n42z0bKXrs2AlAjbSoV8Adx07xpT9tCyG88AIhSGagaYSIFy6FV1
	 cttucpb40cQC60WTLE/hUf7yQqXxO4wJbvzSbBkSA3jP7rlMjVc5W5fjQ96jD6erqVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVtAO3rJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA51606A322;
	Tue, 15 Dec 2026 11:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVtAO3rJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134B11F01564;
	Tue, 15 Dec 2026 11:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335769;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iVtAO3rJXIiMhvEQzhouFY5R2xZJ6lEIuBpAJRkjtcNqw8FJVBZFjNLHnnGAFnKrZ
	 xRIbYvXZ5g66d4sRWtOhmB11T+pxsMlx66Snfwqul2mRHVBx/l4yzsvajfx69jyUMo
	 9+LsVdpFY8pcyTWQTYgm1fgrl72OrJcp6aCqjgH/4a4qgsg2lI2m8VX/l3UYMCEFmL
	 GpYS7uTadlifZeCeLxX2L+TUISlGKIfzSW4ODOx8MMU9vwxws9lTmPYfvcwCTefJUv
	 bPuZ5hSneeJcoZEQrWCos+stLVi4qOpCX+inNDYKew9MpoFmrkLXdsk/WxffkdmO2T
	 4cY6g/h0M4RWA==
From: netdev-bot+sinfo@kernel.org
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, kernel test robot <lkp@intel.com>,
 Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH net-next 01/15] can: gs_usb: gs_usb_probe(): fix return
 value check of gs_make_candev()
Date: Tue, 15 Dec 2026 11:56:08 +0000
Message-ID: <179733576863.3294.14356230641066028892@kernel.org>
In-Reply-To: <20261215115321.429216-2-mkl@pengutronix.de>
References: <20261215115321.429216-1-mkl@pengutronix.de>
 <20261215115321.429216-2-mkl@pengutronix.de>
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
