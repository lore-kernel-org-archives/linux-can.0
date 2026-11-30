Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009676;
	b=C75GWo60Cpp4PxLOLPDgjP4JDDc+jw83UocSUTBaGXl5YLFENbo4rsoyXNy/dK/YGz4l
	 N2Vmgc1cBMFAE5oFeSnCXtGUNu/YKKQyEqWPMo1GRsuKkf4B1DzFlrQLcwTFyXSgfRdEG
	 JujrYsIOxe+uV4DxrtRFWn4jFteEgXDx6w9nmg8vucGNwjr2qCuLHp80wFAUdR16DphUu
	 in+4dMkG6PW98qtfVuKSUNGRG9ByEkINNTTa0XVyxpJztxASGfnm/ghzl/HgNo6Y2zCBv
	 wh7OO51BfFmQM1N9omDw7mh3gCROK1Snz2mMg6NI1X/ekJeE38ApbIh4iXhOt6m2h8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8mI4kqcVcfZey2fNTECFj/8CMH4Rq1aRjLCW+JaeOqk=;
	b=bYPZIxH9DE7mUCc2gUx3W/Jl3dbZGEGc+rZfdrzbp30VGeFdBrwo1AzuUCHASalqVJo5
	 LU74YP/DrVP7m/Ytu6HTvw4MNvF7UPszS/N8yd24FKauPGLUbTmTila1hsI72c6EbFdgo
	 BUVEcWM/0IL3GOM9wRfU5Sfx9IbzMyiozEh2hSf5gzzw/irhYnySkIOpNuS2k3gk+YQCu
	 fTz8RQBhSMskL/LY2JRG3nfD7jEpV4fGdUGMRZqgyjktOhnr+lUdv7MfYq8EHHvlK25wW
	 uOKLdz7ap+7T2cd25dG3oSsIMM8eyd0Wjq/CSmoP39WQnDdfPdSn74FzKprPzzU0Rpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BY5W0TMr;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63EDD606A32E
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 03:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63EDD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BY5W0TMr
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso5589128a12.0
        for <linux-can@vger.kernel.org>; Sun, 29 Nov 2026 19:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796009676; x=1796614476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mI4kqcVcfZey2fNTECFj/8CMH4Rq1aRjLCW+JaeOqk=;
        b=BY5W0TMrrjQPEZew6FN8w0G4+lTTAAK3fZTSjGxUWEZJZAl8Dsy3miKQuSrX3Ovpzs
         /SAYqYVimc/aP9FXW96tCm3KgsHtQJJXXHdFYQzNu2DI9SyC5d3i8RZzH3IcdO3cwcGe
         hpZzSh/ZSoeMVbwT8F7iWy9BqgID52/lMsKZ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009676; x=1796614476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8mI4kqcVcfZey2fNTECFj/8CMH4Rq1aRjLCW+JaeOqk=;
        b=lrhiK513+jS4xuNibbvD/YX/RhWt4YqJxE616B/1hJ80lk0/Yc4wq96BqbGktvVGyZ
         Rc4UuA5vqpIwNrctxwOGN/553U3P3rdTUlAFtAcdyMzCtbsyLOv3dK4Rs+qoBvpW3pR7
         JtSpKuoNU9odg4clhzvwJBxeCmhC33sNZXJT7DOaZQwuzZo91+7PC3Zqsx1HWgPoMtgr
         peCWA4YRTxHuF5liOTqfnpcni0aA01pdhW2o7tFn5Sb8M7fRYzJyVHjDWQHtzTwdyQui
         WnBMSeLpPYMm55gMeUv3c8Fef0LSzLeTfBAqBE+RJA22iJYI6KKtt/oVDqYmBirKGr5G
         tT9A==
X-Forwarded-Encrypted: i=1; AL+hErFZ5Ry8nfIDtS/EmAYL5csLshCds/DnO9jp/ZYa9JFxosaraQcjbmrLJo6osJNfV6Gg9nl1x1WLpfo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fiyKzKKSMz8o7PlgmCanK7oqJZr/l7VIWtv/sJ5+7FxvJx3h4
	IDfKpC8IcCg3m6ABPFGL/jPBfyoDYf9v9eBFtJIVCRKefDvTpzunHIrfUAdYWOzDjOw=
X-Gm-Gg: AZFdTZfoi8Yy/iOChPYWH+8h2mQagW/pCqd30gfRh5pwYRgtpeLk1d6DEnICtiGkZH4
	hG/tyZ/CL9Yi/1yKb28rvKEp6/d1pvAS5W2IIEs88tSEO3hcpiO12YVDRf/PPBDCySdkXAULUa7
	KrHoYZxoVHGuLHS6YiK++CXelT1faU7l8s4jRDaROAxQFCJMampQXZIX4wOxmcZYnazaaJ5q0vO
	kaVVSRxQ+97AztE92dUg4f/hWKH9lKCSN/Ve54lyKUp9WDsJJDc3oPY68tcJ6u2ItDAMwDIHdkZ
	8+rNQNR3bkzjSfbXHiP7PPiSg2cv5d6a1+SIdrlu2Ne71HtnrOFs/oK8eLe6VZt4+yiKcBA7emM
	1dwrJxzQtEuglal41WiIjgzjnJzUvVVT4S7H3TSjj2PTDE4iudCxsa9Eg5VU2F2QnuKtbfT66gy
	/Bf08CTOVgwTd3kw+QQ49clpbM3lel3tvlWHFdzh4kpX19C0rZZAFRuRkbM93wpqXM2Gg4NfqjX
	vp7sjI/TVbkrMnSiCCGsCMVgU++u8r+sKGrgxLR7bOwZDjOAWXV8BVURQvi1HlO16NR1DZn0klD
	KZ8pgxDxl32Elcn2ITvZt7JihxOGiThPnCiff9ggM5xVc6G8/f/Fu07wHbizg+OrhtFnj+IwJsV
	slkcdoj/XBRQdE7yxSyWxi8fmtJD6eooHqMi7M1B8ILoM4F6hmpqAokbVc0pj+qyi
X-Received: by 2002:a17:90b:4d10:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b41c852826mr31492595a91.9.1796009675668;
        Sun, 29 Nov 2026 19:34:35 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm34714519a91.14.2026.11.29.19.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:34:35 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org
Cc: kernel@pengutronix.de,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH net v4 2/2] can: j1939: reject an out-of-range data packet offset
Date: Mon, 30 Nov 2026 09:04:22 +0530
Message-Id: <20261130033422.2143435-3-piyus@iiitd.ac.in>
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

j1939_xtp_rx_dpo_one() takes the peer's data packet offset and stores it
without checking it against the session:

	session->pkt.dpo = j1939_etp_ctl_to_packet(skb->data);

j1939_session_skb_get_by_offset() then looks for a buffered skb at
pkt.dpo * 7, and j1939_xtp_rx_dat_one() copies into the session's skb at
that offset.  An offset past the session's packet count has no skb behind
it, so the lookup returns NULL.

Reject an offset that is not below session->pkt.total and abort the
session, so the peer is told rather than left waiting, and complete a
receive session from offset 0 rather than from whatever window the last
DPO named.

Two consequences of aborting here, both handled:

 - an EOMA can still arrive for a session already waiting for its abort
   to go out.  Completing it then would hand its data to the receiving
   sockets and queue a second RX_ABORT, so j1939_xtp_rx_eoma_one() now
   leaves a cancelled session to the abort path.
 - j1939_session_cancel() is a no-op once the state is WAITING_ABORT, so
   on a second out-of-range DPO it would not restart the timeout cancelled
   just above.  Deactivate the session instead, as
   j1939_xtp_rx_rts_session_active() does, or it stays on the active list
   with no timers and holds its skb and netdev references for good.

The NULL skb this used to produce is handled on its own, as a mitigation
for stable, by "can: j1939: do not pass a NULL skb to the socket layer".
This patch is the protocol fix and deliberately has no Cc: stable.

Found by AI-driven fuzzing built on top of syzkaller; the analysis was
then checked by hand against the code.  Measured on current net.git main
with KASAN, over one vcan pair, on top of the mitigation: the offset is
refused when it arrives ("data packet offset 16777215 is not below the
1171 packet(s) of this session"), the mitigation's NULL-skb branch is
then never reached at all, and the EOMA guard above does fire for the
cancelled sessions.  No KASAN report and no panic.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
 net/can/j1939/transport.c | 41 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 39 insertions(+), 2 deletions(-)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index fa30273df326..187a7e6849eb 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1242,7 +1242,10 @@ static void j1939_session_completed(struct j1939_session *session)
 	struct sk_buff *se_skb;
 
 	if (!session->transmission) {
-		se_skb = j1939_session_skb_get(session);
+		/* the whole message, not the window the peer's last DPO
+		 * happened to name
+		 */
+		se_skb = j1939_session_skb_get_by_offset(session, 0);
 		if (!se_skb) {
 			if (net_ratelimit())
 				netdev_warn(session->priv->ndev,
@@ -1426,6 +1429,18 @@ j1939_xtp_rx_eoma_one(struct j1939_session *session, struct sk_buff *skb)
 
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
+	if (session->state >= J1939_SESSION_WAITING_ABORT) {
+		/* This session has been cancelled and is waiting for its abort
+		 * to go out.  Completing it here would hand its data to the
+		 * receiving sockets and queue a second RX_ABORT, so leave it to
+		 * the abort path.
+		 */
+		netdev_info(session->priv->ndev,
+			    "%s: 0x%p: EOMA on a cancelled session\n",
+			    __func__, session);
+		return;
+	}
+
 	session->pkt.tx_acked = session->pkt.total;
 	j1939_session_timers_cancel(session);
 	/* transmitted without problems */
@@ -1831,14 +1846,36 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
 				 struct sk_buff *skb)
 {
 	const u8 *dat = skb->data;
+	unsigned int dpo;
 
 	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
 		return;
 
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
+	dpo = j1939_etp_ctl_to_packet(dat);
+	if (dpo >= session->pkt.total) {
+		bool was_dying = session->state >= J1939_SESSION_WAITING_ABORT;
+
+		netdev_info(session->priv->ndev,
+			    "%s: 0x%p: data packet offset %u is not below the %u packet(s) of this session\n",
+			    __func__, session, dpo, session->pkt.total);
+		j1939_session_timers_cancel(session);
+		j1939_session_cancel(session, J1939_XTP_ABORT_FAULT);
+		if (was_dying)
+			/* j1939_session_cancel() is a no-op once the state is
+			 * WAITING_ABORT, so it does not restart the timeout
+			 * cancelled just above.  Deactivate instead, as
+			 * j1939_xtp_rx_rts_session_active() does, or the session
+			 * stays on the active list with no timers and holds its
+			 * skb and netdev references for good.
+			 */
+			j1939_session_deactivate_activate_next(session);
+		return;
+	}
+
 	/* transmitted without problems */
-	session->pkt.dpo = j1939_etp_ctl_to_packet(skb->data);
+	session->pkt.dpo = dpo;
 	session->last_cmd = dat[0];
 	j1939_tp_set_rxtimeout(session, 750);
 
-- 
2.34.1

