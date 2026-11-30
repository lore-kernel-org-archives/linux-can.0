Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033559;
	b=ZJqaTtOVtaAqLFjVEnuXNlg1TQG6YwNSU38bFbDqC5x3PlM829Jrul95xCBVW3mY3YyU
	 Ej+E3WopsYvQYhXtwG4K9HC8lDGHuxpXbbwi3pe2c9KFaMq5F/Vgf/mnDAb2t49gcxZpz
	 wCUs+WsPxQKU9IS5VZ9s22OmpgwzwvD+oU9MiWzry43tvWrtgojjM5g2avw9Evh6OhmIg
	 qvDvTD7eb8qwIej9Hodhs47qm2j/QDP5FqGQXXcdJgmkLQFmqi9fIdWJBYagi3KEmMU1q
	 CPe/2ZjDlSJfgjeciW0B0bvy9mUMxR0+5Z4pNF37Q3IOTtwRTrzpV5e702zzB9ESsJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mV0aPCCs38LQqZAiNU5TqQrzt71oCPCclp+tZQWg8Ug=;
	b=rwV7oV+4xQYaawAPsii7ej/CFGRVh/dGilN3sCTKFM6qlfXNGAF/si6jE29OMBeWsEl2
	 bSpB3gDCSIJvnY/QKa1PWmtmy1uZW6K5+p5IjXNBCaT7oU6FWwKCz8OoMhPezWBW7xxoA
	 ZlqPF6YHmX2AYdg4yIsj5OzCGg3Ewd90vcFEsr2Ir2bVyHts9ByfcUe+WFy4JVL6yqcvJ
	 8GNsOe1cuNuWlm25PRCcPfROikZo/Q3svYq9eob7wA/PI+vDntgWeFVVhPskg1GnnxYts
	 sJMVzh92V4wbpNevjgccvF8PXVsrClbb4MOqV5YeaW6bIMB9Uvq4c6dp53YY3RpURiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=SNk28xZx;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E9D606A320
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 10:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E9D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=SNk28xZx
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdb9f760337so5430231a12.0
        for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 02:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796033558; x=1796638358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mV0aPCCs38LQqZAiNU5TqQrzt71oCPCclp+tZQWg8Ug=;
        b=SNk28xZxQhKRCfM6VXeGlHoVA254hilgrMk1Vh9loWdrpwwzdt8+5Xv0qTGzBeFsRv
         Ew188w4VdLlFmVDmJe4QDbqPd0v6GyqDGMfHWfTPdrbTVRv6eugQX+xvUVkHqMLnAMRk
         iBNH3yayoM7pD5LhB4mpnVKM8576159crBeY0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033558; x=1796638358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mV0aPCCs38LQqZAiNU5TqQrzt71oCPCclp+tZQWg8Ug=;
        b=cQP3skAmbEdyxKHWRNEKQzHmn4AxxUIwd58qp74zy4RDBBhhFTI8nMoQakVa09441U
         n/qHUfR6qlL+NTM7yI9WYppJDmUTxoxOK2IHhRHK+3d76j+P5WsJV6z5AEldEauKWODi
         YlwTUS2iySRq5ys2HYSdvvySgBKSJznN9LWkN/QV2IKuGr5Js6UPGz+pf2TmvHaSdpif
         5o4FrhFT3q/gp54IFwz0AV+GD8JebcF2CmbCcqPAWdOwvWytN+AgiJO40QChWrbvZodV
         WtvQPuNtO8Qg0br2mLrSHBmNH9tKnpHpiJYRY2b2kPfmIkT39zIg+Gx9xH5WSHc0FfWa
         y5vw==
X-Forwarded-Encrypted: i=1; AL+hErFT9qgagjZV9xg3af7g1EPo6xT38RteodCptvZ6qFDNXSRUeVanIyENBuTxS7ROJL0gfnSe2OFqRD8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ppn1zJ9vXLol/WLjyRaA7DKKvls8Q4NCioVMdqR0RDIO7yNsr
	oG/I0cwEeb2v2bkQKUGbPLMFiWEprdnjSOEX54N7eZ6bVuizRcRBUc1D3QDstHy7ivM=
X-Gm-Gg: AZFdTZdG8VyKxyU/Xrro/zjag4ZZ2Zhx+Jy7tWCCFa7tZ3NW1Zk4LOYNL52oNwO1lkV
	a/2cApU6njJm6ZZZs3hCwMU8G4+8+pEU3IeJvC2jAaSrP4ofRdFGZJvy+Hv/xr8XnL6xMzBR1xV
	W5/Urusnppwze51fZHkmyxdritclRWcPZU2MSmsj8qYSw6RUycunHqwbKr2LgiwDTAgk0ZO2D5e
	goqsDvToVSikcjmiC3azYJwH5g8HadE4RilxyJsXqQ74D+LnHGXm2eYdXFpc0DxV0Hz9qxxIa8V
	nECkdR0AykpgzJS+VWPidaQgdCE5Ti1eAil30MSIuLD/B8tleDKnx9xzx8RV8WfaQM15gIi6YV6
	CZwDq/BshV4rqkPmKYvbQxws6KCjxBMz5sbxA01odIhYhBSqkmiCbg6j/3rWDfQ2GNI85qmELXj
	eA6umP9Z+KJuTjCemkp9b8sa/unS4tLP4vCC883UZh3h8xNshWQEgScaQ4gXa6Afp4QWiQHKcLx
	5BpbcUAdUs9K1cEiuIxr/rM+m8ti3239xxieKhiVKP0qdfmblZfG+D7v6WrMj9OLtsJs0ioe7ai
	Vd5wOxWM3v5SWY/yPD/MbG5ao59fj9ijM02E8SOdmrOdWkKMqAZBmMzAIuhBrNokKfl3PkuIdF5
	NHihBXfQQVUkr5z/KJbKCoGUCZQETn8TXZlRTsGc/b8rlwidNw7PC2DKRbTnI6zVhGnl5HJjGKN
	/GPyriE/ewmQ==
X-Received: by 2002:a17:90b:380f:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b41c97c88cmr21257515a91.40.1796033558074;
        Mon, 30 Nov 2026 02:12:38 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm20350821a91.11.2026.11.30.02.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:37 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org
Cc: kernel@pengutronix.de,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH can v5] can: j1939: do not pass a NULL skb to the socket layer
Date: Mon, 30 Nov 2026 15:42:32 +0530
Message-Id: <20261130101232.2464732-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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
frame is sent to the peer.  Those checks need further changes in the
session code, so they follow as their own patch once this one is in.

Found by AI-driven fuzzing built on top of syzkaller; the analysis was
then checked by hand against the code.  Measured on current net.git main
with KASAN and kasan_multi_shot=1, over one vcan pair, with the same
reproducer each time: without this patch the report above and the panic;
with it no report and no panic, and the new warning fires once per round
of the reproducer, so the path is still being reached and is now handled.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Suggested-by: Oleksij Rempel <o.rempel@pengutronix.de>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: stable@vger.kernel.org
Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---

This is 1/2 of the v4 series resent on its own, as asked, with the "can"
subject prefix.  The DPO range check that was 2/2 there will follow as its
own patch once this one lands; it does not apply without this one.

Changes in v5:
 - sent on its own instead of as 1/2 of a series, as asked
 - [PATCH can] rather than [PATCH net], as asked
 - Oleksij's Acked-by added; the paragraph about the protocol fix now says
   it follows after this patch rather than alongside it
 - no other change: the hunk is byte-for-byte v4's 1/2

v4 series: https://lore.kernel.org/all/20261130033422.2143435-1-piyus@iiitd.ac.in/
v4 1/2:    https://lore.kernel.org/all/20261130033422.2143435-2-piyus@iiitd.ac.in/
v3:        https://lore.kernel.org/all/20261124181757.638280-1-piyus@iiitd.ac.in/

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

base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
-- 
2.34.1

