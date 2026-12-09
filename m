Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850650;
	b=XoCb8Nfpg6PDotmzGESQ64UuzdY0pEh3LZSo6vfcSCmNCn9wa6WaJcPR8h3idEZqJRvY
	 3P3Sd9kMEmjOCCMryzfj0ZlF98mf1FVcZcYojjqfNvYC4JFG5zZSs8SQ9NK4xcpIF4nec
	 G/k+sCgVd3R47q4sp9cTK3K0tDQka+BC6cNSvbeyDkY4m7ktKzfT/8+C/uUfnAS7pqDIn
	 EZ8lcXQWEUpUvtEfpy0cOdpLoOi51RtpTVUXu9BpCMx5rU5xwXUwwvc9m+dcoBpjeO+Km
	 GwQzrDMuSWX+5KW6BmNTo0m3nMW5bcuOm8mcSgeBoAv/GxIcVEyRm6X9fdn+gD/byRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850650;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/t46+rWhmpA9BiVoVB+d8Km21ZoA7EMyXcsJ97gdrYY=;
	b=k7QNwrExFbE1yP7iI4HFaE1+PBNX+iTMF9WXTYPG42+/OmuHY2zKK95G6C7UtRiIQbGw
	 RSuPG1cXiKIAFSPUxxDfyjfKpNnt0aifXRz9/ve5xoHFrnEj4gcgopBL/NWyRcamXRXyM
	 cw3h3uEdZIbKuiaO4KYQVJfu7YyOvCfuejUYIjjI247mzEIN02QaqRiQI/drcb8SvQEhD
	 0EPC2W8kr1NrGPb6p/557SwHyLGQJ90uXUQuyRpwF0gC6BFZ8O6MDnFJ8xHR3VX2XMAV9
	 Bc2iQ3H6BOp71lZpktkFGvP0pkUagEtgK1kzZeUB+3fD6FbG8k4Pt4hzKln55i+2o6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bb3Qywlv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4BE606A685;
	Wed,  9 Dec 2026 21:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bb3Qywlv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ABFF1F00A07;
	Wed,  9 Dec 2026 21:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850650;
	bh=/t46+rWhmpA9BiVoVB+d8Km21ZoA7EMyXcsJ97gdrYY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bb3Qywlvr8T+s8y6KCNmd211tZoFOKozcb5s9nY6oaC1uUaqVrA2ksaNjwLmA4RbI
	 Lg4Q1BEGwcjCSm2SYXpuXVX+FbOzJ0+0YscIAAvhIxoG5wbDyjkJcSHHkCazHb9fXb
	 s6CL0rHfW1tzeiWS7nnyaphu02QL4Ec+fHeY4F7FJD8GREHIA1g+OIv/A2ktMvig61
	 kllG4gEsHCCHvhoUvKsDN14K36d1iu66hRC+BpQlJqUCWIERufRZOfRmdisfY+s/SQ
	 WCLd6vf39m6pUaAf3l7TrbknuZ4hbTg7iivMIoLBdkJrn/Zfq0JEu3leCEfcccDx3Q
	 G5rqKba9cWBsQ==
Subject:
 Re: [PATCH net-next 25/33] can: isotp: check the data length of the last CF
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Wed, 09 Dec 2026 21:10:49 +0000
Message-ID: <179685064907.3148.14189207522148187201@kernel.org>
In-Reply-To: <20261208203310.3507667-26-mkl@pengutronix.de>
References: <20261208203310.3507667-26-mkl@pengutronix.de>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message of "can: isotp: check the data length of
  the last CF" contradicts its own trailers.

--

can: isotp: check the data length of the last CF

This commit tightens the short CF check in isotp_rcv_cf(). A CF shorter
than LL_DL is now dropped when the missing PDU bytes are more than that
frame's own payload (cf->len - ae - N_PCI_SZ). Before, the missing bytes
were compared with the payload of a full CF.

Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-16-9048c0f3919d@hartkopp.net

> As only CFs that do not comply with ISO 15765-2 are affected and the
> copied CF data stays within the receive buffer, there is no Fixes tag.
>
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
> Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")

[Severity: Medium]
The commit message contradicts its own trailers. The body says "there is
no Fixes tag", but the trailer block still has a Fixes: line pointing at
e057dd3fc20f.

Stable and AUTOSEL tooling pick up commits by their Fixes: tag. With the
tag present, the stricter check in isotp_rcv_cf() will probably be
backported to every stable tree that has the original isotp commit:

    if (so->rx.len - so->rx.idx > cf->len - ae - N_PCI_SZ)
        return 1;

On those kernels, a short CF that is not the last one used to be accepted
when the remaining bytes fit into a full CF payload. With this check it is
dropped, the next CF then fails the SN check, and the receiver gets
EILSEQ.

Should the Fixes: tag be dropped to match the body? If a stable backport
is wanted after all, should the sentence about the Fixes tag be reworded
to say so?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208203310.3507667-2-mkl%40pengutronix.de
