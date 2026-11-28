Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=81.169.146.167
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795888146;
	b=vockpkigar+0jswh46oTapwCicbf12ZTbNqkZPpl/lzLAYybgr2kS653V99k9uU+WW66
	 F/roLTFzu3x53QhjAqCcHE1SpysqoxafE01sWj8cF20sKjucz4aP5hGO0CWc1PBSiQlhA
	 A9g/gNBpET+d2XIaNtud8yJLLbN0vKSn2wuGwyUWCfF5oIHVF8TO2rrZvjIqSNHaA/AKy
	 O1uZ1OqC5MxwDmUUIjxQm/FFw5w+8qRRVKl+h+od4PqFzql/1nRzkpJw7NSOBePgI6k58
	 5REmIPFCzNae3GqZPKTGcKLJL6WIXquuzmi2DMC3DGeDBbzLtIQKFvusSNMYFr4eoIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888146;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
	b=z1QyPFBvv2jDXYx0woeXfHLm/IQ+siaY9uKComSoLO5qoOjtAUBzPBjx/YJKikWipYdV
	 0B5zTBBe1EbSKTiNESy8zJjpYyEhPFPknvD3w1mgLyRugLcAUvPP2Bgvuc0QFoQbzP3Jz
	 RIUa/5uuQ5q/IN74/soFc5k2EFV5P226PgKEGB2vJpp1ys0VuRBTmJD3F9nlVSTKucr06
	 e3wTTiTixlJEYXUtZbQngC2D6zRTuWk7/7MrWybesezCvbJagei5NstS/ZEdufEgSBYar
	 qDtGtbmYpqA8E8l6vVwuprIIEgBYOsDOUTQNPEB2iVu5Sr1U5iJtTNr9y7BaDTeDg6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fb+NYLZW;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=5DDqAIPG;
	arc=fail smtp.remote-ip=81.169.146.167
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A997606A32A
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A997606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fb+NYLZW;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=5DDqAIPG
ARC-Seal: i=1; a=rsa-sha256; t=1795888143; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=NUnLPMYgaBzdQpGMberi1rEsqUtfzfF/OX65f1DlvSMOvXJBMnLjb1hY6QePS4Lcbd
    BYuXvP5mh2Zjw59Lqtsrn2y0EVZ6z+1rUho93qdkadyQsF1x8yUdcyceIdPgvh20Ragp
    ITEtS6ZUqqCkohg6UDRgF/nyGQ/8U98PoDdUsf6dnBumkKMWfo/Kh1NSxfpe8Q2H0wov
    izzWaGzUK7ImXdwjY10T9T2MA8XRdv3w9CLpfR1kuPKjv/GXTSfdX9rE8hIiwVbfW+gv
    l35/61x072p+adifhI7Gl1Wy9HQZhqCJQO0GWYtgrR0GH5qBq2/c9T9yI0wwzP2N2MX+
    pEbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
    b=jU1TDyI5khPh7OhVDEQYQchZry2wFpbYPGiB2j+E95k2jIIP2Ahml9ZYIUnh9JQo6K
    BFvju8yq8PpYbEMZXQI12FwU3seYBDsCndSL8ty3aSrS2rGK8EuIfqXP82+J3Uf5ircI
    c0rCoXEgjxO6UgFPPhr3nBpCYXTArd050Xc4lqd1j4h6TuPCeLk5m37bTcpP9Pe1zcqS
    286wzQ4h4TCmDObb02vw3ShTdUIgXWw7q9iOXmBtvUkyPopON0i9C0lt1zQynyOhtX84
    2F3Q7tyNO0qHn+XSVoynXI3TzsFyxfpnof/hAgohDBBKbOsc0dgxL3Bva2tpfE5Be+aF
    DVeQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
    b=fb+NYLZWjC5pG1/GAssKh5GbA8eP8HNbAE+QA1pFjf/Wnyv6+eYzQRIbspDzLnU2j+
    114mFwj74yfl/q+z+gmQcnn8CK4CzeC66A+91RK1vysr/cQdJY08xaXgdGkLWpL2KI1e
    yPEU3jRUx55FmJ0FKBiG20SUzm3t6GqpUhOF59pDZLxbfsd6P7RZX8iQ9IhnQmAFJ9Gs
    2hg332uk7SBvh8SbmeyFxV/lU2e8ILqCEyiI1XD1B6ByuWcjO503F2eL7h34rSJz6ih8
    3QeKU/MxciyLNMqzqMmcZOb/2mJrB1af7R8kvmRQXRX7Aruc1g67qYC2HHcrUKPjG46N
    Lw3A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
    b=5DDqAIPGS7w+zBhCgQ33mMTMQw+MCsY/eSWLVji0FjQ3EhdTlHCNlAeXZZQLeAqAHt
    Ayfm7p2sACbmbIwqc3Cg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn21VA
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:02 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:48:57 +0100
Subject: [PATCH can-next v2 05/22] can: isotp: check the CAN_ISOTP_OPTS
 values before applying them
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-5-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888141; l=2542;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=xzdnV0d/LjVxjv2l+ZQPv5QWL/7Y6DX820bKLDRR5zk=;
 b=WVHpD75YTQJ7sKrh/VLgF+Ade7Ms9fksnpXsbV3NmcqV7PGIUtdDnhV1Zb7gozB4e7MdDxi1l
 1i68ANa2geIAij0GGR7sTcIgO8bG8C18S1/sdyssK9YXJjZ5QZplOLl
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_setsockopt_locked() copies the CAN_ISOTP_OPTS values into so->opt
before it checks them. When CAN_ISOTP_SF_BROADCAST and
CAN_ISOTP_CF_BROADCAST are set together, CAN_ISOTP_CF_BROADCAST is
removed and the remaining options are applied, although -EINVAL is
returned to give user feedback on the wrong configuration.

Since commit "can: isotp: use a private mutex instead of lock_sock()"
the option values are copied from user space into a local buffer before
conf_lock is taken. Check the broadcast flags in this copy and reject an
invalid combination before so->opt is changed. A rejected setsockopt()
now leaves all socket options untouched instead of applying a modified
set of options.

Use hweight32() to check that only one of the broadcast flags is set, so
that further broadcast flags can be added to ISOTP_ALL_BC_FLAGS without
changing the check.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 650d93e84c8e..8817f0ef7fd9 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1738,34 +1738,32 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 	if (READ_ONCE(so->tx.state) != ISOTP_IDLE ||
 	    READ_ONCE(so->rx.state) != ISOTP_IDLE)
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
 				so->frame_txtime = 0;
 			else
 				so->frame_txtime = so->opt.frame_txtime;
 		}
 		break;
+	}
 
 	case CAN_ISOTP_RECV_FC:
 		memcpy(&so->rxfc, val, sizeof(so->rxfc));
 		break;
 

-- 
2.53.0

