Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937032;
	b=c8zobZqihXvbkCCZcE68HJheEeev8AY0Cdlf7xel4Q7mndts7jhyFtwyLXfOAUiWZGTR
	 w92wKD30TQJxM52o8j0K5GqvgrHkpE+EzOtJzncI2cfJwE55tefWY2qD3h3hQvb5tfl0f
	 iXLkUsGuqxywVhYHjuzKJhv5cc19OLb1sJLzO4ZBbPtvd8r1rSzin5deKsdjs8X9WQyNx
	 Ey6sl3vU2v2eS8KRDpZgLrBcxaJ3ep51FiBJJo1Y+iBWFfwT5o3lyp0NnszrWDF/opUkx
	 qPXafEO5ZpXYfqcjCIVEZtHxPo9UqxTSsdTxGEASskU43zhkO/BrDkhsCpEBnNz8P4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K472DACk6MKDiGsc+ZsQSHwf1mA/zeRoFF2rEVXhznk=;
	b=yJ2D6/4CisCYRmfmXEvK6Zq/RVd/a9Vf9L3wBmuFXC5T2aYgF2yvxNXFdgYXM8x22xVo
	 +a2Bk4qo/JIoxfAfy9xZnQ6b+6JkQUnQgI2gj0BUg/2Kwpg3l5fw8SvfFBItMarwJJ4XZ
	 LK9MB6tc3YuCZgaL4XduxHDMi+Xb4xEFGGPAZ+pno0r/CSTRjwz+jmAWgTZe6GHBuI07h
	 iJdokUWFHhEIfCtNeb5tuj2vQKylX5wdZSVV4RE/zI4Y+6ic/qvyz2FrGXApNgpTxjjXP
	 lUcMf44wET0RRNHHDfOA/wm8QbmBD7YL2p11EaPf/6yVaMlrrWcSE0Ln7q4f97fW6dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJRIyx4W;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C92606A333
	for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 10:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C92606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJRIyx4W
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so357481f8f.1
        for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 02:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797937031; x=1798541831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K472DACk6MKDiGsc+ZsQSHwf1mA/zeRoFF2rEVXhznk=;
        b=lJRIyx4WeYgayglmI1PF8kwQA21seAzC3NXRhfTvjjYuYq08CemoOYjxGG4/VzjkPH
         V9PnFshU4ZTPNw1X2BvJKm8PXjuZtaqCpQpaQwhqtccqrXTtVLivDvL9v89mWODmvhlS
         85g2W/UsgXaODqE+h7X7EieNhywUc0T2tvEjU4oNsmJsFZdltgMLTYc7Xjv7Ra0ugvWy
         WPi9cUlOqcoepLHU9Vbk6/ev8nkNie1tBcXQ4EK9wtY3T77Tx+cblH1duM+oeRVnlVvs
         zHHwXuRe1cu0UUiNkWUkesxFGqQDqA0k4wN5docNlkCIainbTb5Br3WJ3hTehiXfdOfK
         0H3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937031; x=1798541831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K472DACk6MKDiGsc+ZsQSHwf1mA/zeRoFF2rEVXhznk=;
        b=lpJj5HhS7NJ+opuuOdenS1MOyssn0bznGtetCd+w3hE+qIi89u6ZxkKdnayIiCxwK2
         2rX+7Sdm86MuqAb7dJZGpJnxjivfM+a7UWIICXgg4Vc2bqKP+/2GdFeRl1Nxx1s7PQoX
         2SoFlWmaCCEAhdioPxqmRWwYEii7fSDaNlaHAZJLd2TOcRrFZkE3Gw+fR0fFGdnRLPQ3
         0n4Y6ZdAlDuTHIuDBhInR8qswQw3o/zXr/sm/SzOu6JlEkFKJpP+nurswNydd/X93fYD
         oygXDR1cRJuyOdlQdSQzb7WYoNd360iHPPqoi90QrizSR2ovUQxnrR0DTbm1bugocdDL
         GO6g==
X-Forwarded-Encrypted: i=1; AL+hErGX4+yCIQ0u1oJYGKM83z1GBR+Y4gAuVx9ZQjNUyYXvDR94lt9uzY4gmKxUgITFBRjfaJac9g3Y9xA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/d+N3fRZW8grpikZ3VWzY8QG+GTvTT3Z9OqENY+9gDEe4eWp5
	KfMDDfBRKOMOdcB6Zqxj6xBMGHeZyIJfBNLCvio1PcLAzJrBgByjWAEJ
X-Gm-Gg: AZFdTZcSGZ3xaSvB2Ty57kGjFi5Z4qcpypSqan10GTGpK/Y7HJDmNJK5JvqURCHUMlM
	2E8yBPnupMaqYwylCohA0W7z/AyHL9F8/5t97mA1padTbNNydvhXVi9QMM4R5XVXo4viMLmDnTi
	2i1yOjqON/UZ4pHJMVbBwan3vx2yDKoS3L6m3Qqr5KTI3KPwtUEGCJ+ZEwRGLqz9pLiRL/Nwcbz
	Gr7gSRPFnwD4SWgUAZwWk3lV8mpso7Uw8ewMh8z519ENjp2UXxa4vw8XS5jGff3FZSd1emptPwG
	vDQy6rqBsa5pJZalD6r8F1z4758ofo+WgNp2+6OZquOO2F06MpWnCBnawDx4yQ70hkyYqbTFKdT
	avh8l/fll4yPpoaYCRziuSMjaEEXXOoxH0UfjPTvv14fc8rpytBIVBYW9FsgM8VGxeitxzQzEPy
	HBtt5NH2HqiKC38p5iEPfX9iQURjIr7cHbb/ZpbmJmYnH1zxi78Z5j4UPIkeSjcXpgbmOELiNJ6
	2LVgAUnduGPJRoT2WW11MMUx1hT1JFA2gY4l5gHArJWxXyuNlAHJ9weQgQ944UXEwwzU0JFzb8X
	xiDKJthtm/Jj1+XSwLE6Z8OFLgQcFiX6qChTtbL7CmGn+bYOhIZVUTV/VsTo+PObXIcxWkmU
X-Received: by 2002:a05:6000:1889:b0:4ef:b21f:b240 with SMTP id ffacd0b85a97d-4effe7bd1fbmr2829625f8f.40.1797937030794;
        Tue, 22 Dec 2026 02:57:10 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm5443184f8f.47.2026.12.22.02.57.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:57:10 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH can-next v4 0/2] can: sun4i_can: add system suspend and resume
Date: Tue, 22 Dec 2026 11:57:06 +0100
Message-ID: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The sun4i_can driver has no PM callbacks. This series adds system
suspend and resume.

Patch 1 exports can_flush_echo_skb(). The driver uses it to drop the
frame still waiting in its TX buffer, and to count it.

Patch 2 adds the callbacks.

Changes v3 -> v4:
- patch 1: add the kernel-doc of can_flush_echo_skb()
- patch 2: start the controller again on resume, also after a bus-off,
  as the other CAN drivers do
- patch 2: gate the clock and assert the reset during the sleep
- patch 2: abort a pending TX request before reset mode
- patch 2: enable the IRQ after the device is attached

Changes v2 -> v3:
- patch 2: keep the clock on during the sleep, and only pulse the reset
- patch 2: keep the queue stopped when the controller doesn't run after
  resume
- patch 2: re-arm the bus-off restart after the device is attached

Changes v1 -> v2:
- new patch 1: export can_flush_echo_skb() [Marc Kleine-Budde]
- patch 2: fix the races found by the Sashiko review
- patch 2: keep the bus-off state across a suspend

Angelo Compagnucci (2):
  can: dev: export can_flush_echo_skb()
  can: sun4i_can: add system suspend and resume

 drivers/net/can/dev/skb.c   | 14 ++++++
 drivers/net/can/sun4i_can.c | 86 +++++++++++++++++++++++++++++++++++++
 2 files changed, 100 insertions(+)

-- 
2.53.0

