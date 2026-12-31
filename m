Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693024;
	b=eh0YiH4i2HmdseH6/vMCwP/hQgdssY09RfN2YxVHuqVF1Uc6EJU9qaELavfBgJJXMt2k
	 hXkKVMZMzPxi3UKhRQBhXF3zf9lQvFkZ2nVfCldRcayVPkhKhMiWzyRjOXGW2UScsDOYI
	 JagotqmBPIo2r9d1tVb68eqRH/uXkFFtNlYxTTlg8aD11SUhj0uPaVL1xHGvKO8xFh0D9
	 QktMA+hdsAPktMgnurQSVMSeQKMryYqys1in42MuNvtjbJloEJVEI0nFG48iQF7FkdgZ6
	 DgqXsBKXoBQkZOQcx7lWUNGoOOsehkpLDXdjyCsvUSLlljkc1vI0Q9kcR89IrTWSaVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w9dM/xPOzY3uGwpDDQ8+ChAhdHnmaAxYPz2MHz6YufY=;
	b=gb8NAkhhCZhTkRtaICgA7/a6CJAV7qzpZn8LkiUtk9xCbfILgp+0olLIHnha1kSUNBh6
	 C4ooPBF4fHTQQpmN3KCuCTl5AANwDJC2D1hgkdoxhSxZ6rcBUEYz8JiKz/j+gMZDx3Xwj
	 0hhqp90/gSbwS/OzktIsI0mtfosiOMstr6M7Mhzl4YVyIScAW9pzxtIhg9rq8OlVd3if+
	 s9F7Sa8OGqvDvlQqaT1EKT18zow82jwhWUIU/+0JfRLa6QMaOGzB54WQJpqU4PkCbgeOe
	 LTUpJZp0J37tbj4Q9/kM4G+dAtnwnuQczVEy4Wkrvwr7oYnNBMAkO6yE//LzSAqf5Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaFW099z;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26F4606A684
	for <linux-can@vger.kernel.org>; Thu, 31 Dec 2026 04:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D26F4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaFW099z
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso12099504c88.0
        for <linux-can@vger.kernel.org>; Wed, 30 Dec 2026 20:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693023; x=1799297823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w9dM/xPOzY3uGwpDDQ8+ChAhdHnmaAxYPz2MHz6YufY=;
        b=qaFW099z9iTaUynY1+wjSXYo9G3LMsQ2QE5OhpDw61gpvpsl6Osc4lX8BX08pG4rH7
         JcbIWClAYGUPAsTzuXgSZNZTekFTx97NiYq7Uq4Orth31ybzNw/tJ7Cy0ZAHkDgP08Q+
         HRItPdps3sKDy0x736hQnaIhRaMOiN7EBN6g9mH3MYze0EnC0UjlhMN+uLw1PczGa6zE
         CMM8St/1RosIffLn6eqTW/J7HmSH0BLPQ9mKVhZFMYT5L3mtp4CEcaIgmRSlFpDQgTHN
         ppXawUh6vCYvOsBfRrCc8FxUbQcKLwVTMnu6Gg71BgBezwkyQmMiu+UkAoJSjYPQRcVN
         uoFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693023; x=1799297823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9dM/xPOzY3uGwpDDQ8+ChAhdHnmaAxYPz2MHz6YufY=;
        b=HV3q9XpYTkxHSxyK82gPwdNrmbFwPL9EWI8w4xfXUL1Iu4xGimnh710VMtzcqEwHNe
         uekdrnSxCl/pxv1bWWAUnwfY2moGjBZSR3ZJRxURBcA4PouJcbNrUjk+Pm/3lJN3jhu+
         JYWijuKg7clRuojYqDN2ormEQ6cK3mfPzAj/Va/qlRmsDCcuVkxQbl1dvLgCjCx6q3GW
         olpmOc1XuTtHPW8VXWZ8h3F7wy+bQtEr7T/5dzzjzJuDZtXWsZv9sAzQGacTfvPXZzVB
         h/n83F/dzQ6IqAu/JgY4bJNIhPL4BZIIYC/UiOtQpZlJHV/lGpu02CVmVaRZQ48gp7Km
         Huhg==
X-Gm-Message-State: AB4q+uE9b3SLBR+kdKEJxwJbIQ7rhZmyBJ4d7zpvnjtQPbOhmCfjnFhS
	w6+Mi/7P7ISeB2Kq0NSxma0AYoTA6newPwbpROE5Th72PylIC6NzxSmH
X-Gm-Gg: AZFdTZfgH4tJKezfCP//p0ydq6WiHKqZMEYVb8y8VMMUs4a5IJokbUXIhfgSc3FKT3/
	YCzZpPPtAwZh+vJ6NgR8Tnf1rehedrF7BUem0laTI50Z+hpDpwGAn3DuGjKz4QJkvJtXMuUmEHr
	9Kf1mdL0/6OncLwmJgk3J5mmYR0Rx0xZfS75nOSNDfZ2hZRmsi1QXeu1RQeh5F7cz9XFC8vqJvy
	0tQJPLthCkDyymxrSm2HAZ6FluexdneA3a8bIPVMmiCMGjQbs/+nLq9JjhYpj23AXutKD8KvTAG
	kS+GYqcZjfr83MeJPOhusCge8RWQqLz0DXyAqYzSiTC14FLw0GVY423S0X924GvFIUudxdAm4Bn
	JVSgu3jOJDGQ6uiB49LF+SjBB5eU4QDKdAWwLSMAXAQfIpCe4jD60st4KzG1dkI9fCPTG0EVLrH
	tQf7FELcRryGVfvoK1maLa0x7IjlSL4qO1uDXB0+jPs+cO38skcSxET9hiqTfEPM/vmvIs+uNBg
	1CxBdLmxL1vsk3NeVPHfGcsWRIRR4BVSkTWbvHO1g1Qw9yRHkhclJxFH8Z/lnFaMPzQ1kAjNj89
	OeyoXfrr8RkfPlS5eMPEgOQMZPhpYUP9s/eMjngkGgvhmg==
X-Received: by 2002:a05:7300:d505:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38b279671a5mr39309409eec.19.1798693022804;
        Wed, 30 Dec 2026 20:57:02 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm59452823eec.26.2026.12.30.20.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:57:02 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] can: slcan: handle negative return from tty->ops->write()
Date: Thu, 31 Dec 2026 11:56:57 +0700
Message-Id: <20261231045657.534878-1-congnt264@gmail.com>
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

slcan_encaps(), slcan_transmit(), and slcan_transmit_cmd() use the
return value of sl->tty->ops->write() directly in arithmetic on
sl->xleft and sl->xhead without checking for negative error codes.

If the underlying TTY driver returns a negative errno, sl->xleft grows
beyond the buffer length and sl->xhead moves before sl->xbuff, causing
out-of-bounds reads on subsequent transmit attempts.

Check for actual < 0 in all three sites:
- In slcan_encaps() and slcan_transmit(), clear TTY_DO_WRITE_WAKEUP and
  reset sl->xleft to 0; for normal CAN frames also increment tx_errors
  and wake the netdev TX queue (for SLF_XCMD in slcan_transmit(), leave
  SLF_XCMD set so slcan_transmit_cmd() times out instead of returning 0).
- In slcan_transmit_cmd(), clear TTY_DO_WRITE_WAKEUP, reset sl->xleft to
  0, release sl->lock, and return the error code.

Found by code inspection; compile-tested with W=1
(not triggered at runtime).

Fixes: a1044e36e457 ("can: add slcan driver for serial/USB-serial CAN adapters")
Fixes: 52f9ac85b876 ("can: slcan: allow to send commands to the adapter")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/net/can/slcan/slcan-core.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/net/can/slcan/slcan-core.c b/drivers/net/can/slcan/slcan-core.c
index c9414faafe66..a0bbb7203886 100644
--- a/drivers/net/can/slcan/slcan-core.c
+++ b/drivers/net/can/slcan/slcan-core.c
@@ -547,6 +547,13 @@ static void slcan_encaps(struct slcan *sl, struct can_frame *cf)
 	 */
 	set_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
 	actual = sl->tty->ops->write(sl->tty, sl->xbuff, pos - sl->xbuff);
+	if (actual < 0) {
+		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
+		sl->xleft = 0;
+		sl->dev->stats.tx_errors++;
+		netif_wake_queue(sl->dev);
+		return;
+	}
 	sl->xleft = (pos - sl->xbuff) - actual;
 	sl->xhead = sl->xbuff + actual;
 }
@@ -585,6 +592,18 @@ static void slcan_transmit(struct work_struct *work)
 	}
 
 	actual = sl->tty->ops->write(sl->tty, sl->xhead, sl->xleft);
+	if (actual < 0) {
+		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
+		sl->xleft = 0;
+		if (unlikely(test_bit(SLF_XCMD, &sl->flags))) {
+			spin_unlock_bh(&sl->lock);
+			return;
+		}
+		sl->dev->stats.tx_errors++;
+		spin_unlock_bh(&sl->lock);
+		netif_wake_queue(sl->dev);
+		return;
+	}
 	sl->xleft -= actual;
 	sl->xhead += actual;
 	spin_unlock_bh(&sl->lock);
@@ -648,6 +667,12 @@ static int slcan_transmit_cmd(struct slcan *sl, const unsigned char *cmd)
 	n = scnprintf(sl->xbuff, sizeof(sl->xbuff), "%s", cmd);
 	set_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
 	actual = sl->tty->ops->write(sl->tty, sl->xbuff, n);
+	if (actual < 0) {
+		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
+		sl->xleft = 0;
+		spin_unlock(&sl->lock);
+		return actual;
+	}
 	sl->xleft = n - actual;
 	sl->xhead = sl->xbuff + actual;
 	set_bit(SLF_XCMD, &sl->flags);
-- 
2.25.1

