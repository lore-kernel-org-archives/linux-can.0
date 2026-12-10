Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895141;
	b=5jYYTc0q6eP/6EYyyU0qQzU1c/5w7/tTfN/nI7R4SvdO8XPOLx1zai+ohmo3oHStvZtD
	 w5/zqvtOLIfP2KznWuRJnx6InrYBSY4I8qjtsU3YSjaZzBQiXUrvl/mUEcC+zhS/PMUKJ
	 jxEhGoLXXIJ0FjWCyfYJ1fA662ZSVV5sPdhK6SXSHGMBf36fErUhf2TECbTD7Wtb0HBIY
	 +tbIHbJrIptV/y9j8SBjhn4YaWiwWsn8aXdfLeDeGTL0bbaGt+2Q6RXEhwd2lTdyfaFJb
	 sFHHMz8dtk9kRwM2NsPn0dMF6pZKxBESuguGr4W8FL9OGtWy0eO9NZRyczw7TGLJRMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895141;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A9spR2SfB/j3cElbrHzj9cdoW15deeuuc+1le6inIV4=;
	b=Sw90Yppa1LKQPgZzgyLN0Bk5DLcl2+hhI9B+ZHPUDtK0UjRE12mNedSdieXyc3vUFZNE
	 a8svpX33ybGDWbh2JX6VUhsW3TK5CPAO93vHr9B6643pmOcapzd2T8O/roopaO7DdF/PB
	 OsWERWu4vylnoKlUHpbLzaJXEFx24CwXaTHncv1CfBntdcT9uggwHE9xoWgxhv4Ck875w
	 76LaBWv/yR0C9tb+j6v/cQwe9XKRVn+vCbyqJSxknOm8n7DBasdOYbyAy05DV/tgBaynt
	 S74sXpnDyN6FbxGGVma/uc6bMiGiHGOBz/oG42rg4OiArjm6MbHPkqzWesKnOXVzorg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Qev7Z8CY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A8F606A680;
	Thu, 10 Dec 2026 09:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A8F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Qev7Z8CY
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5827F205C76;
	Thu, 10 Dec 2026 10:32:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895136;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A9spR2SfB/j3cElbrHzj9cdoW15deeuuc+1le6inIV4=;
	b=Qev7Z8CY5o6lhRDrDsiz2Rgih9SWEmSadvtMyNEopkAhEER7W3VsZfKlEGMReNMZ2x2zC9
	kImbtX9rqffUrqE2xst8GF2bizMh93C0cLGA6SSqZF1F2GntcMadKDsvUAkScY2Veuvir6
	Z2oI573PBXcTUiObJbBWX44zu2KJlsFi1rY/s4jDWsgjpr6EY2XTz+w6uLIWLv96k4jsqd
	He3yj7Ve9zqHutI654QDJZf1jvu1/NVGcsTifUp18dH2gj3khFL5nygeREhPJizNW3n42d
	0VqaTUCMQY5hN7rIaV6uOMaSAgqMXGToV1KUTx39//BoE07iKrjl9pwjjlqvZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895136;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A9spR2SfB/j3cElbrHzj9cdoW15deeuuc+1le6inIV4=;
	b=UIf1vE/bBTKQYRBj7pNoIqlgr+z81DuqqTQFpJ1sUHs5cVHGhcQ2W0Dv/ztTIHlN20fbXW
	DUmZQS2KsR3EHTzLwtvmkOY53/6ILgZzXWEp4jlWnKFjrvuiwMfIFhwcMymDQ0/V1EQQdV
	Hhy9ErsI+T4qSKI5y2QoFPuV+KM8ylmrDs9DYB2Yk9ihDWI4EWPUSUPBlVzK5bR07+mQNE
	bFK86PobRGn7aAChxHcXImG+7soEIuqJFGBtOVVm2Hv/j7MB2Jtv3Djgx4rseH+XU/2Ir9
	GGSYJ+1vu7I4FIeyFi5ecPpTISv1ayLI5NBHTKXk9XLOFWhrvVSIO32CyMbgdA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895136; a=rsa-sha256;
	cv=none;
	b=PxeUPiKxKfSEvuu+0FlOY98jNS8OG1cGYMWUZDHSuk6xNSY4L9O5c78fI9Oe0nBTG1cilb
	2zEukoM8dynq22tMYY4vfJUBmLHfKGnmlsRVX8ku1y31SdxaFV/inr29t5FWrz2kEWex1+
	smcXuvztjcmOOa/EdLbO14RMWMPfdUyrdamnZCQ073ekgZZ1Ma6t5WuyfjUZD7e7/OI9Tq
	y7IgouGPX7fheYVODduwageGMO+moMmTcSI/S/J9d5SzyYOLInqnt7C07lNfR80Ade0uoF
	CL+SDMLnT14uvwIGPcbUzm5JewB/ndyRr0dQuHxlt+1h4/iXPsvN4Tm3yPoHCQ==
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
Date: Thu, 10 Dec 2026 10:27:46 +0100
Message-ID: <20261210093211.3771009-15-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210093211.3771009-1-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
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

