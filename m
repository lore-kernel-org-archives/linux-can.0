Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756271;
	b=FmmmSAocHcak1cG2dKg64tUqJMzVGtVMMQnnaVNB3WrpshiAPEgtDFD/wah3WZwnDdfd
	 szbVFMhyFx/89A58nQhtbWoIhpo42XYfwXJN3VLOfyu4Q7kgct3K2hWOPXMF9wmsb5tID
	 wsqIzEzWkpGSOkJr6GUtCtZ4QX4MGftDry22FGsbyb+zDNkP9eEtTu7zJyCpyIwVnnCU3
	 srTnuvdZQwu9YJxr9QEqqzOmE629VQcBs3dG+OulHS0z209zCae5/ZLreI+pN78dK/m7s
	 xXhUo+bqOJ7Sq7nCYJI5tPuB20OlGlGZMbdOQ0g1F+DA6sE7zzax3dDaAYd2Rg6KCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qQ8zicxcHUP/y5mj47DQVJmDBMGT2ja4fqzcEt0uTFE=;
	b=c1TpVYHPb5b1X9DotNaZOdJys/osHA8Q1R7ICbyOijCD42KJbtiLeX2JF4nDf1lA6s42
	 ydcWRvyVCl771pUYQWKAXr+aQEZisOFjLFwtJ05m8AvbF9MBszYeTE0DUzptv40SWMg0u
	 X3TzvG4qTSouCc02OsKTl6jffNYFdV+P6DvHZOe2cGKabAvS2mNYp1uT5pginaOT/Y9iW
	 ipVcWVnmhjIcbR875NW8HHhEabm2HH1dCuzdnxYDkmtyp0aB0gRKJOUxl18M+LK4CbapI
	 of4GDJBWldWT76tEujuDXisE8HwIzhW5BsQ4ZQ43Nlq5cHbu1F2DzbL9Hua6CN3YTUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJEh6TE3;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74AA606A325
	for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 08:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74AA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJEh6TE3
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso1929563f8f.0
        for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 00:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756269; x=1798361069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQ8zicxcHUP/y5mj47DQVJmDBMGT2ja4fqzcEt0uTFE=;
        b=KJEh6TE3UNkOnGuQoxwaHvsPKC+bAtbmGS6hdbeP/3wsc3ULmip21+QABbkt/gctNZ
         wOJz9R2EqYziRM6S+S1B+c1UFppYgG9vpSB2rrJWL4jgrZtSua+RA5jyvR6FJgrJr/ft
         QavzNPJjUp4N9yyCJWxlKy8YQLUOlxppBQ3cy++QTQorJnSLoxsEx125h1AV2H5EzUlH
         +UDwxFKA2K28kjsjZsoiFZwwUX8V7h3nsqjBkowiecGswAoiKO3BfdEer0tnMgHdX6In
         caSw7kvR0lmULTAe//mbEqVyFGkSblOUiqNk1LhvDwpNAyVuZ7M9scIDe0Vax6VO+Wdy
         xSZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756269; x=1798361069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQ8zicxcHUP/y5mj47DQVJmDBMGT2ja4fqzcEt0uTFE=;
        b=OQCNPc1ZEvFYEv4y9ChN9jmnB1COYB3iG6sszP9fSkK+USP8vI2xozT8F+2ZKbjs6t
         4Oeev4wtXLMgjEv3Rvjws3h/HfPeq31A+rYo0ulrrYUIg67OyoMm/OeHFuWM0NoiLGJf
         jaxoxaWjn/lcGg/J+D9Z5e+25iLz15Eq1YDkfe7h6ik31bEl9SyrEqTHsb2IzUsN/w1+
         UDXqTe8P4qEeugK2umNkwF5YqbTsR1+VLJyUiqCN77JSIKFlN/yeFxhyIqyKyV7r4BWc
         rzf+gnrEfJdw7rstLbh7lbJmlPhoCtPZFS5tYmQuO/9bPunwGPA1rRvSfHiL/p3qgkO3
         bqGQ==
X-Forwarded-Encrypted: i=1; AL+hErEAuYYpRE3inQS6ynmcpRuFORPop0OE5s7/HDUnual99neNEUCZlqQyNsPOGcd0eyaf6j/q+a6IhNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6fc9N4uDjWTxd2hLOI4OmoJ5jVAp4rIPPoaQyjCvufnwqKLJ7
	25bL4IdHmAY1HeejgmGDxdu4442thP5mHl9UVLqfJ1NcuUzgw34h9gWj
X-Gm-Gg: AZFdTZe0yD0mhne3zUxuWY+CnjnVICprWtVai0a1nMnycmaQ62OU3TSRDWlGKm7x7U5
	SeDMmEmMDJ1mRkDhHeNIiIwK9k2krn8v2Qkbv7nv1/JkSuQqTAy1sjh1yAxSB+6lG06hCR1q/zV
	4j8YHJuA09PagooUcdaGWELEeXHNdolErkXfc0zOKr+ZLIfShZI6A4RqRJixSx/pHHjbuUMXLKK
	bpuJBNyznnsAHlDJfXeFnJsw3rrxzTRaY8W65pLB/Gqv8kiRymTFrIPXHLjnR+WyfhtUlR8Ui3K
	P8X2QgO7zSRIuoKB5yrWWvdM8Zx+emM/pd0Kg9/tFM1hTbL4gUacnf9yubx2SPHNZgPPaqCQIq8
	DTh6gNvwASfuMZ6tOSZWEY8SKkZmJBBTxrYwnxl3678WXKOt31Bo3YpqvyAnoB0pWHsrMHqM7VC
	3D73Tft3gJ3fVJxWRj5GQgofbN70OqtnT3lG9VUvZqv3kNepMRthiB+tNWW0P1y+3Bs5ffPBzhu
	4tg0aIwkdRzORmY+Ux49PFA2kjk79joLhU9Hun+/L6TxuVpt2SavszUYBu2GNTWCZaQei9SY9Ub
	s/e0qZR0PtBV3/h3VgpwJaCs2cW1+D/Yj+psLPOF1OLxGViCPpETbShraFrI7870XrC90AIc
X-Received: by 2002:a05:6000:4a0a:b0:4ed:ae18:d4c3 with SMTP id ffacd0b85a97d-4eee4625afemr6436921f8f.43.1797756268674;
        Sun, 20 Dec 2026 00:44:28 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm4703466f8f.28.2026.12.20.00.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:44:28 -0800 (PST)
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
Subject: [PATCH can-next v2 0/2] can: sun4i_can: add system suspend and resume
Date: Sun, 20 Dec 2026 09:44:24 +0100
Message-ID: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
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

Changes v1 -> v2:
- new patch 1: export can_flush_echo_skb() [Marc Kleine-Budde]
- patch 2: fix the races found by the Sashiko review
- patch 2: keep the bus-off state across a suspend

Angelo Compagnucci (2):
  can: dev: export can_flush_echo_skb()
  can: sun4i_can: add system suspend and resume

 drivers/net/can/dev/skb.c   |  1 +
 drivers/net/can/sun4i_can.c | 73 +++++++++++++++++++++++++++++++++++++
 2 files changed, 74 insertions(+)

-- 
2.53.0

