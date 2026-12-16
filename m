Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443715;
	b=w6MyVx0JEXX2ubA/7DUosZvhZHaVSwlFeV6NKHGSmWwiGwZmI3X1sLI4t+xgddTvGRn5
	 ursh1pnqGnS8c6g+TEQ2crtD3OkEp046wSCRELbkZlmSZuQ9IGO5TjS3dmpLv0ww4oZol
	 T4P+g2A5j9XKxUD28xdsQ1pgEnD3XwiimOPjuxfleBL9at9edv7Ew1BLtNlU3qSYbsGZq
	 AM2ktAsf/7Z9sfhDGz9NhnBEmKGZM5uSGmlUU3m5VvJi71A+IsCfGuanQsoh6UgEPfTWp
	 IJ1MnY3lnizOprR3/9JmvHA4AO6l1dks6yCR5CV8I4RUrCm7E029O7hj191bgeaxWzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wH4HxGo4yemG57rqDwEr2R4XkO50+PrKTh6xi0WcW4o=;
	b=f5E0I2UH1vcvW7yhgsE1/pi4vhYCN+F3KFz7FPtGBaWAZ+VEZK9MbgqVod2eKcmPzC5W
	 H86p6U9xJqiIJoDJx023ovXX1qIMkImna75LHiduxOs+oTAF/e3UAnF0b6VVoXO8zMbfn
	 5yWjPfUbPeU+ImmxLGkJki6eKyap6rh6NYVKG4ZqYYtljNE/z2qwrtDRHFOTlNHoo1M3r
	 GnRaXkkaFJgtQzlrEBgHTwpRP1CHKaEZB6mDz2j0BCLJp/n87PaSKG6YynvjnQmQ+5eSt
	 aiezlUWQ5vWr6n4Ah8MbMuO4YaGG0SCVHwATM4Jr8VJirs07OYM8m16oNhceGRI5yAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FEKbQaiT;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0C0606A322
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 17:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D0C0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FEKbQaiT
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so1433576a12.1
        for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 09:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443714; x=1798048514; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wH4HxGo4yemG57rqDwEr2R4XkO50+PrKTh6xi0WcW4o=;
        b=FEKbQaiTzdhp8JDN0CXg9nnnTIu/QGmdkUG2CjfxK7VZN53V7dWwVY5XH1cLfcEd66
         I3ZcIH03WMRFDBEYHnYyhh+rMDzlWl4geU+AW2yZf1avBcRsdpESEyertIIrQuWaZXLD
         14JZcV+kivZakgVmYt8YKxc7ZR9z2FbfpI+/u6+5KSOmFkDeFMn3Ucj6aYixszf5ZCNp
         LCzVwEjhiW6J3SIEQvFHEymxEWJu6KbAypuGfBuL+edjmx3LrXt4VHB7ceOPxlsLsEtV
         7xRutndFU2VTd3Abt3p0vZqhzSYRzN3c+rM757WkZZJOEn0uueZJquxrvSPVJCypQdpm
         9Abg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443714; x=1798048514;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wH4HxGo4yemG57rqDwEr2R4XkO50+PrKTh6xi0WcW4o=;
        b=fsraidM+Z6KYsWsbneG8cnipZT5K9WKhqBhaut9FlePEvVBQ2zimxH6mykuWPIGxlq
         4lIahEv1nFQvruG75Ju0dZODc7X7Eia9wgosk2/b9RePRG7rg26PI4B43z/xo3asYK+c
         wiFU9k45UX8CEUSwzV9Hc1kB/AEMHQ13fli/QuJ8c86dncGSA1Eg6QjwHis8UQ+f0Rql
         HFzMLHKiYUCkVhvdsDxWi2TibT8sAFup9TY1DgyXXZPC0Yg8BJpXZrpZWKDZgLQWORJw
         KqeC7ihqqTJR3OwkG1Urj3DKLd14kae/0zpzKLSkc3g8Q3LsptA2ft8UlgkTFgi7jdV2
         mp6g==
X-Forwarded-Encrypted: i=1; AL+hErG7H/vc1t43oRhIJ9qO8GPPMelTow3pnbdjmTxTeGI8KI3RdV5QKy6vDDhC5jBeWc4MCEOH58OiviI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnccCS+PgNsytjCQR3I8UXsD2kGpKjqyoWCki8N7dbe+tdkDlG
	bYW+4bmOG9joSl3OIg8RsX14QtAoBE9yKc0R//KXhjPxx1C8f4xBqpTP0+TT2VDbekD0elyyBi4
	FMA==
X-Received: from pgam10.prod.google.com ([2002:a05:6a02:2b4a:b0:cda:d173:c131])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:a46:b0:41d:a2ac:2773
 with SMTP id adf61e73a8af0-428310d4efdmr3596316637.66.1797443714412; Wed, 16
 Dec 2026 09:55:14 -0800 (PST)
Date: Wed, 16 Dec 2026 17:55:10 +0000
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216175511.99239-1-elkin@google.com>
Subject: [PATCH v2] can: virtio: clear vqs[] on error and reset device in del_vq()
From: Elkin Cruz <elkin@google.com>
To: Harald Mommer <harald.mommer@oss.qualcomm.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Vincent Mailhol <mailhol@kernel.org>
Cc: virtualization@lists.linux.dev, linux-can@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, llvm@lists.linux.dev, irogers@google.com, 
	linux-kernel@vger.kernel.org, kuba@kernel.org, Elkin Cruz <elkin@google.com>, 
	stable@vger.kernel.org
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
virtio_can_del_vq(). Also move virtio_reset_device(vdev) ahead of the
`if (!vq)` return in virtio_can_del_vq() so a subsequent unbind after
any failed restore (whether in virtio_can_find_vqs(), devm_krealloc(),
or virtio_can_open(), after virtio_device_restore_priv() sets
VIRTIO_CONFIG_S_FAILED) still resets the device before
virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)).

Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
Cc: stable@vger.kernel.org
Suggested-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Move virtio_reset_device(vdev) ahead of the `if (!vq)` check in
  virtio_can_del_vq() so unbinding after a failed restore (find_vqs,
  devm_krealloc, or virtio_can_open) resets the device before
  virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)),
  per netdev Sashiko+Claude review.
- Rebase onto next-20261215.

v1: https://lore.kernel.org/r/20261214224801.2508494-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/net/can/virtio_can.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
index f67d0bf09681..2326b9bf4813 100644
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
@@ -792,12 +797,12 @@ static void virtio_can_del_vq(struct virtio_device *vdev)
 	struct virtio_can_tx *can_tx_msg;
 	int q;
 
-	if (!vq)
-		return;
-
 	/* Reset the device */
 	virtio_reset_device(vdev);
 
+	if (!vq)
+		return;
+
 	/* From here we have dead silence from the device side so no locks
 	 * are needed to protect against device side events.
 	 */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

