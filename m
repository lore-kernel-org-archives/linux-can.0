Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762082;
	b=qyrjzQ40VCyO4vAClorEqQGoqbY7zoc9F7AyxcoVjzmp9l6XlVDFbHzJiZPeHskc1v1M
	 nhHzbKQtSvuN+uct56JNScs6mfLM9gzX4AcPxRWtt9f66hV4UWx1LSvPqkKFYYmLiD4Pp
	 EBGycC677SNiFnPnjMpTzxSjZAe1nI55iCa6AAmWgfHCncenqv4NE13xykDlj7EzvZE1Q
	 qwURVJtypms/0VlodZScmjRc83wm+rHgIS3agiI1QmfvibSoSCVjxGv9lOePA8EqxMiP1
	 WL3ZKXyx+2KU807BeRNrsyEqe99Picp83U02NDuqT+GlIXGIvpF4H0+rutGtzLytoTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762082;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=llz7K94dS3cGYDilT2glsW+XVI1kS4dJ2dvNr6wWltY=;
	b=Mf/3FswfyZFZQV3GFI6g7jFvqK5uLPnHIFnxnJAf6iuF4jQ0lVygrkIeF9XA6kf0N44w
	 ItADScduAjscpkOVNJLAhEaYD8iA3VJK3C8z6f4V5lGaOTRk85+T7q62lqYa+ChZRX8D7
	 jeULJgGByKERc9+8bTwoyxvUJs0XioaktA7QkGZecXTIXC4uNp7lT3xUs5OTaHiStK60h
	 7htKzJbejJkpNwBHaKnCUI6hSo6gB0Hhbu94ZSVsICutSqkvOwQzkjhT7UgKyMwhi4haD
	 UT85xOA5aH1Jsc/Qi20QfR4KtcjX4GfqXVu2mfTFoSIOloyOEzh1hocP9O7Poc/h6Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=R+4d6IpM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CE2606A330;
	Tue,  8 Dec 2026 20:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65CE2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=R+4d6IpM
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7A4E3200207;
	Tue, 08 Dec 2026 21:34:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762076;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=llz7K94dS3cGYDilT2glsW+XVI1kS4dJ2dvNr6wWltY=;
	b=R+4d6IpMiXPagAN+5xzxMGAFYpPD0jlNi3LgoiQcavQ0Zi28sYpkjg4frPAWNt/1T9aejm
	x2lDvvVCE1ENIfprN9E4Kl8heSljxq82xHEpB5ci1R/EpUjIK6Z9NP+HTsJIdUrcudVGbk
	MZdG1TXP+TkCyNWzt8v+LUu4dYLqcKLATTx9N67nJ3CxvtJThIfzWnJ2pfm+c6UoulN34c
	hUlcuL7e1vLszt7vZT6pZbSm7E3SK5Tcut8TlHYhQWr+HQipkt09Kpz0ZoTunWePmTDDoi
	p+w3ol21jJ9S/P8PCAaYBEjwzUGnzapqC5JfXicHR9rIC5IPoqmt7tr9h3m9KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762076;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=llz7K94dS3cGYDilT2glsW+XVI1kS4dJ2dvNr6wWltY=;
	b=ALbNYwGRlbIu4eh+Y5XjcPV+k0MOv6VDF8aefUFHCE5qvTC2m3uZZIaSQ2LXs1Z6HS7Pso
	S2evH+LxO/iLS4poNGXYS7KG9PqXq0ue1d1E26sVXtWLNs8kTLaXwBU4XafevbtKdqJM54
	2JCfZHgEvfV2t4pzR6jIknBP594OsIEZJP+b8DErE/ToaVLNGm9Y31ec3SEjztfTLArEOi
	4hMqVnWVdu10suTZaXw6GWOqdMi9Pxn9aGommxYLgCIGoJUOGZKu7SySU/g20bGu/Fn3op
	6UmYF0YdH8/IuUUs/GxLE/MreTSrHvEot4+ndmPyKR8f9TgTQXWJTz+xKnGd9Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762076; a=rsa-sha256;
	cv=none;
	b=AT04LhnrrMCWRixqVksvNY8B5im9fehOnHwAsF/X5MliO0PsSZv0d13wyckXT5kDMPvRZH
	OqSibuFYvkfbp9MFkRo5BFWa8fTRwukFKRo4DTFbNZSgzfPdKKsMGEPOHWCFQ2Ec1LF1or
	z3uwyPGSdSlxYWutO8Qew7YaLDyl38XPhIYsR4S1ZUmGfrDbjXQPHJyLCi+rZruGQ+j1TT
	UmrRrYCare6mvBLpjSGbtFAXM5swGLRLFxWfKzImRT8S/LL7Gy5R0IVwXfaVAJ4B1t3f7p
	tAZu8ZvBhPoOfJMf+uHDIOl57Bvapr1fdYmTWAba05s1scxSXS/6/+s1ucyzcQ==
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
Date: Tue,  8 Dec 2026 21:30:28 +0100
Message-ID: <20261208203310.3507667-22-mkl@pengutronix.de>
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
Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")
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

