Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446060;
	b=qywRj0w9+u2t3+Uu5r4GfrqvLwI4ssIO1Azx3NgjCeiu+Z7Bpragz60IifwpRgSyLoos
	 +wQHSNU1Wp5BAouIqnrJYHUmkZNFKakkYYcDOo7UW0mypnLPb6zSBZDgPjAt289pstJvV
	 uf95Py3RmYCtRXL8SCVXt6XD2FtmjNmu7ohqNNVsQaWjn6e2SQBhGXw0G4XCiLFDZLppq
	 ag2wPLaDdWwJWzNVfD3lEk4OgUxaniNfb9zX0nRTDVcTIIHfg1fpHgS/JTHX5ESyz+WRS
	 YPzj+p3yjwR/kZZCmy1ttb2Z6qo89rM9XGsMNOLH8J7YG52MNcwqlOgaF2twjg204Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3IK2TqD5tYdez7X7KgDy/DPjFC2EM9WT5F3D/VltmE=;
	b=34ABgnTYdxhWAmpzkD1iZorPAWL8kfG1UuRkb3j6XnnZaU61qXm/imLZksYL8oPCKUXl
	 a4dH3uvlgiu+hTv4vx/BYloSOg7AajViWv21f6AE37zXxTReiZtkihCvm0nNaGrKAXKIS
	 93qRiREc9vjYSU9JimKH6nBUlTz1yQv0JxEAz7f53UxxOjQrCDXSEKTo1VKODp8mqKerH
	 XhMHMvWEC43ettezVhh0P31j1L72UyayyT7T9jl8ucr4VEOFzdWTELhTRYkfOCsUoM8t7
	 GgAmJy9ftJvWOMkceXcexL0RsyTmGLjOsLP9iSLBeEC7wTBFLOfHZ1dDK8hP1zGhS2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zJjKw/Fi";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A72606A31F
	for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 08:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJjKw/Fi
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so2023711a12.0
        for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 00:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446059; x=1799050859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3IK2TqD5tYdez7X7KgDy/DPjFC2EM9WT5F3D/VltmE=;
        b=zJjKw/FifsuDzi1FEld4V6HJ4ofktWzSPtorp93gyp6L0sKcOhc4B1iJveJ2kaonTN
         Y4QNlasf3DtF184KzfN5dyizONFLt8XCuh6zMMbhWhw8PirU6RjSfBGVh8dzJtPEeC9h
         5D8xZglGPZCldXf7XORlCciic3M06ZGRo9f6AllCC+TkhRRen8AqzRPxDtXXatKtmcSj
         5Rl0T1mVdv54y0WHNMjAAeu8xL9ERS410zp3tj1TS/S1q3dids1tBRU/HJwjXaMa4KI1
         XFKegrAf8VLO+Bef0OuUE3++6MmIjegMp0tBRn8NvsclCG1GX0ZEF1G2b0ByCKSelFwx
         hL9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446059; x=1799050859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3IK2TqD5tYdez7X7KgDy/DPjFC2EM9WT5F3D/VltmE=;
        b=Ksw5byXeLz+CGH2WhR/dwuY2QKOmtV4PHX2MxF7g3jh2PWbNfEpyxQLVKHKfdsUwIv
         yWlNEKZpBxkRpJ/tOBhpY6dZdbJW6W1wA4Tc6H57Jf4YG68y1QtsiArBkS/YsIl+essw
         ry/Xdv/JRjXA+IRI2laB0afR/7QzYv29YKT4eXRboj/LTxodK/8nBfoQt27nvoC3eCEU
         gAXg6KPLc4qOqd9HdtJRau4f+a5LuU9dCtHAmhFgeQ1euIfSLX73tU6Bvff28wUVr4l9
         mbWp53jio5FKVVS+Aypjk9IHd0DgjlpnzpVTCF5uROHii4ajQY7z8yKDrr39WqbsPfkl
         Hq4w==
X-Forwarded-Encrypted: i=1; AL+hErFrFqQ2vDth/8PSE83acwGzU+dFpVfJ7zH7rPpFiYAdoWflRtmmL9+HCUGWUJI5z6uuSUKzOUjrgRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMDqJAYuHtLJhVnYX/74ht/QGDsTxRkByPzJSakzJpcYQ+oeu4
	/VLEbVWFTYTAV93oiOm2uYS15dOQm3+OzEudUmr5YqezX7JIeVslQ10WxSzgng==
X-Gm-Gg: AZFdTZeKUXCwIsBLPtAeTk2bSkq00Z5zv07M1Yf+vTOSM0zrHCkAK+f1M+oL93AtcR9
	C9NVj1kMmCt7wdDAbxA7l3lnOOKdjLGgwvKngL9sCnJR47dolR/pWpt2BvexVckEWMQAiN1Ko7/
	OA5hUM6z0sza2mdYhCKRYL+D0AOlr6mxtfnghuOSGVqsb3+YbYRv6ISbKmZr9hb5ljXTDHUYeoq
	krtNncQmDiYFagLKcT51OJkIvXvQgmYUIFYNWZqobm2ZaSxofO6nXCq31saxd2yZFf5tCCEdnsS
	OTvqWcb2Ya4XenfZpqJCanLHM0R2gckoys6NTnzOrZVnbrN65PLXRpdObM+Wmxy/GeDtrwHplQp
	SwfM2cKV8PwMfeF89k6aV5pxOuhy6z6zbW9sI7ed2csTcD82EvzBTc8gJA30kVDJdg79tR4p5dL
	qVV4qnu2R/Nsre46E6lHnXaHkmxqveuGVUbeqHZssaCF6d7c0oIdBREgh9RQxUdEVMg3y3dMJbm
	E14NyL6c+q6OKfYDBxc1FEkrH/xlGuMFfLlRFxlGTxIfa5HDEbBMtOCrkhtY9z6lrVyKjsM2y/D
	/BgA0bCd4783ywcG+6G41BQ6sxX1H5e4UEl4pxIFv/mEA5OGIF444GAi2JlibFzx
X-Received: by 2002:a05:6a20:94c8:b0:423:c8f1:656f with SMTP id adf61e73a8af0-430df3eb026mr15579192637.47.1798446058720;
        Mon, 28 Dec 2026 00:20:58 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a1aa88fsm3310676a12.9.2026.12.28.00.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:20:58 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Cc: kernel@pengutronix.de,
	linux-can@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH] can: j1939: transport: fix session leak when a timer is rescheduled
Date: Mon, 28 Dec 2026 17:20:25 +0900
Message-ID: <20261228082025.468-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261228071354.239-1-sbfmt06@gmail.com>
References: <20261228071354.239-1-sbfmt06@gmail.com>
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

> [Severity: High]
> Can this cause an ABBA deadlock on CONFIG_PREEMPT_RT?

Yes, the review is right. Please do not apply this version.

j1939_tp_set_rxtimeout() waits for softirq_expiry_lock in hrtimer_cancel()
with rxtimer_lock held, and the txtimer callback takes them in the other
order. I ran it on a PREEMPT_RT kernel. Lockdep does not report it there by
itself, since the nested local_bh annotation hides the dependency. With that
annotation removed and a delay in the rxtimer callback to widen the window,
it reports exactly this cycle. I did not see an actual hang.

> [Severity: Medium]
> Does holding rxtimer_lock and txtimer_lock across hrtimer_cancel() add
> avoidable spin-wait latency on the per-packet softirq path?

v2 will use hrtimer_try_to_cancel() and take a new reference only if the
timer was not queued, so nothing waits for a callback any more. This fixes
both points. I kept hrtimers, because the txtimer is also used with a delay
of 0 and timer_list would round that up to the next tick.

I will send v2 after the usual 24 hours. This reply and v2 were prepared
with the help of an AI assistant (Claude).
