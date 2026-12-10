Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895513;
	b=XlgDAIx7FhZhMLRcH3A7SFnZjh7mhycJr+vd1iVdISBOJYlMGijWDbE8wOt1/eHTqMg7
	 t0a5dUcRbcVt4uMM/A8IV3kPdZxiotn7XDjVev+MKp6cMg/r6exKvlFrXOkUZ82Mq/y/P
	 A4fHdD8DNAviMNjU8PfyuI3uYSUr4/9mvPoIgVLzstzp3BcTPzNNu4XOkabmq+u1MrIlD
	 XDvC1EUhhfW6FIrT3NtNFLyJ54WQvqkdev79RwAxw4P9PMY8Y3FNv2Pac17apFFUzhnIy
	 Iie6EQmk2wmPLwGTAF/bzUpFOgXk8ZsB3vMQWrRvpLhNglByamP3eTRn5T6MGKIa14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=05l/lLUhGrtFvE/ruIOIzERt9UIr5dCyEyUDy2M+9JrqFkEzRQB0QPQ5ayFlXnAdpW5t
	 uQLR1Ta1rihnF9XihlSRwN6BIBIRUAERy1vcLbvQ3gCivUkYA7YLjk7Yjk0UIZtfarw0R
	 5wxzFdDvgGTu/A0wIAmBZYaqXFmZHdSQyR0DzQS4GBe+OmpbcgYe3jLDiZf35v+tRaVG6
	 KrE+DkzA3OLcnfWdBpI2F5esWltS6+9j0hTS2IehyGCBLnsILIXJ9bFbvqTMZLkMaoGHy
	 yO9aFzOdTFoa13E2/vzEkAgXMGZesahpIIrLnULaCeRrjA2XxX82y2l4bu+9DrRvzNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dz/kL4lb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A73606A323;
	Thu, 10 Dec 2026 09:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dz/kL4lb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4283B1F00A04;
	Thu, 10 Dec 2026 09:38:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895513;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dz/kL4lbvkTN2v0j4omi+H1dRhpfPOyBOm4OFuriu7RH7rp0RvQssHeHvu8dB0krO
	 SgtmANBnE9w7gFz5pULAfSLKmzGX9rLTMaVKeiLaYQAaUUn8KdtbHiKmPBV9AvgLwn
	 4hSP3YJfNhAX1H+Z7OYH13PilNzAU63Ev8ALCaaqOkBqLJrFLTbv7nUujQVInISm2l
	 YaClf4AAAS7P33Qmmnvqdd+3uuudNhJ4BAu1p5dDFt6b+ZBLpAminSxBAnY/65qJEH
	 N5RBqORzKiYpdf6PsJnRmUAY+Jc40d9sIO0GCScbwozd62oMijbEt3TEMZHJCrku/1
	 /GowehpoRCW2g==
From: netdev-bot+sinfo@kernel.org
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH net-next 01/33] selftests: can: install net/lib.sh with
 the CAN tests
Date: Thu, 10 Dec 2026 09:38:32 +0000
Message-ID: <179689551278.3307.15844000800617188314@kernel.org>
In-Reply-To: <20261210093211.3771009-2-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
 <20261210093211.3771009-2-mkl@pengutronix.de>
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
