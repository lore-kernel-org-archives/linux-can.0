Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060244;
	b=vJfBsMo2uN6if04/tvDPBIcqCxxfrI9cX5tOkl0WGAYhxFuIc/WEe22qAxkIToxWrK5m
	 NlwbgoYQMrHUSGgzXcnAD+NWNEZGmc2z2XKdwwWOjEuITjy09zm0mS1maa+U+krvNUpcy
	 3BCwPInyvcQiar1br9/9NaQmggH1Njsp4Qi8yHmUPiVs6hT05IG1RQBAB9ciUB4gZ63UY
	 XOU6sYUDS0lUlYc5RTfNrBqEFFcRjfSJIDqa4rsKABbJ61XfDzVnpVfN1S3tnXtnhoZFs
	 WTbDyWmxp/9rz/XONn4nvnyRJ+1P3oKNMUVqOox4ilipX2WVhRcEt7SephCKUQOqHLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ouf8T+UsZNS/QhjhZeVXubi9nPJShlZyP004AD0etws=;
	b=Pg+bhM88oJTFYk2Fitm/MSGPvVtrKYBO2KxUpAwQjwvxuvus6Z6dO6cNRD9Btx9bdhlU
	 n7FHzHa8S8IvIR9Z/pv9gpqRoNfzH7gYUSlCx/tZObj1cfc61lmc617ntlJpV/aHgVREN
	 sEBXvRbqr4OnbqCMTnJvIT3nrPFzw1qTpTLY/6yffkZxjfTQ/L6KsvV5qIfpY6xombyW3
	 b3MMzJunpg5NIjXBUsseR4YpTIaDTYPOcfkNRYB/DCdqf7iZ/tgQXjcpTfOAXuhFhb3lk
	 NIudE1cQkkLSj7yAuYMeZiBHIDwsz9zWarNBMYhrIbCbaaDb+8MjB54GQ/1dSE+8RDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=N9+t+xJq;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD0E606A31F
	for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 21:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=N9+t+xJq
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so18235755e9.2
        for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 13:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798060242; x=1798665042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouf8T+UsZNS/QhjhZeVXubi9nPJShlZyP004AD0etws=;
        b=N9+t+xJqXtVB2Jb1lQ/WOtnfBmBLXIjnX792yyM9ASA5RbNA0FiIjjwV2ALQiLWszh
         hORNYgbxeYVM+H+iMuJX+33oUZ/AJkMibp+obkdWrVK2UKsC3QfHVHR496jXqc4AqOiC
         loudM4EAPo0Zmzre+HLfy28DgHGV8RQnkIusHMcLPLH6cHVn9G7sHhEn9eiiphL/qU4O
         dePL+VCuBlrJvydSijZe1XCEeb9kDtKkLX8NXLSLI28lgaAg7rhhcclBBKO8a2hWG3Hy
         xsqOhqy1bC7r0FNuqMMzO68V0MMzx+So3W5TnAtYB+DDIyrYKoCRWKdSraTWgf3Trmw/
         RRQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060242; x=1798665042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouf8T+UsZNS/QhjhZeVXubi9nPJShlZyP004AD0etws=;
        b=zaMkVkdv35W/L9mmQuRcO6m56ssOW7bTJ7zsyQG8MSKRn/3W6Ul7hYmttdr1LxMHEb
         wgBXoMXeF/h0ENJsqPkmrZuy8TfuciL4WSiUUQRXKSl+FVb5rb9T+si+NHI3AdgN02dJ
         3eGBVR3HRmm8D3vd0upX4WvmsgpWb4dQSWPOk73x5HJQptWBKikGOXQtClwe9VCamKMO
         VT5ER3EsJJ2RUSWWO8WxYE6oZCdtiKVXG8uNUQcEl1lT9VRv/SAfbpnjooEK3vHrhb5t
         I+yIYUeGoS/Rs+1jC9koNkV2qjcD+3WL5+CYI5CINo1lb1YOODCvpN1XDsu4MEbhgu0h
         pA8Q==
X-Forwarded-Encrypted: i=1; AL+hErGfBHMuBbfHUx68D6CgTJ7HTP6AhNtq2uQi0EOL33GgmiXjH7N7FtfkAN+vOpkM9J8CccK1SSkWnkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeJzESOrXHn90Ocm9cQxrpgRtgy86JLN/s5TMNNTf2Ky0dZY7V
	M7lE8DQQGXlDPMhCViRFcqjK9o68DlEGYn3GKQregXHCGnIQf+hyiOkRskRvGWcvm8I=
X-Gm-Gg: AZFdTZeiVK6+aI9bHxSk16kmW4JQ64GD8XY7PUhP0n7qSRMG2Bclk+OUZ4Jw8Efn3mC
	oXSfZSfKOViB+kRBvrveQ+XHGOMEzdA1mgDkLtFeEZrt9nf+vcRMBYezQUsMyZctgzF24flk3GS
	kpPVIukfInP/4kNwQhXMNvHwEMKasHgedC47dq+zDiimwQGF5BJoZeWtH/omHO7Gf6JFM0be4VP
	ZeTqcC5LvjnB1jsjSK5uq/vEG8Kj2DCRGkU8dQpKmFsfwFUWMHyjlz73fOjJ25wwlzUtFrG3H/S
	LBX4HiDc+7663Aa97ZscMecvYrMIjtAwcktr/dZuuNs2pGUxosdiMFd7lsC2/htrEsefmWw48Cy
	/xehzO4JOEEfcEpD0hWC+KsrE1B+0M8Cgepg0/CR4tPl/3/0M7XwoxrSdQJA5CWL1mAbnVMb8yj
	KbCnzv5Ry5G0FZqkqlXcZUqUTxFdfwy2qXZRnULeXWCJ25Mzl5/RfoIkjAcNNGbZulH0TyjhFxf
	PQmrBJZPAB5YwdJBkCejR0dbkOCbn15Q3ZPCDH35zILTYvNAx84JgtxrbFTUmiVynBoOPdcMM2J
	3lYKGcIX6D2/ul6TqBdHLx5lf1llqWP1ak4yOrj9VjRJPm1wVfpXeuSMohQvqN6p4muwDqvB5aE
	yxLjzDmKW3C84ERm8CKk=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr119024655e9.1.1798060241987;
        Wed, 23 Dec 2026 13:10:41 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([82.79.79.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1601375f8f.5.2026.12.23.13.10.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:10:41 -0800 (PST)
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
Subject: [PATCH 3/4] can: rcar_canfd: Keep resuming the remaining channels on failure
Date: Wed, 23 Dec 2026 23:10:27 +0200
Message-ID: <20261223211028.286504-4-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223211028.286504-1-claudiu.beznea@kernel.org>
References: <20261223211028.286504-1-claudiu.beznea@kernel.org>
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

rcar_canfd_resume() returns as soon as rcar_canfd_open() fails for one
channel. The channels that follow it are then neither reopened nor
re-attached, even though their hardware could have been brought back
up, and they stay detached in CAN_STATE_SLEEPING until the interface is
brought down and up again.

Continue with the remaining channels when one of them fails to reopen,
so that each channel is resumed independently. The failing channel is
left detached, as before, and the error is still reported to the PM
core.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/net/can/rcar/rcar_canfd.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/rcar/rcar_canfd.c b/drivers/net/can/rcar/rcar_canfd.c
index d1e5222486d4..0b7e6ec00937 100644
--- a/drivers/net/can/rcar/rcar_canfd.c
+++ b/drivers/net/can/rcar/rcar_canfd.c
@@ -2457,7 +2457,7 @@ static int rcar_canfd_suspend(struct device *dev)
 static int rcar_canfd_resume(struct device *dev)
 {
 	struct rcar_canfd_global *gpriv = dev_get_drvdata(dev);
-	int err;
+	int err, errors = 0;
 	u32 ch;
 
 	err = rcar_canfd_global_init(gpriv);
@@ -2477,13 +2477,14 @@ static int rcar_canfd_resume(struct device *dev)
 		if (err) {
 			netdev_err(ndev, "rcar_canfd_open() failed %pe\n",
 				   ERR_PTR(err));
-			return err;
+			errors = err;
+			continue;
 		}
 
 		netif_device_attach(ndev);
 	}
 
-	return 0;
+	return errors;
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(rcar_canfd_pm_ops, rcar_canfd_suspend,
-- 
2.43.0

