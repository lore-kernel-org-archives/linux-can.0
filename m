Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464079;
	b=Yq7ZeIKS/YTbw1VwWaClp/kAX6+HCAP0lQUk9RQilMwXfBjUEwykS9KoDdcWCkvOxhN5
	 lTJyJ5V8/DfEX6Zd/+AhCMIuwN0KR1TUoTwbH7WPgEohustDARuAsl9RzaHRRO/Ktsv2E
	 vgPoyzaLrk+6S34zAh87Mk4dNMRbE56h1GT+oUhsY8g6AItdUpokC1Nfxs/4Z30n/voXR
	 8YoruakzDRxqGuSdJ4atYmutD4SluVzEjLUT15RI0VwVorm+9zi2oJ3i6IQ3sOOd03TXg
	 8MgLeKgOi9UO3x31NKM9cd9eewfClxiGVK1t+mXAFGNp0Mne+Kzt9ZH6Ia9LEXpBPYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=v9aCIWjSc1SiEsV0v2DpVxO2Zk9j3bb/CJxIt4wDFWo=;
	b=b+wX3oBs9AubNAZ4fD5ktARh97WXKbutBvfvie3yfoj5cMJpKisz41PeyNOftqmxFIOH
	 npc5optF50Hw8bL7QAz5+wLgI0iKHNZY1Ltvj4LPPTiTBLsIzjFFnLkOB3wcCqatjb3pX
	 hJg8jEbrwd1RhDTrcTUCqLq70+LfwYDgWkTj/jzSPk67IbG/OPpnPJY3Xg8UvFFK7WRJf
	 m9VObUYw7ArGZ7ByEsuaFW//EapeRIRMwmEone0pD88rSUSDlF4szPqgUULq1qaHKGf4Q
	 yVJECP/2DnwGiX3C9rD2PNQ6uMgPdiRjv9S0CD950tespkD+jrO3lnyad5AZHBCCxxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIFJ9vZC;
	arc=none smtp.remote-ip=74.125.229.133
Received: from mail-dl2-f5.google.com (mail-dl2-f5.google.com [74.125.229.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB46F606A322
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 09:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB46F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIFJ9vZC
Received: by mail-dl2-f5.google.com with SMTP id a92af1059eb24-19305bcb6d5so347278c88.0
        for <linux-can@vger.kernel.org>; Sat, 05 Dec 2026 01:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464078; x=1797068878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v9aCIWjSc1SiEsV0v2DpVxO2Zk9j3bb/CJxIt4wDFWo=;
        b=NIFJ9vZCbvc5mVm1O4BN49jJ6zR+lHPcozBVH4pNs44ITlfVvgIxxKPJ6LHuorGR4n
         YZQbm2sAy4w2Kgp9rRF8djksjGR1nOd4DOYWTDOy0+fEs4DyZCR/b5W3JGUrFB0zVqzF
         9ZuMhi26R9h1B4afsKQDAemIE1BZ4536NEhMdgYEaiFb0YiFgmz99WzJBtQ3rfS76wqx
         z6eTs2bpRS0HWcI6UQaVhUFF8KrVjds+IPx7TzFXCSfCFEdAz0AXXpQI3LU8ULbAOENG
         TfT7QzaPyf9sPh6o8KKRZzXtLtYuF41TTgTJboJJQgB7TQIaq0FWtjfiSlxRlcaGKyFP
         Qxkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464078; x=1797068878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9aCIWjSc1SiEsV0v2DpVxO2Zk9j3bb/CJxIt4wDFWo=;
        b=0DiSw7Krosa5QAowux7Xd8FSefYJTNO5qgY3ws/liihmTRPaApJ4KmT0iNIs//nyOV
         Tyy6DSavYC/jNneaFGhGQj5WFJO0Av4+8hhHdtBJRxgTRfzHR2HBWVqyEUiIT8UfkJAy
         EthNU5C4SxrHA0xKgGxuEq08VJv6UTv2XNx8kapJf8jQ5qKILlvt0owzYQmdTAoND/Mn
         X0qZp8V40kh9jzmd6qffgIAJ427/rZxl0v70xHnOebUxUP8VkMVuppDduEnkfvsieS8q
         CxfhIFK2ake9uFG4DNR0pHf5J0xlFfPVZwQc02QKk9K8jNoJ9+V97NibEtIhnNHLpyTN
         fDZA==
X-Gm-Message-State: APuU4Z96vMeaxKlClJ+rzjNdb/vTuxBqCuoVyuU9lTehfKhHVLtYkjC2
	wbfyEV+ONjxKT4Obx6MoLGbvVt64pCEn3Su/ZlaVp4vmsiaQNCGmQ6Z2nCTrCHBLYcQNQQ==
X-Gm-Gg: AZFdTZfgIIoMRU3Tot1LB2vgyh0D+amoSZ2RScEkfwG2g7UMflRala1kcgGvxX88Z9U
	6g3PFRMuFZuXUoUboIn5aUCafnrscMfXI4tB/o83gakpkaU2ur0OAt0nDjpIduT/6WlYC17Ugdy
	UEVwZUdY8VH8K3gEiFtV7b1FvFhTyhGcfXn0bRwitn6fMXVjcHphkcPvdVtAT5xgA2XHGGbrUu8
	wcbNNgcvhJqVQUx1/aiFv4oc1mR0+o14PBnrUa+OSEQ5AQa9/5nLNDEHjhwHTtvhr1NpK+vl9zF
	IlD1lZi/Bf/sQsL2x07tqjv6QMAl4WFdWeNsNWtU4xIEHKNlV/uizV9GNYneEMl3wqI5ce0rnId
	sevIZBecChnspSvdikAW3cGX3607rKa2dML01XWNAEdAVHr+YoaJu03/QhYJ01Yf8K98pAGU7ZW
	SHjEEQpuVEs+R20KPc7BJ+BO20gozICKMFzsnXV9RQsOaBKykhGsxp7i4rI+/T9iVuFup1HoRdL
	IRESUvCjtAbBuNSLBmBA3NwTFf4TBdyLe8lJwouWFpHSn/5BrjZdYhgz7RKpDEnG/f6Albkc6sx
	JbD9+PfjoLA4uC/oHX/daP+FGHDRmwTkyZvljzDUj0p+aBuHqVOGdhcQw9zCtvtx/j/6SIiiw6E
	WOz3BWAY61wUxpimM1/6ytm4Qr/0c5tB2KzqRrW+6
X-Received: by 2002:a05:701b:2812:b0:1b2:4c54:d976 with SMTP id a92af1059eb24-1b5d7253e1fmr3619549c88.31.1796464077915;
        Sat, 05 Dec 2026 01:47:57 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm14768310c88.7.2026.12.05.01.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:47:57 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH can v3] can: gw: reject frame format changes in UID updates
Date: Sat,  5 Dec 2026 09:47:41 +0000
Message-ID: <20261205094741.38176-1-dennylin0707@gmail.com>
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

UID updates replace only the modification rules of an existing gateway
job. The job keeps its original flags and hop limit, while cgw_parse_attr()
selects modification functions using the flags supplied with the update.
A request that changes CGW_FLAGS_CAN_FD can therefore install CAN FD data
operations on a Classical CAN job.

As in cgw_remove_job(), require both the flags and the hop limit to match
when updating a job by UID. Changes to either setting are ineffective
because the job keeps its original settings.

Fixes: 456a8a646b25 ("can: gw: add support for CAN FD frames")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v3:
- Also require the hop limit to match on UID updates, as suggested by
  Oliver Hartkopp.
- Add the stable Cc trailer and use the CAN tree subject prefix.

 net/can/gw.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/can/gw.c b/net/can/gw.c
index 8a5327d8a00e8..a46f781aa67fe 100644
--- a/net/can/gw.c
+++ b/net/can/gw.c
@@ -1123,7 +1123,9 @@ static int cgw_create_job(struct sk_buff *skb,  struct nlmsghdr *nlh,
 				continue;
 
 			/* interfaces & filters must be identical */
-			if (memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
+			if (gwj->flags != r->flags ||
+			    gwj->limit_hops != limhops ||
+			    memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
 				err = -EINVAL;
 				goto out_free_cf;
 			}
-- 
2.50.1 (Apple Git-155)

