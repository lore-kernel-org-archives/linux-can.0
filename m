Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055024;
	b=BXZj/Yj++jXb3cyH3Y+MJ71XSb1XRSuA5FzlQ7pUZ1VOHj24c3/QIZKnsJqvFKi3r6Me
	 mgQD6m33pI9KG7M7vsL9yfyyoFROp2XKB35Ph9t6NuDo7RSFkL1aem36MNU/z5jHEIqxd
	 fF2An5KX59wOkGOw+5eQMl3gthYqEUHoq2N04fpnYiL3kC/vKit36MbGQR7tAr5zy72n2
	 5+aw9sINqhj4bH96RybEsHihqPxg9XuAZ00+SPh5of/2qWSegUNl8NbJPzoLWh8qQYtvg
	 7+nxaLZRzomMyGUwSKQkMgZm63MwP/ZeamOmw+TVF95KJuvCOD2mMPBlzVEUAnwv+cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kqZq1YYwQkYC7dkan7WwaLswBP2yR0jOEAji1qKkZaY=;
	b=pjjVneeH9DjuTsAG3aQkZ/1BqmeN9l7bLKpTo/qzi5QckXUDZWCvyUlEdnD2w41SXKaD
	 txPS6n6JoxsYA7n2iyO1VHsV5snLNKUlnXeOgEoYxY6gOIj2SCO0OC4TTexxbzPQOBAqX
	 W8yWgrBhN7LTok+VPd2UuvjmWfDNebITQJDBBy7iUEPQLVW7DrIZhPK3IO0vU1nkZtknW
	 nrayf9i+vRDT9ahVb+DeWCxRERX2TNH/ks3vCEpnVEuK7MO/6T/0z2fm8Yf+xNN6Xqnak
	 wydm23ls/Ct/wE8GzUOcKsMdRUSnj4YZKZOpUbnA1GMF3oLVroSsLs3BDa9qP1DroMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCeHj5Bt;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309B1606A31F
	for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 19:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCeHj5Bt
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1663886f8f.0
        for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 11:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798055021; x=1798659821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqZq1YYwQkYC7dkan7WwaLswBP2yR0jOEAji1qKkZaY=;
        b=DCeHj5BtJ/OPr3zZfMSFhnjFl/W409BItv9F/TJWbYf+lvUGMolGU89dKlP2E+hd62
         HN6cq7h/J2LeLSZRAnFx/uiNLfA9ZjsE5Q1pqv6M+W+oMOEhOIaTga5SKWDl47PULX3F
         MYP1MrFTCems0Qp8+fNLt23GXCLA/qlvPrmMHup38skhDfhh++GyxfrB9UCs5XXWLOsp
         r5nYPdyL5pF+ZfwATMWt51wA980g+xR3HYRlI7DZbxgfVdb8MLq9eVw7y8UHPmSwxPXZ
         AHU+2ej1ZUTWKBjc87pOqNPyGiCZH3Xo2TC5oB7CYOlAArZcnpbVavlyiZs1f088BtiW
         bc2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798055021; x=1798659821;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqZq1YYwQkYC7dkan7WwaLswBP2yR0jOEAji1qKkZaY=;
        b=guhdTIZT8ROOkOxPI23Zgg/MqI2ZJTQ6vWlfe86etdnOZcXJxqugIF4ucx+Gy58edA
         9CHRwT0k+b3WDhtaJB79Eu6wJa9QwiaPZm1nGrh82l0rz4eMn4yW8/4QPsKI5E8IaHqu
         krnlKDqXM02F/YZBXiVGkV3HfeEC+tiQukYHXHHhJN9qA3FQMf5hJK/qeVYRKZacxMr/
         A2ZMG+bxA9up/apyBIgKVfv4aU7Fwo7aPFQty1RV4FX8+x7c3oW5GI9ffZtrCvvhqzg4
         /MiOxISG1F+UvqWnxZeTuYYIu6Gb+DZgfB+rC4NIzMgpYKe+IDfcIVkrBgDZ/8RIvetB
         Ej9g==
X-Forwarded-Encrypted: i=1; AL+hErGZrwGVM5LsnqAHJppWO0JYO13UEJRVLr8K4U+JxPYtJhoeUiNiu/xpGRGJDbpRz2Ig9ivcYM1Mg+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB8SWdXoR81+pY7fvJys7jabwRgBiUL0cKMfABqGxEMP4i45QV
	53nXCLbJee8LO/1NR3fHHf/bw1po9/t1nBJTKYX89mWwhpxTLTJPcD4=
X-Gm-Gg: AZFdTZf1N5EnxhxB+Mm/c1yfxBHnMpKuFlc/7uKvCAYgP00PIwhW+l9E4rv/bB99/dz
	Xlu3Ty6H1EiLrQB0OLSZunwQwEArl7PrH8BKcJ7cCAUQmJDDsR8njtFPEdmWpuY33CnO0T2ANFP
	dRk8jf5iKHqDYLGG3IbNLBqdklXEBwOlAyMNf30F0yLnTsYzHU/j3Ie9yGLYczwdH88xSWlxpDZ
	hkUpOPX34MZVM/LC1qnlcSTss7wcA8k3JP1UeZp1C0x7q86qoiNEPvpjdWlqwgtjuxj99HdJnqG
	XUxqX2lQuathaKmgRo61hjqeRWVbIUs91rb+sbkqioo3tJ1wx+GTkQvO8fEk3EmzrcuMfofZM3J
	vKDyKKFdMKHi13J704aGohBstTYfhPniFakq9EcDy6E76oToz7UPsmO3DEbaPLbTcacm4mrB9Qo
	xZQzDdrtlksKQGbEQ9pSkh+SR9wxtmg4eNhJtkbOjC69XJqq4b/NPfnsQHj64f/kVlFD+oxmsqv
	OpOmxFJtBcwngYuK4qQ1B44xg30FguCLj1JICAExwTSGk9xPO9IZa1RgX9ncEqV9nZiv08pdfVk
	qSPDI4PXcRAAVFXr6mC/QT6K0TS7vvXKMzksn/1W1L7edMX5LA==
X-Received: by 2002:a05:6000:454e:b0:4ef:f7c7:a408 with SMTP id ffacd0b85a97d-4f005f070edmr8199556f8f.11.1798055021337;
        Wed, 23 Dec 2026 11:43:41 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm33030781f8f.57.2026.12.23.11.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:43:40 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: robin@protonic.nl,
	o.rempel@pengutronix.de,
	socketcan@hartkopp.net,
	mkl@pengutronix.de
Cc: kernel@pengutronix.de,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Date: Wed, 23 Dec 2026 19:43:32 +0000
Message-ID: <20261223194332.3608401-1-tristan@talencesecurity.com>
X-Mailer: git-send-email 2.47.3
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

j1939_ecu_unmap_all() removes ECUs from the address table but does
not cancel their address claim timer. If the 250 ms timer fires after
unmapping, j1939_ecu_timer_handler() re-maps the ECU into priv->ents[],
creating a stale reference that keeps priv and ndev pinned.  Repeated
interface creation and removal leaks network namespaces.

Cancel each ECU timer before unmapping so the reference held by
j1939_ecu_timer_start() is released synchronously.

Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/can/j1939/bus.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index eb9a3fd847f42..e66f82997b376 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -110,9 +110,12 @@ void j1939_ecu_unmap_all(struct j1939_priv *priv)
 	int i;
 
 	write_lock_bh(&priv->lock);
-	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
-		if (priv->ents[i].ecu)
+	for (i = 0; i < ARRAY_SIZE(priv->ents); i++) {
+		if (priv->ents[i].ecu) {
+			j1939_ecu_timer_cancel(priv->ents[i].ecu);
 			j1939_ecu_unmap_locked(priv->ents[i].ecu);
+		}
+	}
 	write_unlock_bh(&priv->lock);
 }
 
-- 
2.47.3

