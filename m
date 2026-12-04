Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368060;
	b=kJm4dv1Nda6TFBGnhaDom/Yl7lUq+7N84oeqbMQJKL/Dl6DxCtGC14gUzx7LfdM7bsmJ
	 W8iwYwXGdrN7pvVxh63BMxQg+W225QeX1zhKNrZXMol4xLSMCanxdcdfttnwti0RG9E8M
	 ZEMx72ikDeN0ejj55Y+k3WzqDXaFMtMFGbHDXIlqPPt1qf+xl09+tcKgFPaSdBnFCizrg
	 fGRXsm40uPuzoGZQX0jlNBz/QkLEwbuNNeMf/hxlWVgqEZP3K1JEH5+dVRsUtE2+WH6Yr
	 5WHhbaRO5WxQMirwZZy6vbr4Usx/8ybDEIu3hOwof9k+4kYcgmIuDUpSgonsWj8WxMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k4SntM4v7Do75udkpQx69fKDlkAQgwtSosAsYGmLEzk=;
	b=b46Mphl+EQniRGRgU/6j7/SvDOoadj6S1bzDfVnf7heV/CcHhKVU81VyPOWUUpeUmQwL
	 UB7jsr+annYOh+BELAl0orM/1npl8SI6PrO2pN8ntmDkt34OTA6V8RqgtMXe6GVWIaHJd
	 P3mvkCHg4fijNM6oHkUo8XZY+0JMT4s9txFeydqKgvKgJvGMg8rdmsYu/5K3ndhHK+g++
	 Y3ucCTaF0hxRFg/gK2MRzPpKSljX1P3OFTXEjuZxaHLov+vVw/s+YkQcqNkKCmUbL4tEk
	 rVDmzw5N9u3/5Yhmt12ubPgrH8GkqDsvjbhRJg1J6I6lW3WL8uUJJ9aUtx+WrCWOXmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiJRieDz;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1056606A32C
	for <linux-can@vger.kernel.org>; Fri,  4 Dec 2026 07:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1056606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiJRieDz
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b41c8d9767so257956a91.1
        for <linux-can@vger.kernel.org>; Thu, 03 Dec 2026 23:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796368059; x=1796972859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4SntM4v7Do75udkpQx69fKDlkAQgwtSosAsYGmLEzk=;
        b=OiJRieDzLMhvzWVrsGLjCshwfw30+0OpAGDXxyng7PGioAy/IwzZX8uRiGP79W3HuQ
         t8UnQFSuwgJc0OBjW9A0mHhmd9sGDy6h/gDHFvkRc5kcgpIfap/viPoiVMaa0LHtVKoG
         DcbXD13Othxr9R3NrHKtAT1tjWemPSFiK69JyzB5mqt/rZkGDbinuvIkOR0F5Q2f55kZ
         lSYBIA6rkOCKnyTyIAfyLI8nVCh5QjPoB8jsWwF76NVjWDlccFsCUzDgBbFq6Z7oY8cw
         RAbTgiGUTU/M1iDO/SIxkoG/0mib7/4HfaDaAXi8k+8Yzotp48mVwqbGZ6b3FcRHozIi
         M/pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368059; x=1796972859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4SntM4v7Do75udkpQx69fKDlkAQgwtSosAsYGmLEzk=;
        b=IUTN9XcMbOf2lm3NK9VmP4cMFVlb0w4BXflj06tdkXhAHq16UeW20K+OmzP3nrRjNt
         CDPv/GX9k0RTERKaj4EVTE8ftHvkZNf7ELW0Dw90WS3nouOi36J/jn2HK52oVzxxI+ZJ
         pK2995fVewqtEL7Y4j3MAtF7DLUHGQJ2Mj+zLtKqZj5oPkMP2hHLfnuUNaM9oVwKbniE
         +m9TqE38LjEqQznpDY9Ppkw5/l5TU0rNqGWuch0qphtb7weIl3VQ1aL+vZ5WO7wcMmtu
         yRxLUm9chojcQmPw0JMksLW0xEDdjMVgOHltUFxAbyt4hhGYGOGjZU3BZWtdFIxEB+7A
         +F1A==
X-Gm-Message-State: APuU4Z/lPt57o9oTZNuYkrrMqKA7GRSm5+tqc097kZrM8KGdsV/tnWPK
	OESDhvdjX15fTtDyyYaxCj/X9Q+io6IHK1BHsfA6CCrq9rzhj2qx/UGm
X-Gm-Gg: AZFdTZemp9Z3ztnusJgm43nhwcZNrm1O4kYfvxA52LiCpsJbgC1NVPNbxy61fu3M/ks
	20Kcd+Czarsajdiz99LoNGdutAPmV1HCtYiXg5dxBHI67C6jZrchY+juumZqDOLJBkuFGuQtoOz
	HukTGG2CX9euZhh5zPRBvgn+7NZDLIGujX2db9S218xsaHvNbUU1amVMMOqjU5vvQ9P5kkp0Dhn
	Gj0gM5tmWWoVNZRHE9+A+L9sEu13YQSwYJFmRcB/Nf2wU0fJaKuIViWmRCmACSXCtU6026Plugh
	j6BLtOQzeRp7drMEJTIHSf9RlTVdK+4hzTEzl3z4hJ2jstPAZl77m4Ek3Kn5ifgILUeV2UxOT6F
	joynv68G6h2BAXmsOuWzacPrgpzVskQQ1AQhtJ2YLqq5NN7STyGE+27kEpgpM9vuEnX3bebqh5J
	CBm1l9CmLcQGl0kTpnJsf9D33oRO4JuAQ1eIi/cpwsLlt2az3I/1pK8/Gqktre3xWThGXELF4hd
	74ufZPwm1eh92hhA7tvv6HQE/TWff7fHh1vFnyczxnQszBlYsIG4HzuBAxCJHXRlL8LD82Jnr5p
	GTpV8kN2V6JgguZHJ7JMASh3VWzD3GDE5GWWIOeqY8PxG5AeCB9cL3B2SyrfLHQNV/jqdoFrw89
	CTFKvCoXGsGAeHbr4soKQNnuQVQyrJcE6IYnn6dkg
X-Received: by 2002:a17:90b:2f4c:b0:3b5:8f72:e47d with SMTP id 98e67ed59e1d1-3b5e06a232bmr1010156a91.48.1796368059071;
        Thu, 03 Dec 2026 23:07:39 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm7860172a91.5.2026.12.03.23.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:07:38 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: socketcan@hartkopp.net,
	mkl@pengutronix.de
Cc: linux-can@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v2] can: gw: reject frame format changes in UID updates
Date: Fri,  4 Dec 2026 07:07:26 +0000
Message-ID: <20261204070726.53955-1-dennylin0707@gmail.com>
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
job. The job keeps its original flags, while cgw_parse_attr() selects
modification functions using the flags supplied with the update. A
request that changes CGW_FLAGS_CAN_FD can therefore install CAN FD data
operations on a Classical CAN job.

Require all flags to match when updating a job by UID. Changes to the
other flags are equally ineffective because the job keeps its original
settings.

Fixes: 456a8a646b25 ("can: gw: add support for CAN FD frames")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v2:
- Reject changes to all flags, as suggested by Oliver Hartkopp.

 net/can/gw.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/can/gw.c b/net/can/gw.c
index 8a5327d8a00e8..14fa2e5ef505c 100644
--- a/net/can/gw.c
+++ b/net/can/gw.c
@@ -1123,7 +1123,8 @@ static int cgw_create_job(struct sk_buff *skb,  struct nlmsghdr *nlh,
 				continue;
 
 			/* interfaces & filters must be identical */
-			if (memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
+			if (gwj->flags != r->flags ||
+			    memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
 				err = -EINVAL;
 				goto out_free_cf;
 			}
-- 
2.50.1 (Apple Git-155)

