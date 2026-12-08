Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762052;
	b=Q+mYrLkkKpiDs25JYNpLEDq1NTHBTUhUOSvkDI4fFmoKncYZDzDvPwlALC1OSPgVRi1a
	 zfOzQMYYV1tJyfCBxnCkCQ1qtw1NCL51Sy/K42DguojQnzNBErVrUGAPPFtUd9Am3rwxe
	 JVl3xBiFrq+rNYE7bbOurtO8aWPN2vf1kFr4Ih7I/jtlZ7JqmJBH18dsEoLLvr/yxKV6m
	 L0f72EuIW9SQ4qUhZAc641M9ybdUMyPFqgiDWFte8MmdGM69C9zL67p5lZOkvTYLXIMZq
	 bUe9VSU99VwMu2zGNe69pqzuuarmns8cuJ36ehYGXusAULIJRxFrwWAQ7KrUPcKFABw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762052;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IJG3nSFZn1Es7qwG9+KuhFHE60xfQ5bLot8UunUdnY4=;
	b=m52TLisk/JUvthrQYqNJYQzBijkgSMerwe1aBQt0MYBF2C0fxl5rg82aPzI7yPj4FKD4
	 1HMV42J/hiMfG7VqIhWKF2KBRIVlZtF2HljmS8qDof6XXPz07/EBEmdFlTUCe990W6nG/
	 paS8vXI24Sf9joKoJzANmNv5W0GfHBpxPhvwoZgWege+k5TtseGcKgGa1tdD/raw+hN1q
	 XXcubwoN02r4has+IFNS+6PrQ0yVJ1hCW6JPaQa+j2Jr+SkrFWiLZf7gpa1LWMXTOda1Y
	 1/3E4Acqw/SVwxGdsRdzBHnCXly/we9DyJAfb6p/ZOd2cRt+1XS8Ni1jdW0l4tXKxFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UAyxejwN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF1D606A32D;
	Tue,  8 Dec 2026 20:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UAyxejwN
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E32D82021D6;
	Tue, 08 Dec 2026 21:34:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762046;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IJG3nSFZn1Es7qwG9+KuhFHE60xfQ5bLot8UunUdnY4=;
	b=UAyxejwNyb9nXxFEWcFBJH3bBe9T/aUsYx1mIVpY18gpmMzPOCSJfOIF0fb45G6DV7ySJN
	oL8DEy4uSsNoCHyHxECOmcxIT63+W/D4NuZg6Kw3aTz0X1Sf5kmlykztsqT/w0GqfXOtsW
	0fkCSAOIA//UvubOhCOPKvdBv+oNIXEOmCSBfFTPwhVmBjRpwPTx7A68eoLzZRJfADor2u
	vzBdAyetrV9JwcKHnGwuiYI4kVbrSvcqwR6+vSfXKUesv9v7MICIrJpALKHjjLMYAaKBJi
	JJmCShsIZs9q9NwvrGh92DQhIfHLpJGJaGDdms0HdbfvbBjTYbiqKuyGpZrQOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762046;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IJG3nSFZn1Es7qwG9+KuhFHE60xfQ5bLot8UunUdnY4=;
	b=b86XJvT/0jD48XEpoQUEDSHKAb8TM+nEBu0YI1wwItTp8wharKD1K/ORjz5n7zkwzzGmSG
	34sFasiWSMw0TlDZ40hFH+MCgqBa54ZDfmPmje39bfPAxOkDXCx3uVAHQOYZPWewWMKhIM
	xXF7NVwsIY2kxFizQugjmNtcV8b48dOIdWW9Ip2zOdTjIDJf6m6/6cLTfb6ZX+zOPV/gSB
	QYlfMuq6iKKoKq3Ps0bdZJo8Sw8Ugo7b48Uoa1yCh15xR6lNLFLFvdnlX4CC2REldp5i8h
	0CwW5GJ8C/aodbCbBlUGgFjo3jmk//vN1ZzZV85fUDiqDmkiclSCNMT2isos9A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762046; a=rsa-sha256;
	cv=none;
	b=SrXkNeCjhmQX3AMfGbfpe9RwpH7f4xvBy9jaJflvdQBxZYUTwcJoajmOGpVX41JHQyA9pT
	xiDcisIWTNTqVhCYj2ojSlnvr68cnWDIYEO9Xqg94I0HexHMiFz4+1dBWWfYtje1SoGjyE
	s42wTHBQpRJ6FoAYmDet4iH4q2ugX1LOCjFgTSUk9f7vO/Hp+xhiCeMs7hu7mdKg07xPzt
	A6mK7ZyZySvh2eBd3vKcmth+mpKO32p6WraO/v8QQM/T8WCjn1cbQ6HxfvChaN+CaBKpny
	WHOm8FO9GbWTTgzgLHEMGz/e/0zGNxTOInQEcs1AIxfpUJ5kI27im0HIIlHHDw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 14/33] can: isotp: check the CAN_ISOTP_OPTS values before applying them
Date: Tue,  8 Dec 2026 21:30:21 +0100
Message-ID: <20261208203310.3507667-15-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203310.3507667-1-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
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

From: Oliver Hartkopp <socketcan@hartkopp.net>

isotp_setsockopt_locked() copies the CAN_ISOTP_OPTS values into so->opt
before it checks them. When CAN_ISOTP_SF_BROADCAST and
CAN_ISOTP_CF_BROADCAST are set together, CAN_ISOTP_CF_BROADCAST is
removed and the remaining options are applied, although -EINVAL is
returned to give user feedback on the wrong configuration.

Since commit 43c973a0887d ("can: raw, isotp: copy socket options
outside of lock_sock()") the option values are copied from user space
into a local buffer before the lock is taken. Check the broadcast flags
in this copy and reject an invalid combination before so->opt is
changed. A rejected setsockopt() now leaves all socket options untouched
instead of applying a modified set of options or making prioritizations
of invalid flag combinations.

Use hweight32() to check that only one of the broadcast flags is set, so
that further broadcast flags can be added to ISOTP_ALL_BC_FLAGS without
changing the check.

As this only changes the handling of an invalid flag combination, there
is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Fixes: 9f39d36530e5 ("can: isotp: add support for transmission without flow control")
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-5-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index b4cbf56253bf..b81a795524e7 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1740,22 +1740,19 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 		return -EAGAIN;
 
 	switch (optname) {
-	case CAN_ISOTP_OPTS:
-		memcpy(&so->opt, val, sizeof(so->opt));
+	case CAN_ISOTP_OPTS: {
+		const struct can_isotp_options *opt = val;
+
+		/* only one broadcast flag at a time */
+		if (hweight32(opt->flags & ISOTP_ALL_BC_FLAGS) > 1)
+			return -EINVAL;
+
+		memcpy(&so->opt, opt, sizeof(*opt));
 
 		/* no separate rx_ext_address is given => use ext_address */
 		if (!(so->opt.flags & CAN_ISOTP_RX_EXT_ADDR))
 			so->opt.rx_ext_address = so->opt.ext_address;
 
-		/* these broadcast flags are not allowed together */
-		if (isotp_bc_flags(so) == ISOTP_ALL_BC_FLAGS) {
-			/* CAN_ISOTP_SF_BROADCAST is prioritized */
-			so->opt.flags &= ~CAN_ISOTP_CF_BROADCAST;
-
-			/* give user feedback on wrong config attempt */
-			ret = -EINVAL;
-		}
-
 		/* check for frame_txtime changes (0 => no changes) */
 		if (so->opt.frame_txtime) {
 			if (so->opt.frame_txtime == CAN_ISOTP_FRAME_TXTIME_ZERO)
@@ -1764,6 +1761,7 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 				so->frame_txtime = so->opt.frame_txtime;
 		}
 		break;
+	}
 
 	case CAN_ISOTP_RECV_FC:
 		memcpy(&so->rxfc, val, sizeof(so->rxfc));
-- 
2.53.0

