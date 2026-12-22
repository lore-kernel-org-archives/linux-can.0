Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972897;
	b=nMoTHDC2T8E0jMaJp0RreQx1CEW4Mh7lLKNsp+fulvTj4HIiE+YytAY5epeGQxVRu7Wj
	 faT7xYbpd9XtyYOjX1WzzylgNtrjM2M7L5GJhF/a9tQuXpfj8UYwc5XKMVo63nKpYEY8k
	 YaRCE3+Wnh2q+dNZmRgDsAvlEk9IHvGHn1yOjQPVYjCt3Zv9oKrYN0Sx1eCBC6vnLbJOH
	 EDXeY/9Bhmr7AAe5ag2P6BcQvQuwuQhJG3KSeTQ6YkZOfMVgVDXSf/0/vLCMZ37pgqfRs
	 GTg8dwK/39BeYHGCj/4ZqG7qtQ5o8BL3TwjEUTrxivf7/hPNEKkIZKVbU0zVwMAlj5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=KwCbhUwKzTuBl+w1EugSY4qH/o9Qvv/Uf57M1xJTizs=;
	b=IpZkGV2GU7o/uOFC9pPh5aeBfv6R3SUMxOoYbiDHLYrTRPYrI4u7VVQHNJCOtKhS0AN7
	 bHoVJ9qc4c6QZQjF1sID1qm8rxPBuagNFNwXqd3Kdnoz//RYA6GfrWAVV8ElQdqsToaK1
	 hJrmongQtjXWNCTrQ9DE+OXXs4d0wKruBXUVGaaD4Y0+RORwPBraz6bBlH9zdW52cY6Hp
	 wRcCtfisjrRqFDyOGY8LfYGjtADSSrFB8mv2oEao2e9DlStlzcoHIfLZx3SB0m1nMF8X7
	 mpPZg30PIKeOKEikQGnjBbSXLUyKKys47T1A/lHK/0reV6QMWUdg+j+03la9aespC1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K5zg32iY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE588606A33C;
	Tue, 22 Dec 2026 20:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE588606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K5zg32iY
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 126DA205AC8;
	Tue, 22 Dec 2026 21:54:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KwCbhUwKzTuBl+w1EugSY4qH/o9Qvv/Uf57M1xJTizs=;
	b=K5zg32iYC7TF8TdFIA9ZfF8d8S4L5eMWIhi5J+vU1z+aVfezRhJ3w5vzo1qxt/gn65+D1u
	pMDlVw3G1xgSWgr64YkKjDSmMSkq+L24Wbdoq3spJm8kwviokloGElt1a9Dw+InWMTye2e
	+WyBIq0+N1z0Hfu12KG6ykirIXDBy6nJXI93SF01gl6AFuV2DGneavS/kmAGw3angdDi3U
	YK4j6YLtrqlyjlb/+Wh1ml5I+esv4ECNzcyGad1revaLpx2EWgY1gwWYQg4OrLoI0daNDv
	+iKlWGmWsXBIJaJVyAzFUwRAblAUPoL67pWmFT1hXZsCP5wO+zd3zJWrO4gPRw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972891; a=rsa-sha256;
	cv=none;
	b=bVvWVTLRISy6wL9N59UrG+S4aei+eflsE5D6f9csH1oh2U165oTOmKp3i2ah6uokkLB4ol
	Z55WgFhJD3tpYbLs3tJVd0JWuse/2bs/yFu5cK7zm7Q3dgxFT7lHy/gKKFv47wwFE/syo2
	mWkmxCpdAI2aj1BhFeGPdKS9V6KWSfUnlsH3C2Pfr11qQvjeRIiXerGWs+ew23z7/JMLT4
	rG+zcow1UXRqWNAKcPRwzsAmW8Exm32P/q2CaUuZ5m9Zs2vbRjpoDoY4x2iRADpXBq9Vz/
	7FY5sf1RBgKY+4iWctwWir7AP1eUqrPxHmxfV1y2C3ho4geqB6wpeFm07su/hQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KwCbhUwKzTuBl+w1EugSY4qH/o9Qvv/Uf57M1xJTizs=;
	b=a8kT9B/8w0diq6QwBlts58MmyvsOiS3M7Sj6DMO8eHRtiQiLRrwKjhRio6Ucule9EAFQUT
	iCU3UdEB5ZDaAuCxnMSXahMsuUjvfTpC/gnGRbA+TZTjIeF9N7hr3UARC0bCGaO4hKhWRN
	Noz8PhZLwvvDqo9N4Evj+HW43ZUObw9c9iUQKNxufFGgdKieJGY09WbdmGW+kha43mdr8p
	Bn8UQk4ClmL2ns5jmcWnyT7zYbUNYiAtumfJ88LXkNvD1m6uEmGXGYhu1gnu793Rw5rMAU
	nViQJK7TPSpn4PcIVDt9NSmjY6U8LFQPzgJ9NiQE4sf+cdzRuNvZWWJdIwRdLA==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id B8E95381E63; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:51 +0100
Subject: [PATCH can-next v2 08/14] can: j1939: transport: abort a receive
 session on a bad DPO offset
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-8-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Abort a receiving session with reason 12, "Bad EDPO offset" (ISO
11783-3:2014 Table 9), when an ETP.CM_DPO does not point right after the
packets received so far, or comes after the last packet. The offset of a
DPO is always one less than the next packet of the CTS (ISO
11783-3:2014, 5.11.4.1).

j1939_xtp_rx_dpo_one() stores that offset without checking it. Commit
0495e9b28d47 ("can: j1939: do not pass a NULL skb to the socket layer")
prevents the NULL skb crash for an offset past the message, but such an
offset, or one ahead of or behind the received packets, still does not
end the session with reason 12.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- Also abort when the offset does not point right after the packets
  received so far (sashiko).
- Drop the timer stop before j1939_session_cancel() (sashiko).
- New subject, was "abort a receive session on a DPO past the message".
---
 net/can/j1939/transport.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index 2f997df8607afceb7a755d70aef71ccfabe377da..c220f27a97637a4378ad5c51d07f0cb460a39126 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1957,6 +1957,7 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
 				 struct sk_buff *skb)
 {
 	const u8 *dat = skb->data;
+	unsigned int dpo;
 
 	spin_lock_bh(&session->lock);
 	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
@@ -1967,8 +1968,20 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
 
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
+	dpo = j1939_etp_ctl_to_packet(dat);
+
+	/* a DPO picks up right after the packets received so far */
+	if (!session->transmission &&
+	    (dpo != session->pkt.rx || dpo >= session->pkt.total)) {
+		netdev_warn_once(session->priv->ndev, "%s: 0x%p: DPO offset %u, %u of %u packets received\n",
+				 __func__, session, dpo, session->pkt.rx,
+				 session->pkt.total);
+		j1939_session_cancel(session, J1939_XTP_ABORT_BAD_EDPO_OFFSET);
+		goto out_unlock;
+	}
+
 	/* transmitted without problems */
-	session->pkt.dpo = j1939_etp_ctl_to_packet(skb->data);
+	session->pkt.dpo = dpo;
 	session->last_cmd = dat[0];
 	j1939_tp_set_rxtimeout(session, 750);
 

-- 
2.47.3

