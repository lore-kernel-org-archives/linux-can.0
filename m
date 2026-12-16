Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417836;
	b=Vu19RtpPtQZY1iMGdu8Pl/vvv1INdDd7xukfiDOQ3tAevrji+WmceOmJ+NUxi/BTGpu5
	 mF7R2a4XLi5Ru+riin5H8RY0e9cemznWOattRgIIvMHjvINHFWlJKhbyQDdYZiyYuMtWw
	 AM1LM3JM8xQgKn+JD5lmwN6Lwnn0LUex7rzvuXchDpy5NsnhTJsbaRbw+W4QTCuS09Y5H
	 Kru24fAHpJWu5lx5DEXnoxNRGnK3mHtrHxxgYGeAwpcC+v+nwdp1SRWXR6CkPP7bciM29
	 poexXv/BAsDeA9bK/MTORKVfhWBAjX6STjDTC1kxHJGW+gudeLEdLrBUS43+OO8fsjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H8deQ1SXeIrfthTw7QC97YwqZxN2aGjrQL2VTEdmPeM=;
	b=4KkAs+0g1E3jtiU9L9tuQ/HrAlcPL4e/b4phhrROcug/NdbQwcgGEKJhvQcCNWcpVdko
	 6HCxuaBYwEFmpy9OXhI7SGxQE044ILXVuz8LOdmKTMa9NDjHyZCxjRTihzmbm1SFvloOF
	 L8UzkYYXKPi/4e74YCrmi6RB95iJZpW5LG2QuTXvxgfMVMlvNiG+EfRTxbkMbkgFicEnj
	 DWRsCd74FaMgw7sGOt2uX5afleqzRUZznXEQJmIl4esWv0UctEBtnKNAEUSLTyovAgDih
	 Uw/U43J+CW3Rompyk2VcOCgLLPt433G5W6UnYW0pMhn7X9eSBRT45tGjQ14ze61d+Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Py2kYhUs;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77DD606A332
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 10:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B77DD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Py2kYhUs
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f1d18fbb98so13880805ad.3
        for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 02:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417835; x=1798022635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8deQ1SXeIrfthTw7QC97YwqZxN2aGjrQL2VTEdmPeM=;
        b=Py2kYhUs2Hd0vk73AegBvmBSHNLHqmsS2XDSqaJhMjXUKGoYA7M8S0AKR5S1lvssjL
         kkLuvAb1gJ6iy90+TTgx/yxiGIOFJgyMYUiqYbgWOVS1r0OEklcFbhX66ujCP2I+SajD
         nHHJWtDMoDriW/9T2Rh1UlLX1n4BTvucaEo9ZvYUU4ZylIwpcV2jMMC2ZO+0rQQcZoik
         l/pl+2PfaUy6/I40AulZIKFXexb1IalLR3Hmtyrv/QDOATa3DtIWICRTKnPhW3QxV3SS
         deSUs2UkqlFchOR4hEu6If4r5v9qrQW076Gt6UYKH+JoKMPCUqlbB/N9ggQSOQPdfpFw
         RvUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417835; x=1798022635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8deQ1SXeIrfthTw7QC97YwqZxN2aGjrQL2VTEdmPeM=;
        b=YqNAF7thh6rhx2fxuzA4/U5K1FC3Qn4IK6H94EbuTOBMh1BDP/po7dC8IhBzBR4bUx
         /kDbJwwxCj5iS3o+2J6yc3nM20xovOmHgu7MLRFgYPvuj0B2q1paIxLhcp8d9iu5gHu0
         nvED+/aErLJgTYV1Q4zoZTOQxbsri7oht950EJ1JdJF1v9/iW+AaSZLItMcfsGvNuGgj
         Ey+5JygyQ/4CbRPKPMg5sDoDRCREjzMwrQrCYpbsyl3rx8QHg3wti78yEe2Cs16QOzP0
         cfK1CcU79Q2RtYHI5J1BSwCL9gjzcNgsNKntMm2MWoBxf/1UWEaStSGGMuH+QKYpK/4D
         Kr4g==
X-Forwarded-Encrypted: i=1; AL+hErHFdJ70GVcsoT1OBuBUbMg3eWEs1eIbBqBi4RvXciiQwhoLxG/mnP/f5ilvOhcU3Bn/eVQoGo2/Dp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uElFWBXAuDHmQ3vj1pJ9jS71cqSJWAbxM1XeIuOl8fjVTXbLcQe
	cLYuKmSEXttQuXohVP3OMed2Fd6JAxlfCLbgFed3vSnWIifW/zshy/kA
X-Gm-Gg: AZFdTZdA499m/LuI4jGJ2+9NPsAUBpTjeUGhhh1foZWLxkg6KRwzHUkqo+TZk6tEJuZ
	hEohqHN5AWtRCSJ84fk6Cro7F4SzhZXH2wUjbuoNL1+kXK+pmVcl/EOQX1qaq1Q20SGod7eJyLW
	eK4l2j9bivLn7QeMoBZuykmtbILjS0ovsUUT3SeKtjkg5x+4sKG7arVib3bGYGWM580KjSNLIP/
	qTn4HpoNkDgkBHFyMi4rMKcQjZU3hMBvdT66kJiQbuHfBDp5GukiUIn88uKr5pzm0i4upu1XMiE
	jn2/CJKju4LDCltewNEvayUoC+qAekf0Uel4XRVpsp76Nby+QGMOVcqygorZMawfjs6cIqNUuP/
	rwwtHydzZzofqxMxB6hc/xsVKbjh5HAQcF+9GQaG3dB3ZhW2h0CCG3gMW24H+mlPA0oLZZaiqJN
	tiDEn48RtkU8XiFQDHPWQa8vqSYPzLgXTHicHqCsZiTB8Wa1Cd0VZD5r5fO24yyYAOQUAirT3R+
	UvsqnFlV45RXsEBSruLbanmBUE79t1Bd2/NKRcMH0F3qlVM9XhDOd5Sb6LNdzRM24ZaLUK3Ikmr
	XKJyaz7a+Pq8Gt2NW5ygQXBgPrOcL3YGSwnAgCjU
X-Received: by 2002:a17:903:190:b0:2f5:317:1619 with SMTP id d9443c01a7336-2f52126a2b1mr16981995ad.44.1797417830275;
        Wed, 16 Dec 2026 02:43:50 -0800 (PST)
Received: from iris.. ([39.183.161.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e5bsm44058245ad.15.2026.12.16.02.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:43:49 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol.vincent@wanadoo.fr>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH can] can: slcan: use spin_lock_bh() in slcan_transmit_cmd()
Date: Wed, 16 Dec 2026 18:43:22 +0800
Message-Id: <20261216104322.3325478-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179734360494.3133.6938330863832771018@kernel.org>
References: <179734360494.3133.6938330863832771018@kernel.org>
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

Agreed, thank you for the review.

__dev_open() runs ndo_open() before dev_activate() and __dev_close_many()
deactivates qdiscs before ndo_stop(), so this fixes the lockdep IRQ lock
inversion warning rather than a reachable same-CPU deadlock during
open/close. I will update the commit message, remove the inaccurate
"before netif_stop_queue()" wording, drop Cc: stable, and send v2.

pw-bot: cr
