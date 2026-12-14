Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288534;
	b=R//ZbSFOhhIDjsUClSr91OHirwVkr2GkQBIBS+xAUPx4gIRCY6sp3Ze8kyWLHEbXyYzI
	 aiEdjWgw/LnUHcrDkmmmRVEuCpb3G/63vVN+vsZnhrLg14P+sz/V6vww8oYU1WtjcWJ0z
	 dYjis95HHPbdxqmXRnjio8H5wrqExUc9ijhUmnkHQfFaXquKNUMaGC91xlkCwQc6KAOTg
	 ZJmQeuuKk2g+7P5esQdLJwzdDO+/HFq2QOVioKvO7vgUlmkUKGiqElWGSt2+gW94G/1nc
	 DiWvRj+0awh/f3qnI7YWuaVc35yfS4riQlwOWcwz3+apyxvyBUPHGBETuMLATm8zo/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=twp+AGFOb6zCCDqcHj2xT4IbV28GBNc33PQlRo2JS3Q=;
	b=XskJJwMi6BF2DK+JWWlY7jDjYZZ5tw0fsjHuPHhCJe4i04AZWs6kvmFhzDlkSltwU+v6
	 aakofIvMK0sg3v5BmdHyOaGCB0ZsDmXTRndEriTSvxY23UbDVIRR+ajzxvNz3uoAG+MHB
	 od2lZfoe9mHp1tjIogui3bcJAUetZW0TgJTVmcOGVVsEbp3tGds3kc7p2ewxEWh8uxscU
	 c2jKqSdxZy6o8uP2ZgNEr+3pAF/zvVhJwqHGPiKdQ9rzy5KhSx7S3kd3dU+KakGDXII+7
	 YcTDMBH26josFm8Bi6xfCsj9oYU6/m0/JqfecCVUENLn+m03lNAFxpjhHGFHaWpYwQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BfBybQGM;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851A9606A321
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 22:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 851A9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BfBybQGM
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ea2c058e67so172784b6e.1
        for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 14:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288532; x=1797893332; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=twp+AGFOb6zCCDqcHj2xT4IbV28GBNc33PQlRo2JS3Q=;
        b=BfBybQGMk1O+tBcdRzcRcbhITNNdHCvTGTRQvJ+ZCHT4qjHw8otJqK4NnRZcHfW9Tb
         8epgPvywJFkPlHDnvURjvFBG4ePCyAOrG9x0GJxBy6SDerW10q9fslNRJk4vyiKCB5Fm
         Ad0u8KV3jr5SXLoXtT6ey3gHZV0+0NDI1W+XdnS2dGiRVivbXmiLq5scQm2KlFsDv8yY
         BHoTEVg3+9YjjW8SMbQAFY/w6IKZQZBUlCMU+mRhQE6QAo7nRbs5Lk3QYRew0Ts/W2++
         bYvFdT6g57bjwm0oZQGE5CkDizvIavnsQCbYkOnrNXANROuhXXQ8lQS1lPqP0fcUn0uM
         l3MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288532; x=1797893332;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=twp+AGFOb6zCCDqcHj2xT4IbV28GBNc33PQlRo2JS3Q=;
        b=EXmE21ZQ0Rfwsn0upi04ZaeEE6uMAc00d1lgNXplPSR69Pvyb4S+JAEI1yC771ajdg
         XuDYQk0eVB6DPNRfYIBfwTdgcUQVTk/RdZePMNePavM6+n8tUcjd80tJQ6HZ8xhgMcKW
         yMKq9S+O2pG+IQQmhDB2wvrwJ/Q1HNmPoC7CtULL4qMa3ydD+y+k3yQCkM/iTfqlpsIB
         WfG+4AjfxvqmxlW8jMByuDQLEkLmNj08StUKOyzIWU92tXPFQcnKKrHy1tHod6VIkzT0
         ktvNXZrE6ujaJMc60z/A7AL78mjyuD504APDfV0LBMmErgfMdpoKnPOOzikpjqt84Tqk
         Fsnw==
X-Forwarded-Encrypted: i=1; AL+hErEYnyRZqOkcTwGJ3eiJYZwJPQZc3qNexwRYHn5q1FBp9KhK9H54fOXDf1Yi/iQOEyqZ7M7J4qDm51Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2q0Cp6HFcOi/XCoebsXS0tFxtaEcx18G6CCl+02srh/QzzlSm
	QPX9L6T5lLGIzLGesueNtpWKdzR8ctHQs5Xz45DnobUVXpi9FKsVoUNOO2GitcQysuXFTRKY+55
	gkQ==
X-Received: from oihw11.prod.google.com ([2002:a05:6808:90b:b0:534:8e05:a76e])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:2227:b0:4e9:7d56:846f
 with SMTP id 5614622812f47-57fedd406f8mr9238584b6e.41.1797288532246; Mon, 14
 Dec 2026 14:48:52 -0800 (PST)
Date: Mon, 14 Dec 2026 22:48:01 +0000
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214224801.2508494-1-elkin@google.com>
Subject: [PATCH] can: virtio: clear vqs[] on error in virtio_can_find_vqs()
From: Elkin Cruz <elkin@google.com>
To: Harald Mommer <harald.mommer@oss.qualcomm.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Vincent Mailhol <mailhol@kernel.org>
Cc: virtualization@lists.linux.dev, linux-can@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, llvm@lists.linux.dev, irogers@google.com, 
	linux-kernel@vger.kernel.org, Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

virtio_find_vqs() makes no guarantees about the contents of the vqs[]
array when it fails: transports such as virtio_pci can leave an
ERR_PTR() or freed virtqueue pointer in priv->vqs[] on partial setup
failure.

If virtio_can_find_vqs() fails during virtio_can_restore(), the device
remains bound while priv->vqs[VIRTIO_CAN_QUEUE_TX] is non-NULL. A
subsequent virtio_can_remove() or virtio_can_freeze() calls
virtio_can_del_vq(), bypasses its `if (!vq)` guard, and passes the
ERR_PTR() or dangling virtqueue pointer to virtqueue_detach_unused_buf().

Clear priv->vqs[] when virtio_find_vqs() fails, matching the cleanup in
virtio_can_del_vq().

Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
Cc: stable@vger.kernel.org
Suggested-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/net/can/virtio_can.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
index f67d0bf09681..bcfa53ef0c02 100644
--- a/drivers/net/can/virtio_can.c
+++ b/drivers/net/can/virtio_can.c
@@ -778,10 +778,15 @@ static int virtio_can_find_vqs(struct virtio_can_priv *priv)
 		{ "can-rx", virtio_can_rx_intr },
 		{ "can-state-ctrl", virtio_can_control_intr },
 	};
+	int err;
 
 	/* Find the queues. */
-	return virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
-			       vqs_info, NULL);
+	err = virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
+			      vqs_info, NULL);
+	if (err)
+		memset(priv->vqs, 0, sizeof(priv->vqs));
+
+	return err;
 }
 
 /* Function must not be called before virtio_can_find_vqs() has been run */
-- 
2.56.1.987.g2ec0ab4260-goog

