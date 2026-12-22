Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937034;
	b=xA9DrqWKZkkWMY+7p8rUBK9cu15fKTVTIDqGzrBFRxGtk5mzIj4ZlRXJFP2CAVXMPGmK
	 V7lq6wQf8tEbc9XeHGeCgPsGCvm/20T7UxN2CtcYXjkYkBA2R3UxsM3npZnKdtib2hBYC
	 OlOPCzMKzXzFMy8S1+4LpKiv+Voq4h2M/DXUG5EQDPhp5gS1VXEBSBJCPnufE9R/SM2W8
	 M7TF5gKEvLPI38ZwNxPYsON/QQ/sLTti43cxNzU4fdJ4EImKXqLZXTCXRRpqk9jDD9UIp
	 1ShGjZjZlTWxtlapo94+AJ7Pu8lsrfJnHSUT2UI8jICF6GDxK9QMYcI/gVOxB4c5QVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+eHB02GMI2u59dDuUPrDLy5bdlaJL7MWlqXnXL7E6wQ=;
	b=4N5Gsx6OabwEhAkN9FRX5xs3ROv/iA0UyNj395l8gRatMVhBL0NQrGUtHvCvsynmWq4D
	 2uPCoaxTms7ui4RT/nTmsn+noD6DOdTM3qJoGIV2vcOtfjtnQkQQotvy/iQrTH+hQrGb3
	 gQwQqhylCaom0exdadu2xkGgdy7jX8L4hOU/GuldDlonlRDJNqO+/WTdJoTEdzYkHiTZu
	 1NgM41/hbaZNMi5a6twILiGmwgGx3msmJLIxza+KOdMe+KDiZ/jTatNqddzyM0JRKU5Jc
	 BtNwDn+w17Dlb7bsw9LVQGdo7PXM9a4Kv8jC4ZD8Hk91ihjE6ZZrIALmaEdq8lN8fHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuPxAjM4;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0EF606A31A
	for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 10:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuPxAjM4
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so492912f8f.2
        for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 02:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797937032; x=1798541832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+eHB02GMI2u59dDuUPrDLy5bdlaJL7MWlqXnXL7E6wQ=;
        b=iuPxAjM4NAx/OMVIaIMbBv5xSLLp+Am4c3r4jPR9JjWqy3XvpTtEivrjBIXMt2eJzd
         3fKWcJ0xneEkqIS4Ks+gunyLWwuMUHxB5R1PDmYN8snBOpxyQ2lXEA90yDy9ZcxlMvGk
         7K2EUD0D6iO8QAbA8EHrSsC/WyMWQj2Pmqz0E4tnd7kdwB4YYwHM2rmY3yi5IZHxg4Cn
         /S7cvtlyztVbj5rzMwv9JmlIAVDtxKbVDl2YcH9QNEg77KzPjwZDkM6kiXtyljdyFr+7
         LmB3hsiLAdWt28lZecom9iXWkRa+hkTVC2NDvj89VExSTyPjNYl5IrRb1JjUNoPSa1+V
         ngzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937032; x=1798541832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+eHB02GMI2u59dDuUPrDLy5bdlaJL7MWlqXnXL7E6wQ=;
        b=nlAka3fOk8NVYnjvsIPqyI0GsCGxCodO94tRtKy6nOYdVtNoC7bh1tTGWVx3lYa6wW
         /oKk5biExZ6g/APSo74Ok49MptQMj7BF/IHim/lN5vQbGIGnnzqddo38qP88t7krk8qN
         62Gz4AajCAbx4Ez0V3gDUSzIaiGqMrp4OOBmDnIM/cIc9oQDIWyd5y33czeGRy74Zl99
         Z85lWs6tOM0051vLMG+KQx/D2mPzjAgyoAqSFM2hLw8ewCJB0tIPkz4BZ5wOrwwlwA1M
         pIY8vEDBQwQcfSwl8/fJ6ykQofNSLPAXTdL9/kGyL0nNN/FezJqgnDO/C6ijbYIhRRgZ
         w4yA==
X-Forwarded-Encrypted: i=1; AL+hErFowldmFmx2Z16Z+wpiMr3wkmhzZ9dQnOQErIGS02Q1vjnC69799tcsloKkKdLj6ARdN/6QZ5OYCRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYhIBLga5y7RBonO4NNBbTpLjXrYyhyA9iuz2Pl7FGTsSYPvGs
	9g66sItEknGEqPvtmBDRnlV1p9g/jAGT+Uax9D0fTYskXiOiMv4XW7nI
X-Gm-Gg: AZFdTZeIQKmgpbFQJBXjPEKblkCcIEi/gVvLqxsczSHekzoC+EtUFQ6sZNukoujsNlO
	y+/pTWrrKaCXYuISlmAUWGQbvoER9Jl130MfN1XJNXHPOAfVuW0i1UtwrqIHvAcBIE8WiY4/v7e
	jas74y0c0X2ut07kj5gEc7mgrXLQq8HPQo5zsVnO+bkbXzhPDwAI1X7vgUHXeQdxOjZo9ScE8oL
	3q7UDRr3PM4ZnmQ2PnjYGxVZYOa+shq/3+kXIc2uC2EijjU1/48lRINHVPSvwYVfhZEV8fDjODr
	dFDaqApzccJrwqMXzPvOiqSF9uDuLhcp0XzUfrQIOA9NNyx3NsgHtD3JL84oFTtV3TP3IgMzW9p
	OgdCiG8j+RpQtTogsjZf8LI4B2wyk9r8t0IN2KURlC5l1pfqTRJ59FzQ2dCrRfFT1HMPwihNgbv
	resmMf/9/UmMz6opfWgPZ5QlSqWJV9Qxdx46B/F89FHuXmqVEf/U4ez/yNTpA0YfqTbo+XCE3r8
	vBG9xrxoaKUwpELXLYHcizE2Ckpx9Ey2W/zNgZmnBc1n2JQwjtu6t4J2huZFGHvAY6f1//Fr0zh
	AVFrxQstSxOBU/wUt2zN4a2UF/k5YTxwewydg0T+hkeTZjcLIRRxaY6jRynz12tq/5eVEkwfOXr
	Fe4yOfysNkqAH6INlvA==
X-Received: by 2002:a05:6000:611:b0:4ef:fae8:75ca with SMTP id ffacd0b85a97d-4f00e1d9813mr2936278f8f.56.1797937032062;
        Tue, 22 Dec 2026 02:57:12 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm5443184f8f.47.2026.12.22.02.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:57:11 -0800 (PST)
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
Subject: [PATCH can-next v4 1/2] can: dev: export can_flush_echo_skb()
Date: Tue, 22 Dec 2026 11:57:07 +0100
Message-ID: <20261222105708.1119102-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
References: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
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

Add its kernel-doc too, with the rules for the caller.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
- add the kernel-doc of the function (Sashiko review)

Changes v2 -> v3:
- none

Changes v1 -> v2:
- new patch [Marc Kleine-Budde]

 drivers/net/can/dev/skb.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/can/dev/skb.c b/drivers/net/can/dev/skb.c
index 738d5968dfa68..33c1d2e5e9f29 100644
--- a/drivers/net/can/dev/skb.c
+++ b/drivers/net/can/dev/skb.c
@@ -24,6 +24,19 @@ MODULE_AUTHOR("Wolfgang Grandegger <wg@grandegger.com>");
  * the IFF_ECHO remains clear in dev->flags. This causes the PF_CAN core
  * to perform the echo as a fallback solution.
  */
+
+/**
+ * can_flush_echo_skb() - Free all the pending echo skbs
+ * @dev: CAN network device
+ *
+ * Each freed skb is counted in tx_dropped and tx_aborted_errors.
+ *
+ * The caller must make sure that no xmit and no TX completion use the
+ * echo skbs at the same time. A driver with BQL must also call
+ * netdev_reset_queue().
+ *
+ * Context: Process or softirq context.
+ */
 void can_flush_echo_skb(struct net_device *dev)
 {
 	struct can_priv *priv = netdev_priv(dev);
@@ -39,6 +52,7 @@ void can_flush_echo_skb(struct net_device *dev)
 		}
 	}
 }
+EXPORT_SYMBOL_GPL(can_flush_echo_skb);
 
 /* Put the skb on the stack to be looped backed locally lateron
  *
-- 
2.53.0

