Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518502;
	b=0wnbXEgpz5bl0Ien2cKfA0slQHZtLhe5UXHQ9eqDb6x3AC9pAlQGc2N034+1DtxBhp8z
	 H7jfcdqo47QEYh1OIJFNfZA2UKPtTEcTqBMHWkWI6VY7TQ6gbY99QeZVIKbJ7Hz7SLHF5
	 1A8U40fqAiRVelc40K1DByDJc5Un+b2rJ+NtPSeo9AkZIXQNeY4I0RwNOKTQmm1Z1vKwL
	 Yl9jiDhZ24Cm1rknMnEN5Vz3epLmTMawkwl2Ipl1I9oibXAGCgN7H7Ovl3C5fNol1a6hS
	 IRVJePbM03Z/Df6A07Dp0Z3hTs+ITRs082ZEeInDWpD38xRnyd+GneZFlCuYKsen8mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518502;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/J5pXuqjN7CH5kvlp+vdQ3RRreU21SyKFtH6VMSGgKA=;
	b=tNupZIYfCU07NMq+DbGq6dOQPZYMFhNegEovHfMJe9r6KQZAZYlxVVZL7Gv7txrdElmB
	 bTghwSqbM+YoAU8brTKMQBe+MtN3Vqp4NQldrOxyfpmmF4p53EAadXoJSJMzO3W2mFHWu
	 LN37KEoCXoZnCWAILd/TckzmanvaEZLIWntpxn7PZ3Ve/p9QIw0EAs3knIehYlII8YjY0
	 6xq1blOPoTeGBLuq54u7r5bHmKm8M542eT2bK9qF+QLDH98Y4dhwfeirPCfPOvqQv9L4r
	 LB0Ljz7ox3lAo+M0A2ElkU5XVtjjhzAPLjhhQ6GvT/djf21R0eMH0+p3GRVJEsIICIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=j+1fGYtD;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D89606A323
	for <linux-can@vger.kernel.org>; Thu, 17 Dec 2026 14:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D89606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=j+1fGYtD
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:4eab:56c7:78de:7f5e])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 0A5695FFB1;
	Thu, 17 Dec 2026 15:41:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797518500;
	bh=/J5pXuqjN7CH5kvlp+vdQ3RRreU21SyKFtH6VMSGgKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=j+1fGYtDC26cvsRusYQMr/9scU28dc3SArt13rUWVdRanbQ8Hu02jwxPTTHiTcyja
	 ufaMLOBAlNxdPmVkXArbsZ2MEi1cbuHph3VOdQAXqfwSbBEN2msAgJTFAx5hQf2f7S
	 UdvDa01GYjZ6vq2fpYV6UDr7aJxWzlbI7vVTudkqnGHeMeYvVOzY4/FAiFYRkVJ4ls
	 NwuxzWQJ6dQFo7raFdGW/Po4l+6l05xk+aByHUWugMBWsUtFyCmUyD1/rxdPDUIlWq
	 ekWYfA7fF6wW9lOBWYV1tr7y2SuxkOzFwrGhuHu6Lhtw7NwZ48eA7Ze5eRrQgM/3II
	 tXzS5tLtuLvUg==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: sashiko-reviews@lists.linux.dev
Cc: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH v12 12/15] can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID
Date: Thu, 17 Dec 2026 15:41:10 +0100
Message-ID: <20261217144111.81182-3-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-275473@kernel.org>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr> <20261217-canfd_check_channel_idx-v12-12-adc1da3ca7b8@peak-system.fr> <sashiko-outbox-275473@kernel.org>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 17/12/2026 15:20, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should this return -ENODEV on disconnect instead of returning a fabricated
> channel ID of 0?

Same point as on v11, answered in the v11 thread: the PCAN-USB command
helpers have always returned 0 without talking to a disconnected
device. This patch only makes the value returned in that window
deterministic (0 instead of uninitialized stack bytes). Returning
-ENODEV from the ethtool EEPROM operations then changes their behaviour
and is left for a separate linux-can-next patch, as said in the v12
changelog. Not changed.

Thanks,
Stéphane
