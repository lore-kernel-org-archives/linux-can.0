Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895141;
	b=08GwcLvxX378tYLrKei8PuAxVe3gBUiZyDRjWe7VCy6oaIpr9WBtWs1LyOoya7xVbzm7
	 Gkx3yzKZpfzOAob3583Fcz/StJJPZaEhiYnosCJaXb1vFB55FFVfGXecimrdwBxMdh3hO
	 84NIiuetfdwFD1hXOzRN6hP6UCNWMYbfeqZoDrUdthtNR6s8FOBc8LDautuNOeA7Hq4dC
	 ioe0RIVHwlc/42m6Fk4wOZTf2pAHGGYpHv0c5e3aUbKdVRkVFDy0E0GuxSoa4ospYORfv
	 2dezlOCsbBrmtzQV5me1Er/ds3CS778WpPPkl/WKIF16ht1/u/uIXSs80x+a1cUBhBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895141;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kiJHUeLUSMfR0SaQl0hKgsp+PxVaLqrqUwqZQDhP2y0=;
	b=mCZiF7nPwFovPJ8ZZWQz1Dz9mrwpzvSi9nn3qdfHpOM1E91FyUtknVVnpsLw0z/go63U
	 6dx/cKx1AIWe1QTZrzXXG2odc+cBtWsqXL4zNJHGUImjysAxGlhWK55hkIUQSkmPR0M6M
	 CUD6IBeuXyQLRpVHHGRLYH4lDKdG1H/+SHhh4RBSVZCkEtKteJoMREJXgiouxvHWXmG7U
	 IIFB0R1UqxYnF/Q3LDnJ2hdEXdEtJ3DFkb4fSTbzKw4UDrU4kOTXDnOHbvlMCSpAOf+it
	 CxY7OgOswCVBVjkb++iG5kJB3S2Zths5uNeKh2Pk4iyJcrn6rIbToX8+q/O/yKBZchA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=d6ru1IQx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3D1606A689;
	Thu, 10 Dec 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C3D1606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=d6ru1IQx
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C3A66205C74;
	Thu, 10 Dec 2026 10:32:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895137;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kiJHUeLUSMfR0SaQl0hKgsp+PxVaLqrqUwqZQDhP2y0=;
	b=d6ru1IQx5wHklFa3xkK2CuLajtgwmqyozMS6Sy9ZzDdR5LH6HP0TMJB3ionIEkEIJgmTaO
	ArnC2kbRVpQ2jw78F4jJ6RtzNM4qjh3Q+jb4DEkdxm3DVQMvlaeYSUuVTX8a8MqrTPkG2c
	avixZu5Vg6LgmEFBI0IDj/V0Xk960HNbCgAVcEgW9CeOUTOrAtQEYCAhPUbzLBuyqgzG1T
	nKful2pev+N82/XaELvGZvpEAeSyz85cpas9rqSDXr0D7Yzcujw2HHSOvuILfAYa1+qNF4
	2SesqNPtet091PUhCcCgGCr3NJyQg+AwVN1teNLGAxuYexex/mUNG6WwahFf0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895137;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kiJHUeLUSMfR0SaQl0hKgsp+PxVaLqrqUwqZQDhP2y0=;
	b=EjpKJZIV5QbuvXkyBrciiKArlfMNE64PquBUW/RCSKFc6adzUWkUgV1knDEowVWD0Z52f0
	qcube2cnwHFl9IkSvvHljlQK2MhjQ15YmHKTFjU+TUjd/NBcRRLu7QcPbEspLJkuMAtuY0
	tJM397QOt4LDXMHOlVUfiM/xet5Pb1PEP8cdtiBUVjBjWQY0wedEiv6Ao8BztxzEbwhZ5M
	C5vhpWeNpozWMZKiPV6MLZCpFDOiq3hxWfQPf6EqiDjDjOZbWL1azG2Y8iMom4NR4AKIJK
	69lDBEezjKMqNnbuoqyaBcOBIOenbM/7fG/xXCr47Umgd16xbynf81DXb9cB+w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895137; a=rsa-sha256;
	cv=none;
	b=JGHfBwRM38GgHTOEY7LiH6QLY5to6sdvYTs/+Y2YPrvqxpHIbEW/R34Glb6gHm7PHX9Eb6
	EMNwASeTJ+Ctltg53ruwF5bCnttuWSr7MpdyUnMCMAELohpFiR7/rRtEb9QrFRRg+qNNzK
	1qpqxQUVZ/LFwoMn6Uc7ougnr8jJyHpyIdrgKUKFKF4FuiD8L754v12RdXJjU3yg+O9Mi1
	hyWXPPbaFsR4yqMQzKvqJFq8uKAbRBx2tZAzoLAaIxk8oJUiXkThafU8m57DereNBrdIZL
	At7I7EHRaOh5B3M2YTX5p/g+8bH+KVMcSc0mpJmuIOOf/2iPrhlHk6eheo14og==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 21/33] can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
Date: Thu, 10 Dec 2026 10:27:53 +0100
Message-ID: <20261210093211.3771009-22-mkl@pengutronix.de>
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

CAN_ISOTP_CHK_PAD_DATA checks the padding bytes of received frames
against the rxpad_content, which is only defined together with
CAN_ISOTP_RX_PADDING. iso15765-2.rst documents that CAN_ISOTP_CHK_PAD_DATA
is ignored when CAN_ISOTP_RX_PADDING is not specified.

Together with CAN_ISOTP_CHK_PAD_LEN the flag is ignored as documented and
only the optimized frame length is checked. But when
CAN_ISOTP_CHK_PAD_DATA is set without CAN_ISOTP_RX_PADDING and without
CAN_ISOTP_CHK_PAD_LEN, check_pad() does not ignore the flag but rejects
every received frame: SFs and the last CF of a PDU are dropped with
EBADMSG and every FC aborts the transmission with EBADMSG.

Ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING in this case
as well, as documented. As this flag combination has never been able to
receive any PDU, no working setup depends on the old behaviour.
Therefore the patch has no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-12-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index f7bb3e54d28c..fffd33935f83 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -435,8 +435,8 @@ static int check_pad(struct isotp_sock *so, struct canfd_frame *cf,
 		if (so->opt.flags & CAN_ISOTP_CHK_PAD_LEN)
 			return check_optimized(cf, start_index);
 
-		/* no valid test against empty value => ignore frame */
-		return 1;
+		/* no rx padding content => ignore CAN_ISOTP_CHK_PAD_DATA */
+		return 0;
 	}
 
 	/* check datalength of correctly padded CAN frame */
-- 
2.53.0

