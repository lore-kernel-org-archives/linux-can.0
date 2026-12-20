Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764105;
	b=Uqx8Jp2Qrx/fuOWol9H5+ldbfme/CVitCpsSAAaCMstyUSHjoyzgTOq1LLDR0HXYJuo6
	 OeuHgWDhZviN8pEey1bOSabtqoCduukFJTBIzaq5WW60s0kknWPZQIGXbYGj4CS+prBbm
	 5YmOiYFnMcvPEBs+ErznYnm26drWzSxRwHjnPU265w6YmImDRT9oD4dpVhtHJvdibaakX
	 L/0ckwWuHFae2FYJX/h8rosBlMlj6hReohpw/pbzxad/ZcYacij0NfWd2vg6ZLMSEm2IX
	 sjEHZK0MIMuAs0OPjiAuaLf3gStQx3/lHJYW3A1Y6V84RTAftqdXyU5Ue3L57qtwHCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HGF0biNsv5TvC+9Fo+kpE3+W+irPXK73QKp2a2rjuoM=;
	b=C/oYk+n1n9535mdyS+At/P8+rPf0R9mhJTPLxS8Dx/QvGsIlHeMVS1oVFPjnp6fFEwkz
	 cQ6bY/irHoREM6xtqW+PiT9o/Eyx7VUtSga2wXRIw0v3pigadQOh2GIgmpOjyZ6gEdbYh
	 tAQf54/rNhqIJeaw3x8RfYFB9x6htdMxFMihe/e+Ff1Rp1QXaDZ86iTIRRRH2uMIaA4is
	 zNVk1Cm5A+zOqbYOvBfpws5K6jwl0eVLA4NyZQRzNeQxKAFzsxtUgwsVPVxKbbataSrmX
	 XuGfuXcFHd4NyR6neefS2tN6DpA4s/hUUXbt9++l2ZPpUGn5pSScCelDw2jGRNkKKeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjBn86z0;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62944606A325
	for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 10:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62944606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjBn86z0
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec860521d9so2755111f8f.3
        for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 02:55:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764104; x=1798368904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HGF0biNsv5TvC+9Fo+kpE3+W+irPXK73QKp2a2rjuoM=;
        b=sjBn86z00KMCcssR0Kcp03AOcC5MlZeY0Egk1eO8te+7FkqQ9aOL8N5wh6rbwJId9f
         7M3saT5kVLnDRiqV200yQ9AThMLD9LXANhyJrICGezgzYtlvRzbq7Xj00Qyr0KkF8968
         dky0tHpoExkkDqExurvbbUVsXk07H/qApGoMCsI/s8kVqGCkuNSrOnFRPKcjGPj6yxHq
         Fk/SKah/bkLxMTLwZchqPe+xLhAiO5H8SLf+LizNYsdpLlVuDlSrzet62KBn/npbsq+C
         HXuNLHx9QxJW8u9Bd/juB8frZto0m8oJdGlkeg5CjSBCtpGDPvvHNBJUVMZTlXF31zqA
         iJuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764104; x=1798368904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGF0biNsv5TvC+9Fo+kpE3+W+irPXK73QKp2a2rjuoM=;
        b=r7a7iJLjnIEBdyNABfx7Uh1ii2xGr/Lgo4Uw49oHjJsQc3azQyxXeLFB+8W2ycjUG5
         GMfk/rPBIeHQ0WOgZacwHGls2Wqwk7uOcPlRCwkFkJnyBI0ZCIgVOe4HrBYtqGa7Cv4n
         EH6d3ZSuKihSt5CFfCpKPZjtxhZS+7ykgaNuT2dMKG7+S7D9VNYj7yXFJK0zKZ8NhzhY
         2Av+tq6ECXnFYI/XfBenDAISXrwCEP+LlOfrWfITqukeUBH9dhS+cLdMGDO6Adktlpu5
         mDrGBfhSVseJtd2dSG5tx+VVsFVvdNDY/5T/xVDlqgUoS6CRRwonPFoWhKYdL/LmfTdW
         lAnA==
X-Forwarded-Encrypted: i=1; AL+hErEYfYj+PgETfcviPyw8bIBfbGJX7+aiUQ7tapAaCbtl85dt5eSrYL/wT0swuZ3CwIo1bYkxHYL4ZSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjH8HRVPR1GapdWWjneH9hdDLeQLgpQFhSKhfV/eImBvyWbAY7
	IIn69+S7Ky26uXXY9A35pJ3PZRkHPM7O415XmSB8MVjCrD4geAKaLprb
X-Gm-Gg: AZFdTZfDGrFtf+Io5jYIkbP8wi6k7ukNPyTvtAl/g/jr1O7QqBrNKZJjKntOFLJWcF7
	euSvuCY3kwdNusoSv4dDFVFOSp3YFZ0iWn2qx6as6RU8G6SRxxiLsHAGk+Ujor/tiRY0gpoemqp
	mMqZGlm/qWNrfJvKcwsxyDeWxapEfKWz7qCMXhsfGCjN1HaZUhKgrTBSJfmWY2SkftBGKJyEBu4
	xg+MBE6qUNETKmh4yof0srteeB9kR/7O7rXiZJiSA0t87J69hWOmW6bhcX9yzUFy+pbEdSVfXYe
	ptHF7nLwWQ4XYt3UtnE4hRvttGIkbAD2vKDDArS4u7wgN/Jt7QefChpRI4gQvR391INc+7ocH6X
	WW8Oi6MtjYF4iGaZL3b64R7rbIz565Tp5Rs2qAWAw3gTGZcIHOuELcuPjftEBCn/5KRnXfswMj8
	itRh97lYH/KPxgNldTJ59+J4BaLKZZLqWu+oVSmiHbitDvc+DvEOtvJJskXqrrU7ggQZ4g12bsZ
	Ej7sTSHtqKyGui5zNBXEb24xlymNNZJkigSNDeo3FYCqlKhbnYRMbOlKVwzQOt1EI5mt3i7/Ace
	DzAZTuz0ACvQjNviCTHLIcWWlyn81O8TrnWKyzCl5yB3fD4v4K3m+lz2x07gnTWfU9Go4ilb
X-Received: by 2002:adf:e8cb:0:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4eee1ec1c99mr5530543f8f.38.1797764103550;
        Sun, 20 Dec 2026 02:55:03 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm9618668f8f.8.2026.12.20.02.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:55:03 -0800 (PST)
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
Subject: [PATCH can-next v3 0/2] can: sun4i_can: add system suspend and resume
Date: Sun, 20 Dec 2026 11:54:59 +0100
Message-ID: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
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

Patch 2 adds the callbacks. The A10 and A20 have no reset line, so the
reset pulse on suspend does nothing there.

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

 drivers/net/can/dev/skb.c   |  1 +
 drivers/net/can/sun4i_can.c | 67 +++++++++++++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)

-- 
2.53.0

