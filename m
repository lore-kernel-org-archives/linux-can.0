Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132387;
	b=vq/rBTtXXdxS0jDEewBM1YyRiWUCO12on0vIMADWPXFtIX/HD4Cg6ufiEa5DaVKbZwQq
	 VTlYu+xfpBscHfL+VyOK3XgAr9w3kmv02pqMKH7ThKEqaVC+YT60f9/dL4UNGZEtoHvsU
	 8xO8NAElHfxZkxoKdANee2kHyFk29lQUH8r7KQJri2zzAm+4VJ/iUQCBSLqOWyYcpMZtq
	 9FtIyK+ma5dPM5LurgqGbLCKc6aIRHsJ7UQeBW2j5ZU8CjNsIsr00CpfltI5Q4viiQM/h
	 5odgANVo5VQcZ3FVM86U1yhPHwfnauCCX7geIyOaVKR4VYoMeaZCOJQ1dbqmTL/ri7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132387;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=bMDoEkilqjnusO3OmV6e56L7o0dcORW1YI2qsZOzG8A=;
	b=265TnkyjU3nZDRv6BXJ15w8S3F3izDGqeMgZ1YHtaPRTgNjzDCT4ES7SGkCDmbeTNnAd
	 fg9oBFqWoR6OmwAu6tH6r3Q1p8pP8hg6nU/pO4lo/IgH20lvGDm5rMrmx4lHkPPAeBpzR
	 jReXUJg8fUyaVfrYtQVqfqt57JHW7RAsckRzKXVf/YTzKyUkRFfoTRNqwoO1Vj6a6kl/V
	 WEHqL4hVCa1cLkE95cG4hUAwnDoWQY5cbVj64IOtjJi/WfdHskwKVvqoTJT/nH7dJL9DH
	 mNceUq2emkQeX4QS8qU4ms+kol99vTKu2f5/HrKz+sJ5Q7erEANY/BdJ0uR7wQadgDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cIcUJALH;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729E8606A31A
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 13:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cIcUJALH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=bM
	DoEkilqjnusO3OmV6e56L7o0dcORW1YI2qsZOzG8A=; b=cIcUJALHwAUMPDhb5C
	RQC1zMbGwmgCexwne3ac7coaLPAeZojShXPc5G9/eTx7f+JxyaU5qAD21L3xHxMl
	6B6n/6vcihEMT54PFF3PwzxDQhvHZo4fnRhtcm71cUxDbaQfJYCHOyFDdtLWTznZ
	kdRaZI+5cfpS4jor90HzkrVIk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3PzgEzg5r456JMQ--.35788S2;
	Tue, 01 Dec 2026 21:39:18 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: mailhol@kernel.org,
	mkl@pengutronix.de
Cc: linux-can@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH v2] can: etas_es58x: fix devlink leak on probe failure
Date: Tue,  1 Dec 2026 21:39:14 +0800
Message-Id: <20261201133915.3457834-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3PzgEzg5r456JMQ--.35788S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFyxZF13uw47Zw1fKw15Jwb_yoW5AF4Upa
	95Gay5JrWUJF1agF4qqrW7ZFyfXr48C345CFy7K34Sqw13Ary8KFy8ZrySyF40krWkA3WS
	v3yjk3y3CrW8Gr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRn2-nUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QYTgWsOzgZwYAAA3E

If es58x_init_netdev() fails, es58x_probe() frees the CAN network
devices but leaves the devlink instance registered and allocated.
Unregister the devlink instance before removing its ports, then free
it and clear the interface data before returning the probe error.

Considering the duplicate code in both probe failure path and
removal, introduce es58x_cleanup() to help unify the cleaup.

Fixes: 2c4a1efcf6ab ("can: etas_es58x: add devlink support")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
Changes in v2:
 - Introduce es58x_cleanup(). Thanks, Vincent!
 - Modify the commit message.
---
 drivers/net/can/usb/etas_es58x/es58x_core.c | 26 ++++++++++++---------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/net/can/usb/etas_es58x/es58x_core.c b/drivers/net/can/usb/etas_es58x/es58x_core.c
index e1724ae79c5a..4b2f40c9cc79 100644
--- a/drivers/net/can/usb/etas_es58x/es58x_core.c
+++ b/drivers/net/can/usb/etas_es58x/es58x_core.c
@@ -2128,13 +2128,17 @@ static int es58x_init_netdev(struct es58x_device *es58x_dev, int channel_idx)
 }
 
 /**
- * es58x_free_netdevs() - Release all network resources of the device.
- * @es58x_dev: ES58X device.
+ * es58x_cleanup() - Release device resources after devlink registration.
+ * @intf: USB interface.
  */
-static void es58x_free_netdevs(struct es58x_device *es58x_dev)
+static void es58x_cleanup(struct usb_interface *intf)
 {
+	struct es58x_device *es58x_dev = usb_get_intfdata(intf);
+	struct devlink *devlink = priv_to_devlink(es58x_dev);
 	int i;
 
+	devlink_unregister(devlink);
+
 	for (i = 0; i < es58x_dev->num_can_ch; i++) {
 		struct net_device *netdev = es58x_dev->netdev[i];
 
@@ -2145,6 +2149,10 @@ static void es58x_free_netdevs(struct es58x_device *es58x_dev)
 		es58x_dev->netdev[i] = NULL;
 		free_candev(netdev);
 	}
+
+	es58x_free_urbs(es58x_dev);
+	devlink_free(devlink);
+	usb_set_intfdata(intf, NULL);
 }
 
 /**
@@ -2238,7 +2246,7 @@ static int es58x_probe(struct usb_interface *intf,
 		int ret = es58x_init_netdev(es58x_dev, ch_idx);
 
 		if (ret) {
-			es58x_free_netdevs(es58x_dev);
+			es58x_cleanup(intf);
 			return ret;
 		}
 	}
@@ -2255,16 +2263,12 @@ static int es58x_probe(struct usb_interface *intf,
  */
 static void es58x_disconnect(struct usb_interface *intf)
 {
-	struct es58x_device *es58x_dev = usb_get_intfdata(intf);
+	struct usb_device *udev = interface_to_usbdev(intf);
 
 	dev_info(&intf->dev, "Disconnecting %s %s\n",
-		 es58x_dev->udev->manufacturer, es58x_dev->udev->product);
+		 udev->manufacturer, udev->product);
 
-	devlink_unregister(priv_to_devlink(es58x_dev));
-	es58x_free_netdevs(es58x_dev);
-	es58x_free_urbs(es58x_dev);
-	devlink_free(priv_to_devlink(es58x_dev));
-	usb_set_intfdata(intf, NULL);
+	es58x_cleanup(intf);
 }
 
 static struct usb_driver es58x_driver = {
-- 
2.25.1

