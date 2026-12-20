Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764106;
	b=QGMhFJteysM7WU7JgBVLpe+OnvPoxZPJREsL/0d+z9X8AhS6asY8qxPJ1CgZnpd/Yz6F
	 uctS5ssCHX+0Ll8LilQ7G5LkC5d+geDsvZadRhHF9eOOl5BnwS4OQBwIf1L/cd46AiB7q
	 OPpWVgZ0eyjOT+tDOsGlTLHCxEXn2opEu4KqJp3vTdz59qUbOrYvdWICevkVFZy0L5nzO
	 thjVnSEr5trEic5tH7PwFykT3xMy6ayg/61lfktBilmWfEGkhtsysgQxMFeov3edJ89cE
	 Xmu9De0avJeCV0M0sXVjZgROa0tTJLqah3y/wrC7PW5c5jFJk0O6QbJDZQleVmRJGYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RGfuvl0zbpuuK7xQNEtxyX/N7G5nndK+d1olT14clFc=;
	b=KEcRMdhneld1YeGuklByVsuHpYjPp99Yx0kPqc5v6Rrt7B93SWu9PT+uq75tMroEfybU
	 ZW7BWR/oz7v3ERVatCKNKjI0973a/7NNqXKYPeAnD2ss9OzRRaTI/9C10mU2oLfPked0k
	 c7jHjBDAYBPF844toYrTRLThVePFrFarg+432VRXh27vHHpwAlspRLq+dMcd23QMPYP25
	 RUf7Fl6o5/qN+QptuBvjvvbIcVAZ0ohq71mY/cwybhaw8EsFfghrkabTLeOBs/yXNfSv7
	 7EnJ7eMFZMTxEAlwMWjAZ4EF0m0OkL3ds2MSePAHFiMwomU9VVIqd10arvwnf266HAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jK4U/0/R";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4E9606A334
	for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 10:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4E9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jK4U/0/R
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so29536685e9.2
        for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 02:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764105; x=1798368905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGfuvl0zbpuuK7xQNEtxyX/N7G5nndK+d1olT14clFc=;
        b=jK4U/0/RcHnLwhtu+1dJySqwH6TdImOMRcmLhv5qcWut8x4EOlnr+8ul30AIR3tjy5
         f+R0TifMDIJYYEC0BugmI92+7ZueopgR7NjrpPMqD/rLM1RBy+l8Z/H8NsfmfD6TB8r4
         YKfC7atavMNsxC2VCygp8MOOC1JHZQKPjtPEU/UxbCmIjTZcL5HOoqDOoxBpm6J5nG2v
         4X+3I748Vn2P/ugHBwcq/lyjtu4ojXp40WAEm+Xu25VPlQUq1CdKWM4AH57GFhRbpT+Q
         3lOTKJ/YlUJe1+6xi7XS4C3pcd/ppNe56RmpXjiWK991+7STPVAnUkasZRXe2WZpvpG1
         uOZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764105; x=1798368905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RGfuvl0zbpuuK7xQNEtxyX/N7G5nndK+d1olT14clFc=;
        b=Ynp5rl2MqVEhV5yMySr6S4S9eWLpM0TixxWQ91nO+mXiKIF4bNO6AdutVdJvu7seqt
         c6s0sSF889qWDXpsd1EQwwqnaTJtmHaggHYf9vhs6lBRP/CjA4TyAqhtsjZyx22h2AtE
         /oJsRXqD5rnTihktGYA2SLXw8yVVXhod43C+UGD58rIR+ci+6AvmWPChvYqDKoReUq1H
         vdldbLeu49jnzn+QjpUWfZAN9UaNgeP0Wn6yJuydp/Cj9vxCbUvcfGtjQUDP9UNoRRtQ
         zdLQHi+LX0ewBqeUBuIKdshPdgoOUCLLB6uXHy9R+H6yS2/pscQrUee3sEyJWXEl/x6V
         EekQ==
X-Forwarded-Encrypted: i=1; AL+hErHvcH/uvUfY31wgkZMpkzaGYywswoRiiwc9mjB0s0HgFWDCYoIkJ7NMvC61kdcR0cKJwBZOkmnsbl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFigRVbxoM+hkoXqvg4N0DCo8spq1KNl3vYQa0C93eyn8d/o7fK
	sTiQiW5k3lKQeX94IuGBTBqnAeknG3BOV5FJwiuNxoUrcPbXPiuFlU3x
X-Gm-Gg: AZFdTZeTXHshts2d54TUD9LxYepQI/vdVe0lGMYjidQ9MtKNg21vlL75VYck84ddL4a
	IruPa8Tm/u6CC5ncR4V+vQx4gmQxc11qG/I8cNaL6WR0NDI8YkjORNeFxZnokXIqbcdLtnwRsoQ
	+shB/rzdWy9X3fr4fDRie1YZdVSzIQLmY/aUNiJWLSInzB6qtIexQDt3tkwVWzHXc+jJ/fMei6B
	dHhPiD37IWgAhe49jHndgon5wAzxP5Vd09dTOJfg5yV0yzBbe5GEZRrP0f1niEKRSpWU7DBSnXO
	UQQ9/nqNKFR0eHHf2MpRq8nONpgr7luFp/KaUkv+gscWoSzvrP6nyBQ4h/9ypQv7RlMl6UZSvHL
	Ddhqnn7EBsV7W7Gf/R6ImA3zhYAgCF4/dkX4x0DSbWQaz3Lm4XpQEyAekwBQvTRPBzrjLrU+nec
	Tp9foEBYZlIbnMN+vAs8zrAymY5cR4dgINAlpVc7GOPoI2p3TmVcoC+P93IctLb58aPsVooIj8S
	0WRWB6XFVwmFjLpnSmxVNAMUbvlYgXAYTT5nnwy8RtCQY4GqGMi/Oyt8BBjYkQBEcZSszzk5Ia2
	HctwfuQYI3y1GOxlz3+8PZG7kZwpih+pKm4p7QAEC6XDVh5itsGY5m8vWGtm5TgdlfaojQJJVQ=
	=
X-Received: by 2002:a05:600c:3e83:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bdb28a93d2mr62372015e9.9.1797764104703;
        Sun, 20 Dec 2026 02:55:04 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm9618668f8f.8.2026.12.20.02.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:55:04 -0800 (PST)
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
Subject: [PATCH can-next v3 1/2] can: dev: export can_flush_echo_skb()
Date: Sun, 20 Dec 2026 11:55:00 +0100
Message-ID: <20261220105501.3650171-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
References: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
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

can_flush_echo_skb() frees all the echo skbs and counts them as
dropped. Only the CAN core uses it now.

Export it, so a driver can use it too. The next user is the sun4i_can
driver: on suspend, it drops the frame still waiting in its TX buffer.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
- none

Changes v1 -> v2:
- new patch [Marc Kleine-Budde]

 drivers/net/can/dev/skb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/dev/skb.c b/drivers/net/can/dev/skb.c
index 738d5968dfa68..382ca332b51b1 100644
--- a/drivers/net/can/dev/skb.c
+++ b/drivers/net/can/dev/skb.c
@@ -39,6 +39,7 @@ void can_flush_echo_skb(struct net_device *dev)
 		}
 	}
 }
+EXPORT_SYMBOL_GPL(can_flush_echo_skb);
 
 /* Put the skb on the stack to be looped backed locally lateron
  *
-- 
2.53.0

