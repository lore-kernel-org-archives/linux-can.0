Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374440;
	b=YueOnabutmpKUljPmWgnRIPLf5oug48BKYI552xwYl54ZWX2S9nMeB8oz+TPB0K9h1tn
	 c6ZSMBeJmlE33eC4CEv265lKA3vyt2/5d3XdMqtibEamn02I2Em8NIKSzSyoqDrO9wc7w
	 KdPUyuSSSv87ObrlqZt4HZ0UlZyolljvo6LO3viGBY8VKhyrgjd1uopTOTWx76a9FVnhI
	 nEBpr8oNRsTbrRIVk+Csmk7VASCcoPBSMn6MRLX2Zw5LxwkVn3R5A4b+sm+/C3ENqN0ge
	 FdoHOb5gI1pdNFXBa1qw1fBU6aaxs3DZA72U7+grXmGLWLPpbO1CiDOl5LPF4WBqLcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6XJGc7hzDWSKPbEyZlcWLwFA9aUAfbHnS2UHDbAAN/k=;
	b=lZPRmeG792khwCAOymIccECyE+/BsG0+WPv15PCNe5tdlyjRxaD9spr+1XeOddH6/PSV
	 oxejlvnzWTaicZ6VURcez8DNpqbdLgE5IRQ3EVzW+Fpk84qer7UZwHAG6C3IxnUa+LZmz
	 ZBMe40JLXUV5RN+39mO5zn6tYnEqL4/rJjcNqzLD+Gtm/tIWV4CoTiN0gftsQafy5yYP/
	 X6YPdKAvn4y5JlwIU2aiiaapdOCbwn369/S5tp6RnyTyvsuB6yMi2P9SUIq0bjzHoSErA
	 b+2zIdthP92ors9kxHHtnXK4n69dkdQShhnTIRa1r7fxH0btFIo05Sy5TTBgD55d5QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nhEuwi1Q;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C0E606A326
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 22:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C0E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nhEuwi1Q
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso1436234c88.1
        for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 14:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374439; x=1797979239; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6XJGc7hzDWSKPbEyZlcWLwFA9aUAfbHnS2UHDbAAN/k=;
        b=nhEuwi1QE99cDilDZ96T/c633Qas6XmyLsZkuc6a7StoVdQNGi1EzJ1ssWqrBLnhb7
         V4kZicBT2VbDyORs1K142/N5w/kIxIyl/rd6+L0cWi0yxP4NqYWyEgxGSpMq3mPo8IJM
         ekVp5kV9vKGy6/hY8htXUocJpi90HojXWrJgV4KebuCT01k/mo6U7ryoIt5t9QJhB6mW
         /zXGpltHnZ7YQwQicj/ZPTP9lr1wei8Tc6WX/I3CCa1nhWevF3AK7DAzry4aHsKEBFgp
         wJEjxhopVALcN8SSdUEM2wRVwKb4N5HkiLdunljCOsBzZLNtKLTiP1uvPIBTQNxC1Pc2
         yRkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374439; x=1797979239;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6XJGc7hzDWSKPbEyZlcWLwFA9aUAfbHnS2UHDbAAN/k=;
        b=bshck0siJMOroWyYQri2Y0htlon99003iPs/3ZljLmwep5BDQZgvgri2er0tSTgVML
         c8UFIe9gJhSvTiNk8BcnDQpfTq9xx0h8hmxBXdNZzhQj6ICoFWB2+0eGHFM4k5l4FPLk
         ZYUyu2dta1crFjgb5ZEbMFLpYY57byuddf05DgnNF2Ku9fp4tcD9ShJdFfCXN920Wg3c
         Xs5MTiTjjwxD5/CC65SENCYyfh/fScUsDUe4OOBbXedqiJniUkPhatdSsNN1pXxhYpqt
         DbDAkdPsmOyo/zNmbOxBbp2hZ3GA66HdD9MiFDyPkrkKlmkfvxF3NQjKnRIFr74CI1z/
         RFGw==
X-Forwarded-Encrypted: i=1; AL+hErE6ilUfr2XSg1ywXhYJ8/GmYzR/nihk9yI0iEEwDnZvkPl+tIaHmz/DLLfGhG+pnkJiayDCTfxbx6g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdYVoetXU6sUOkykvQaGAmQyjpLkKMzKbnZZ5DpUDkS6683gZs
	t5q7zm/5j3N1R1BI61RlTHCn1dh/cszoObe+S/IHpPd8ufMb8DdG+w36fKmWkBBCvvNqll78IlO
	oDPuLDIGiAQ==
X-Received: from dycoi10.prod.google.com ([2002:a05:7301:da8a:b0:386:ad03:ac2c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8b2b:b0:387:13e7:d0bf
 with SMTP id 5a478bee46e88-38a576588d4mr103059eec.12.1797374439065; Tue, 15
 Dec 2026 14:40:39 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:33 -0800
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224033.2178227-1-irogers@google.com>
Subject: [PATCH] can: peak_pcmcia: Set .owner = THIS_MODULE in pcan_driver
From: Ian Rogers <irogers@google.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	"=?UTF-8?q?St=C3=A9phane=20Grosjean?=" <s.grosjean@peak-system.fr>
Cc: PEAK-System Linux support <socketcan@peak-system.fr>, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Dominik Brodowski <linux@dominikbrodowski.net>, linux-can@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pcmcia_register_driver() copies driver->owner to driver->drv.owner, and
pcmcia_device_probe() calls try_module_get(p_drv->owner) to pin the
driver module while a PCMCIA card is bound. Because pcan_driver omits
.owner, try_module_get(NULL) succeeds without taking a module
reference, allowing peak_pcmcia to be unloaded while a card is bound
and omitting the driver's sysfs module symlink.

Set .owner = THIS_MODULE in pcan_driver to match other PCMCIA drivers.

Fixes: 2b61972b7421 ("can: sja1000: add support for PEAK-System PCMCIA card")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/net/can/sja1000/peak_pcmcia.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/sja1000/peak_pcmcia.c b/drivers/net/can/sja1000/peak_pcmcia.c
index c3c2aa21da47..a672efecc829 100644
--- a/drivers/net/can/sja1000/peak_pcmcia.c
+++ b/drivers/net/can/sja1000/peak_pcmcia.c
@@ -725,6 +725,7 @@ static void pcan_remove(struct pcmcia_device *pdev)
 }
 
 static struct pcmcia_driver pcan_driver = {
+	.owner = THIS_MODULE,
 	.name = PCC_NAME,
 	.probe = pcan_probe,
 	.remove = pcan_remove,

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

