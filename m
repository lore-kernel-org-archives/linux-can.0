Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471350;
	b=r38QnWk06mW2btcMKIUKL8oDtZvtU+Uvtuk7sbHDCHKVqTBVy9pl88G+3wK0pGNGJ791
	 4j8KrbXdKzNUAQwwp3hWCQQjHJnPgU7t3+88/7LNPPkO/ueSI7tSHNpc2H1nVz8gd5883
	 A75GxzWnZ5Nqdy8tyq7auduM/OpnLCSGO7yk5kqTSMcBjwBBcZXVEMZI17rgkW0G1oe2O
	 YsbAHySFiak+fziSt5v3hM0SpUeRzMWi4LhSQNXV3o7IVl7B+iXzcLULD1LIxnv5SQXPr
	 q5lBFzz8iQsuE6Uz+86KJnlwrSZieYVhz55J50rmsWHNiDUQY2OPVAg6VoNqaBy1mAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y65a5zpK/+iZQ6JH1z9AmAGWKn6gjrPgFsMJM7jNJXM=;
	b=sgInWefDmMj7Kurdxg7/58dCuo+Sl9uJN2cq5pdKm2amuOEHO5e09h68x67Q/5qBp6Ox
	 uX1qJS/Nwu62zzbSV9tbFJmNUH++JIrDYfaczQt2wUWvkLKapiNY5stkuJfJ54bRqfVXk
	 3ZYSees8VybfwPa2YrLZaWcfurqozEhK5gO0Ue9GrKeY0T4gxrwdejLaxtEafbesQ2juc
	 gigIzLcRwV/X4ydQSjo7PtTiyev2SSLlOUx1BcPvzOvIiA1H/0j1Ylx57Y6+KaQVSq2Hr
	 MzUQpFPyciuayqQaCgy4MYixB0VJ/k3L3dpEjpnKcmap40AhoBU8KiJzWm7v512bs9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lsy1CFAQ;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1380D606A31F
	for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 15:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1380D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lsy1CFAQ
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so5567101b3a.0
        for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 07:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798471349; x=1799076149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y65a5zpK/+iZQ6JH1z9AmAGWKn6gjrPgFsMJM7jNJXM=;
        b=lsy1CFAQZzvQlI4M90p7a3EXEsSR/6ApEDr5VCGxDQPIIAdYtHiudsM6Dk14WAb+nV
         7pUMaed5UkA44bHYnYNGH7BbFy7BqWOXulebWqU8xlnwe2yugCueOTPUTo1C3bd8/U70
         WodtE6vvgop8u2LMnfISGBGFV7qDoH2C5kIaCnkGw6gI6huCYJT+MHVBQtGqcopojQio
         fvtZvHMQeOXqs/3lPGrO++bgV38grrn86G4DlHZ56pXXohpJp+8VHzOtUTDJv6nK7ACy
         VcjlNBUxwisDg0hCGJ2PRbw+vc5/qFw/LNS+tITTJ/TnMN5/YPrYSsDmPLVf1cx4uD+/
         CbmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471349; x=1799076149;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y65a5zpK/+iZQ6JH1z9AmAGWKn6gjrPgFsMJM7jNJXM=;
        b=E8Ee9Pez598kBAXcyrQ65X4QY1CpUJNk8eBlUS4ktPmEoB1S4prGTxI2c36SG0SMSM
         io90aYGclqMSpljSYpSBLLUQ4hFr4ygkpiRhs/Czlv0hfaFSR5OqMi+SdFPh8MDXSo0l
         gFIJ5B0/6QiWQLIzBovbr+EGuBTXv9xWdqPqI1zlWNcYBWtMTLds8HutNky5+Sj86fAW
         3YEvwB56eTt95YhjTQ9DJAv9rfJO1lnwL6QMWYmfBWAEzl1wPgLRRhJGSVziwnX4VlNn
         /RHgpXBlZ+Sel5EaQh55okb3iQ9PY2S59ZnlEslR0al7JoufQeGIb3a6RcAnpXDcagTF
         ehrA==
X-Forwarded-Encrypted: i=1; AL+hErEzqLmnwK6bkTUSyYqc3lLuJ1I9zuAtGa+wr20VA4zYXX686EPy+rHxLYqdynUQ3BzhSWC70V0pH60=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfmJqRZVLc5vIKyP8RtwgYSSjbMwDONmCJ1QXt8SY/FuTv53Kq
	TLdTLYG9AGXUuTeVIb0QL0CpXZMKkzw2VRZvspKYvmq1ecAgrf7BMgDEKriVIA==
X-Gm-Gg: AZFdTZczaime2U9X9Co0CFrNUBA9mPprWuCh63KN+pUko67UrBuxDWlX6XmJGRPjIdF
	HyuiragtVDGxUwqiuCRIQlDfvT6CYTBAdtx133KJiCMV/sIaHv5In8PiEJw55DFQJvC2ckUBR8i
	ZF7l8BibP+V60e2kQYKs518ASauibrKbxyWEQjgejYIRzH9+00VS05lMpzrU8Nuiiq7GHk84G8u
	PWXTlasZqFErlh/TpnNm8rWp+r5GUZgqtaii2mAiFVQAByZa4D4q7HoR2LMe5L72aMRCVem9v6h
	aDCkT1Ae/n+L7tonRWHrWpKXGVjzZnggJJDSI4wMF32hGdCM5hwfm0VdeeE8Fay1xMsI6Trt1Oo
	oJzjrHPi/ltIryxnUZqosjEkgp67J91b7CVUNIvyw2kPmFRCPVb3vYsG5PZfqbkLBqpVEG7Dq6b
	q2SepnLR403/H2yNOCBCorXielwM75LbUsYR9NHEOH9YjIfxYfvz581PQevg/rJfGxAnR1RR775
	mYTg/UYIXUR7a4MPFjFvpop8VkyKByj+xVzixq1wKassn2jjtNNKpvriUQ03v+/AfcFBDnaZj/a
	BUDWGZrysMjO6nXQm8u50U5zpRfcf3iXM3ApFErLInT9qVx2sg6XX0E+jRNN9W0h
X-Received: by 2002:a17:90b:1809:b0:3bb:8c11:c7cd with SMTP id 98e67ed59e1d1-3bbbb5beaf3mr16237841a91.37.1798471349189;
        Mon, 28 Dec 2026 07:22:29 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm40223651a91.3.2026.12.28.07.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:22:28 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Cc: kernel@pengutronix.de,
	linux-can@vger.kernel.org
Subject: Re: [PATCH] can: j1939: transport: fix session leak when a timer is rescheduled
Date: Tue, 29 Dec 2026 00:22:13 +0900
Message-ID: <20261228152213.1684-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261228082025.468-1-sbfmt06@gmail.com>
References: <20261228082025.468-1-sbfmt06@gmail.com>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Please drop this patch, I will not send a v2.

The same leak is already fixed by Tetsuo Handa's patch from December 21,
which Oleksij has tested and acked:

  [PATCH v5] can: j1939: fix "struct j1939_session" refcount leak
  https://ratatoskr.run/linux-can/2026/12/18207260/t

I missed it when I looked for existing reports. Sorry for the noise. I have
only compared the code, I did not run my reproducer with that patch.

This was written with the help of an AI assistant (Claude).

Thanks,
Minjun
