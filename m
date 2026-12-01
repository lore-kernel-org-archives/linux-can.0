Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143893;
	b=SokN8z+8UDcQd/jatgoAQZ4iTNUHNX8TGcHJeu9Bo649NO00kDkBJcns0EIq2CI0qRzm
	 /cyiUw+8i5FajRSzTzVvAtjAXSmC6DStH0gTZSG3f0hdtNvsDebAkf8hRKsFQBuAdr+/I
	 oEiFZSqfrlxVenoss7/evKhFXKu36Wpi25ESC4Scc8sUrBfidX3XIp9VH3YmsNXDnyUDY
	 WLRcwmeli9iw7vcXzpo/uTdaJGXE6WqC4rHvr0WQfPR8rHAi2HjqO8eFueQ4ZMfQODXt6
	 Glw5ixHDZ4OZkZx/Dq7nnDVgSmMUR5p/WBquuWK7XF5CDof+irEIsWWbumvKf7At7+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143893;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UuhPY/+FnfCijANDQfq444Pi5v1TOdeWnJYs52NQH7A=;
	b=3Ln/Y1MMierzPdUByea26BO+wVZJdvtVe8wRnf7WmXs9UG9xFrLgHjlGt3zk9mVpY6KC
	 fEg3pyPslVLJss43j357TXR3PxCyPASgsgghnrAgWmu/YkTe+LQPjqi2iv/AuCzjor14l
	 CTu9vq8CWWi1TNiFnoqaFDkHp7rnIC1NzbMmTNqTTRzrEtkqjM3sCVZWRJBniuIJW+i19
	 i5+zoauJ3uSBAmzF1xydYmkOtAVf9WO4O3HWIX00IUhccQaQJGXzcEGr5kzKF3laFWrhY
	 1G0WZJJ3mJx1JDMB202en4picvce8pcF7UgVcKu+pt1if9ouJOdCFQdRuk8j246+Ugw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=jQAee84T;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=W9erqUWR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77050606A6A3
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77050606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=jQAee84T;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=W9erqUWR
ARC-Seal: i=1; a=rsa-sha256; t=1796143880; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=JgiTqhHPTaU4kkzoHb8xjjJMffMriZij8Xl0fO0+vgCiDbGXNSbQTOtNuFd5cZy3pS
    /S2VNLZOfjLUzqepiMCW8h2311wAESuhzYmNLbGlpDXXQhFENqQH+fGCuNgxX/plPc8B
    +24YeixNC45nnZWCANGIZ1rlyIughwQ/Gomg7DjUQZDZO1MDmElhUznR0l7ceke/rEok
    IWmecYCKP4dujtHdUTQRuWHs0nCUy6hPRet0uZvWoNjdLWgpKr+eSJ9Ji3jk0NGneXZK
    aGWHN2yTeaFXTvfjlzuC9HKS/TP37KBh+Bs5U4eojRdok4oaPr6/I2n8uXb06h0iTn1h
    3O0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143880;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=UuhPY/+FnfCijANDQfq444Pi5v1TOdeWnJYs52NQH7A=;
    b=VVBbwIKGB7FwpST3BefCTLFyyU/wkVJrZb/I9ZQHXxk4DsL1USLRfDWq9pQiM2eIby
    q31XLNoNt8+qFz98SlzdZmt+8sNEZVc1o1lY+bcpGzYS7lCGz3fkayUyPYcUFTPpSC/P
    xkCrdM3Mv76AtTDGu1Z5JqCrKqAlgQUtoxWl7/0CzISWExs35aJTMfmxE9uceRmKQWyR
    POXx1njyJxtAVugiQ/mrlVQ7hFfWj8cAXFdJstVNibYeyIaEyS9usshCoTg9yEEwqOxY
    XvDUbz3RbqFjdLYr1UETzov0sXzSjk8/iOVIIFVSPqww7XsYNU3RHb33NJ5F25BRb2zF
    GETw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143880;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=UuhPY/+FnfCijANDQfq444Pi5v1TOdeWnJYs52NQH7A=;
    b=jQAee84TK8gqDN32xaqL56FAaL7Yxb64UR6tJ7s8lBL88wgYo3KZjSvAVf7Hm2TArQ
    0EHSE1xG+XKEHV4Qih1ecP0SHX3QFqS3a9oxjWNFEr3w9RYTxfdQJJ4x2FLSdAWaozvt
    N1IWlswc/JRxesVkIpU5EmcKFB5hQg9bvgnEi6Z0z3YDXM2+D/zQ6DCTkytUqqh0sR65
    Rq3k+WRHUP+SBe2Fk0QcIJIJyR2QPbsk/QiLtILiRS35xiown8Mnj4WOjN6QYv4u6Cih
    BfmNEG9AlXMdwT8zcATleN6kzDPHBJuIzQjo7d9dvHtCCd+D9fitWJcrgjHPLwJL/nQO
    VoEA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143880;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=UuhPY/+FnfCijANDQfq444Pi5v1TOdeWnJYs52NQH7A=;
    b=W9erqUWRToCcpNZzKLA6MdJGMeyGSR8fT/932RfpirmuCYyhwD7GhdMoURPMJ8y5Mi
    dL2PLTvvGpIAdY17EiDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpKGh3
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:20 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:31 +0100
Subject: [PATCH can-next v4 22/23] can: isotp: rename pointer in
 isotp_rcv() prototype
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-22-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=932;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=t1rF0PfSsE6PeJqwae1k2RSJ94d3Mi54HzrruxjVqew=;
 b=YfBPFg2GNhdK6aYdUodt69fKwnsGDLo3RuOw6bElqvC4k1sEQHnlTSZ1bl95vt7WIc7lrrCCp
 htv9M1x1Ir0CbEuZGcXXpt/Z0lNOTAkZ0e3DBmbQ9Lx9PkzxsI7vUYX
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Preparation for CAN XL support where a 'data' pointer is commonly used.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 848767077c24..25f37bb3587b 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -754,13 +754,13 @@ static void isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 
 	/* we reached the specified blocksize so->rxfc.bs */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 }
 
-static void isotp_rcv(struct sk_buff *skb, void *data)
+static void isotp_rcv(struct sk_buff *skb, void *skdata)
 {
-	struct sock *sk = (struct sock *)data;
+	struct sock *sk = (struct sock *)skdata;
 	struct isotp_sock *so = isotp_sk(sk);
 	struct canfd_frame *cf;
 	int ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
 	u8 n_pci_type, sf_dl;
 

-- 
2.53.0

