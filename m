Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009673;
	b=NdZGA19ZyhE+3PaJT0wrBhcawDXLRjhQjbShu9rqkAnt6stq15Z8/PvN+yqa/nZXNntM
	 +FAcG69lf+TnZjjSjFB59JFxrx6/bfp0UhEKpuaFBqpXHaGtobBWx+yRsTqVR5ANNPk6c
	 DQkS412GiRrc4YczcTfgIZoYlDFFVMIeoaMqRlc/XqRlvEJdUlIo1CQ6vryy0iwagbrhZ
	 gYcixH+5LxqQNEhi3sJtFyGzVztE2reqfirts4U5uY1YXWCp86EIw0R9NmWWEnQgO2BkF
	 Mk5MTDJTWDjGEVaxu0NF36qF580eLZhN9LQ+53cU5wdhNEewhvhJplN2SJ0yjxIHzPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ilbn/NecyyMgMji3899YvrLwVZRl3WgCEcOBiA0r7Ek=;
	b=HOsfSz5X1rVth3nlv68t77ml053DmEQK/mybZ01E/Sbl2CHg6SCju3+QEXSVjyjEuEP+
	 F76T1L0PmvMikGG8z2HqXpzrKZUP5dAxQIUjqi1gqVeXuVSrJ9f4KQ06mkReoriBp+A6C
	 VXg7aYzgbFsh6Sh8c3mhd7iRMWK0U/JIzANG6YbqItmwrh1+JTjZu+wDgv5BCIZB4MQgA
	 i2YDLxQ1X691PlutZDJPVvof84FAQlbOis5eC6Sai/H9qUnjd6b/VUW9s1M/d4bmubEFQ
	 SuYGknnu69kv+zSfAmkam0YxE+j5iFA5a4bDS+R4sR1ksATb7/sOKcuAcVFwHSHUhjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=dJKJ+hnX;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425D8606A31C
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 03:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 425D8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=dJKJ+hnX
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso6096042a91.2
        for <linux-can@vger.kernel.org>; Sun, 29 Nov 2026 19:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796009672; x=1796614472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ilbn/NecyyMgMji3899YvrLwVZRl3WgCEcOBiA0r7Ek=;
        b=dJKJ+hnX1rd5MIJ3ZsgMCT6NpvL7bdTF9e8GyIdnnFPPEfKs7TFmpx4ZCiRFPWMtXy
         Zod2DuF6HblwvlJrB3t+J25h60hkVCop+EYHytG9D3jD+9f5QkHwYZsEyGr06eopwHmh
         sp/ryMNuXGNbPA880AV79tUdMlToyYEKyOwZw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009672; x=1796614472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ilbn/NecyyMgMji3899YvrLwVZRl3WgCEcOBiA0r7Ek=;
        b=tY+dFWPoaoP0KRz4STtlChPNTAzGxBYKqXlbX8nJRKNnqMlxSeb+6a/nl+GOOHsSyX
         H5mPe4YsYy9+Q/pmVcMfuNxP4XLgBDBe+urr6SDvtDL5Mnp5Sirg9wzjhF+2bc74IhOI
         4jHCZC9km8DmmunV1Q3IxY9npcqjZc2l26e+R/AEzplJ8vJRs5Xh3qZ1Th8D5qcFE4wT
         XAMm/+g3uM/Q/kuukncubQitasrQDny/U1D6SyEV7qXddiDNt/IoptykSN2Dusvn6baD
         vR7athObVMDbDPTkG/arhzTzwuJzqn+lNrTqAjMq3eKZVk3PcHyH4cf36ZVeZqvFD+cI
         dK/Q==
X-Forwarded-Encrypted: i=1; AL+hErESRTPNS2CjnRb5DWdNkQL4eFJHURvuh4dMjjqDT+oUqPVnD4JTnv57pHheb8fPOhuVoQo5ZrgebFU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UwUOEcTKmOx4lkX1KrmWxz6K/GEW30ifqfCX8VtP5AYlCPnfA
	Di9CIbfwQ5GMjqFo1lLXK4TFQeWSrp5BnNFiClrJ03PL2vLTChiN2O6eay+A5rhK/NQeESE5mIe
	nze7Kw6gpDA==
X-Gm-Gg: AZFdTZfHP9jbA3b3oqwLzSOeCpvYFJkLc5LZ7qDQF5vtrli4bycRlioz2Mq2oWS5jwy
	DBiIRb0km25+jQHOManpiwTohEjM1yScfijwJkHxLUAueio4j3FUUAxKMRpb3VLocNcPM6Lu/YT
	2GxtTEViR92STW3Op2EWB2AcvNCd+C20JFKJdIp99l2JRlhiCUSwLd2esfmFWlBpDmkz+rSUDte
	EdfVRijbeFzvEzIPIrmEA/CdiVccAzvcbUbigVP9aE/vuwG1MGKT6k7wqMTTRQN4PqfpT4K+V/b
	0drj1EDtQDGUBZTF/LkFiA40hek0pAUZKyHyKlTjA0zJT/ct8ByV2L+0PQob308gBrXZQO44rHQ
	7aQdyZBOEQB5fsltsz1l78B0yjtdWDJIofZI4/Mb2DOxDyB0XaylqeTOx/MesVpOk1DzxLF4Ghp
	R7xFt+DjgkLGRKvjFhDaZxsctQes+ArHhODFWntIPb205QqGADzXQ592g1qA2oHqcVqKzF1shGp
	TvLoyEFSoIk+dHXJbzeXmFudFiHwFIFaAO/pjkF+FiNqdV8at2E2FcUl+oPw1JJ2zc2BjdjeBC9
	heTaUoR8S12wwND+c14KGVBSWmszi7UbllFdMha6viZUUb+tqmhmpKqpX1AxxCIVQ1LaauHnldM
	t2AUIHeyEsqkBY+zeX2s3sY+rmwfQazv4SMAJ56vHznvkv1yN5eqaHRJWk9UvxTU1
X-Received: by 2002:a17:90b:4983:b0:3b0:97b8:d6b7 with SMTP id 98e67ed59e1d1-3b41c931d29mr33036975a91.42.1796009672517;
        Sun, 29 Nov 2026 19:34:32 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm34714519a91.14.2026.11.29.19.34.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:34:31 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org
Cc: kernel@pengutronix.de,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH net v4 1/2] can: j1939: do not pass a NULL skb to the socket layer
Date: Mon, 30 Nov 2026 09:04:21 +0530
Message-Id: <20261130033422.2143435-2-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130033422.2143435-1-piyus@iiitd.ac.in>
References: <20261130033422.2143435-1-piyus@iiitd.ac.in>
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

Check for a NULL skb in j1939_session_completed() and end the session
with EPROTO, so that sockets reading the error queue get an RX abort.
Print a rate-limited warning, because a peer can cause the missing skb.

A peer can send an ETP DPO at or beyond the end of the message.  When
the session completes after that, j1939_session_completed() finds no
skb and passes NULL to j1939_sk_recv(), which dereferences it.  The
dereference happens in the receive softirq, so it is fatal:

  BUG: KASAN: null-ptr-deref in j1939_sk_recv+0xd4/0x3c0
  Read of size 8 at addr 0000000000000018 by task repro/9528
   <IRQ>
   j1939_sk_recv+0xd4/0x3c0
   j1939_xtp_rx_eoma+0x207/0x300
   j1939_tp_recv+0x64c/0xa10
   j1939_can_recv+0x51a/0x640
   can_receive+0x19e/0x2a0
   __netif_receive_skb+0x120/0x270
   process_backlog+0x427/0xd50
   net_rx_action+0x3f7/0x870
   handle_softirqs+0x1e5/0x6a0
   </IRQ>
   netif_rx+0x89/0xa0
   can_send+0x71f/0x7e0
   raw_sendmsg+0x9ed/0xab0
  Kernel panic - not syncing: Fatal exception in interrupt

This is only a mitigation, and it leaves the transport protocol alone
on purpose.  The DPO is still not checked when it arrives, and no abort
frame is sent to the peer.  These checks follow as a separate patch.

Found by AI-driven fuzzing built on top of syzkaller; the analysis was
then checked by hand against the code.  Measured on current net.git main
with KASAN and kasan_multi_shot=1, over one vcan pair, with the same
reproducer each time: without this patch the report above and the panic;
with it no report and no panic, and the new warning fires once per round
of the reproducer, so the path is still being reached and is now handled.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Suggested-by: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: stable@vger.kernel.org
Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
 net/can/j1939/transport.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index 8fcfd13e5e6f..fa30273df326 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1243,9 +1243,17 @@ static void j1939_session_completed(struct j1939_session *session)
 
 	if (!session->transmission) {
 		se_skb = j1939_session_skb_get(session);
-		/* distribute among j1939 receivers */
-		j1939_sk_recv(session->priv, se_skb);
-		consume_skb(se_skb);
+		if (!se_skb) {
+			if (net_ratelimit())
+				netdev_warn(session->priv->ndev,
+					    "%s: 0x%p: no skb found for completed session\n",
+					    __func__, session);
+			session->err = EPROTO;
+		} else {
+			/* distribute among j1939 receivers */
+			j1939_sk_recv(session->priv, se_skb);
+			consume_skb(se_skb);
+		}
 	}
 
 	j1939_session_deactivate_activate_next(session);
-- 
2.34.1

