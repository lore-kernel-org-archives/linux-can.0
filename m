Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060235;
	b=Nr78MuC2DXMsv77m8egki/hPzwYb0HVzvcGCaJiTw4RSpgeno3SghIW7Tws5L9If5CLG
	 uujBb0xwsUc9hxs1PU8T0RUCVbkBOyrE+n54lkvzNaPmWHMdA20df/F4Q3NFmOW3l86PV
	 jMmzsTm+fN9jYw8Y/6XKnz25yBwXzvipLuSMuIa0CjXbUuI7ikuagbN+6Q3MUKHXwuHFU
	 VZAaFls83AFHO+flD1UPEleT9RHUvK/hqmSvuYY1zhD1G9hrurGfkPo/JN0eFJAdPJ7jp
	 05ByBLjW71CXk5xzuZge1B9wWZ7Mc1gOjtCw++QA0OcymyoBgh+T4I5fILuM0DCvyfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iT2cixt9ar/TW761L9/3hNMeLnMTXrMlgIbubYwzogk=;
	b=FsI4vQ0JQ7VyOPYG43Ql2V4Vx6AoY+6O4cUqYPxLrBM96SSPm/NPySuDDGv4qRMzD5zx
	 CyJmBj8Ymp5X6tYkKfvkcU9ns5MhL63DJ1eWFYBdMqyQK7VlwamlDDlv5IF+l/4b/k41s
	 neoVA0QZJAm9udKZWFzr95BTOhabUBD7QzYZJBrEXKL4NmTc74/QgckHND43ELHt+2w0d
	 mjSBNvZMuRYmLt40DIRiou3Z25RD7nZ5WxSrd8S32FJ+w5Rx4YZjv1DPnTMEPmF1sU9SA
	 9xfmeMzRKppaJEys8xcUObMmOwk+4+4vXJuRSw/7PFbNLYFqjzkofYO+AgDZfC5ni9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=bYzyKm1o;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D38606A334
	for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 21:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D38606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=bYzyKm1o
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1415162f8f.3
        for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 13:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798060233; x=1798665033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iT2cixt9ar/TW761L9/3hNMeLnMTXrMlgIbubYwzogk=;
        b=bYzyKm1olnOZO89DKf2ONooJTMH+hXLJPKSAnwA+kR02ya8qH02yJHLg6D//7olHXx
         u90EPc52DPbYKQ1915+dW6UH2owZ44CTNik7NPFeACYJQEXrEmudnplbiiksb5z5/J9S
         edgWACiggTkATpcuc3Y29T+MiIdngZRkbkWpUjXedBCt6ztfKc6qt0fmyxIILR21fPoT
         cmeOJR7DnNAtFi/qEZOYaBN8AFqorY1SpoaBxjMsi+oavDjK9MJFBtrxAhKyF3UnHjnm
         0ZlFJlEM8mSn3e5ktfBGgEtcrGJ63pP6CZ5EfJvomE0yCNV1Ex7JuDm8MWrwCHHTGOni
         +4tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060233; x=1798665033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iT2cixt9ar/TW761L9/3hNMeLnMTXrMlgIbubYwzogk=;
        b=lgn1x3I0qmYmSu/c4CaMqQ7ABxAQGqAn5xDbJhUY9LPBNpgM3axBVgnTkIAwhilJAt
         md9P5x2J6yTYrcVkdPn3u3dmJVE4tS9FkE2X4r8eJYTwq86zthcWl3MHKMisleajzb03
         Xk4qFWBZ1w/ty5CDXkls6zYpEKGqVc22EuzDh8QHvEGzMoebYTmqseVNFdmthkxw7BlQ
         53vKCDkbtHjVs2M7AsZjjuA1ZBy9BgzH59pa3SSYIVdjJlHqNPgUbFQbWix1/Ef7XQg2
         iky6NCVYsp7marV45WY7f9UCMhOyKZCDANRklnHXamNy8et7X+YLcEzTezUYmtmzwxWb
         Va3w==
X-Forwarded-Encrypted: i=1; AL+hErFQRUEOa2NrJwPAsgSqgeIrI+Cdbc9/ARgzvGtzpe50sgWhFAaE8nRCv3nfcHfMZhkFLwZLNGovFmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDxNtoxfvXVH6a6KazLNZT22W8ZqKHjLdD4jKLB9QeUoRRYNLM
	3lhJqCTjAl80udcPgWZyltDiuSdUlDM/SrXnZ2ejhbmS5phi9XABZCoFROPT18gWt2g=
X-Gm-Gg: AZFdTZeX1QgrNi88fHjpXFxu9X0auVWuhrmJnjkvrx3JNOT/IOt17SX6lj7IrUkD3kC
	VIlrK7D06SY1QvdnqgHS7BneLoaeH88P2bX9XPXgSsK9gz1+6kg+aQy3pSZrK7Xfa8j/YSNZmKv
	ODQZJT7UbWarmydAjNSS2amk94RzY9U9qZjyuvKi+56Ntj/7wl9h3pkj6ltr4bpqStQP0QRilTT
	hg7E7ZBLLoXd7jdVaZJzSJiaQvebAPCMSHo+11g7zE6oKrQFBSXeHIErCHLC5BeWyt4Aj+Uw4H/
	ISTVmz84MRqaSVPur6rM9eTtHSlXcJiBNufGIVtnSTljHFihBY9Aw5Rl8fYJs/BGDCJkX40Ig09
	+iZxEI8H+fNxyB9992MU8xkZrq6oD864Bl9bTaUHFE4rVXSKg1p7gohRIaVjEYCe0wRy36RXq4U
	6aLrJrTE3iY7hYROau7E2Vh4tLsi8u5L9cBi240qLJZh6rNf8F6Wb/oCfnQe1TKdmtDu6eYBrCE
	t0QheINNUm62AVgLcn0dghbDPQMuKzgs6/WkDIoKnkvuGn62PfZDuWEqymj2DXmkirQFY8/d34n
	4WZ7Tpg01yCZEL393BaBH227Rxl30BTZ3WYQ3n8PpgiwAKZZR0wyVwva4t9VsYOzQQ25Twh63+M
	ZJP0jI9VH9ey0ZM0RmfU=
X-Received: by 2002:adf:e00f:0:10b0:4ef:dba9:fb42 with SMTP id ffacd0b85a97d-4effe7bc629mr9589927f8f.34.1798060233632;
        Wed, 23 Dec 2026 13:10:33 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([82.79.79.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1601375f8f.5.2026.12.23.13.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:10:33 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: mkl@pengutronix.de,
	mailhol@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	kees@kernel.org,
	gustavoars@kernel.org,
	p.zabel@pengutronix.de,
	biju.das.au@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	tu.nguyen.xg@renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-can@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 0/4] can: rcar_canfd: Add runtime PM support
Date: Wed, 23 Dec 2026 23:10:24 +0200
Message-ID: <20261223211028.286504-1-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Hi,

This series implements runtime PM support for the rcar_canfd driver by
moving the control of the clocks, resets, and IP state into the runtime
PM callbacks.

Patch 1/4 is a prerequisite fix. Patches 2-3/4 are preparatory patches.

Please provide your feedback.

Series is built on top of [1].

Thank you,
Claudiu 

[1] https://lore.kernel.org/all/cover.1795703576.git.geert+renesas@glider.be/

Claudiu Beznea (4):
  can: rcar_canfd: Handle close after a failed resume
  can: rcar_canfd: Enable interrupts only while the controller is in use
  can: rcar_canfd: Keep resuming the remaining channels on failure
  can: rcar_canfd: Add runtime PM support

 drivers/net/can/rcar/rcar_canfd.c | 243 +++++++++++++++++++-----------
 1 file changed, 154 insertions(+), 89 deletions(-)

-- 
2.43.0

