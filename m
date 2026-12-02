Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211532;
	b=2BrydKPCheSprMZiUorvbfw5IPJByWU8IqCr8Mgln+yuYo7oLLRvIPEbL7YReLnrT+g1
	 Qc7CSItIC0tCkk0+qbjCUkhb7fzQR0eQ51+tSggZnBMetu2krVBMrUCpaacHK9U/W8mN2
	 YWvCQ76/iIWmXY40uh1yG4uCISWUz4qR8I2yAUa+gftKgeDYuKP0irP/zBRek0SUp9MDh
	 W8u8Lla2O4BAC92TQVi40tLMTrkBef9USbJ6QwjvAH9OPG1D3joSfx0/xhLVoGmfuIlqc
	 N0Yl/h3ld13btgakiGcMgd7EWfkWtsHS+YhM0dK65gwiOj10zjuRrZJxL1P6dMszAGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211532;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Status:
	 X-Anti-Virus-Server;
	bh=OTjHJUPenFM1/vytHzpFqOgb4PnSQV76a42Kg/BN/yw=;
	b=RwcZjXUJrQGjNJxfZ4RMGnUSK6/wf1k+AU/NmOJKcrEOiC4pTvAGDxSt/b1zY+mL1SjK
	 /VlQKi6725GrfiIeKS8m4zGkZ8LSx/3FdPhD3ncSSjQxkG/eVJ2M+yMk+crNJIvCJaahU
	 GonV9q6LipiI9gIWOEKF5GR/8ZnYQboDA2FzNnH25kuuh7LtvFdMVN9/kXjGhriUnGOCQ
	 Du37Gc75uwY3yjIDCvsl7CXBuyLru+xPLHSTBOEApm/JXS0NgqwXo0KVpsMSncXLCBwhs
	 nAnaArvzcX4jKAW5hmUqBUL/B7HtiZlB4k1U9uTkcBcZnn8G8L91yCw4k1qTadehTdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9BD606A31A
	for <linux-can@vger.kernel.org>; Wed,  2 Dec 2026 11:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C9BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6B2BcLa3056692;
	Wed, 2 Dec 2026 20:38:21 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6B2BcLsU056689
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Wed, 2 Dec 2026 20:38:21 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <197fec2f-c962-4bae-80ad-04e7e7aa07e2@I-love.SAKURA.ne.jp>
Date: Wed, 2 Dec 2026 20:38:16 +0900
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v15 2/3] can: j1939: fix "struct j1939_ecu" refcount leak
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
To: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: linux-can@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>,
        Robin van der Gracht <robin@protonic.nl>, kernel@pengutronix.de,
        Oliver Hartkopp <socketcan@hartkopp.net>
References: <98c16a74-5ea7-476e-ab36-c98fb77b6be4@I-love.SAKURA.ne.jp>
 <f778db47-a217-448e-9dbd-f1860afab00b@I-love.SAKURA.ne.jp>
 <awv_tkJZbviq3RBT@pengutronix.de>
 <689ff061-6060-480f-b85e-1330e97c6aa2@I-love.SAKURA.ne.jp>
Content-Language: en-US
In-Reply-To: <689ff061-6060-480f-b85e-1330e97c6aa2@I-love.SAKURA.ne.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav414.rs.sakura.ne.jp

On 2026/11/30 0:28, Tetsuo Handa wrote:
> On 2026/11/29 19:34, Oleksij Rempel wrote:
>> I guess a small priv->stopping flag would fit better than the reg_state
>> and rx_kref checks. It can be set under priv->lock in
>> __j1939_rx_release() before the ECUs are unmapped, and checked where
>> the ECU gets mapped. Then this patch does not need the bool
>> j1939_ecu_get() from 1/3, and a similar flag may help in other places
>> later.
> 
> Yes, below diff can work for the j1939_ecu leak problem.
> 
> @@ -101,6 +103,7 @@ void j1939_ecu_unmap_all(struct j1939_priv *priv)
>  	int i;
>  
>  	write_lock_bh(&priv->lock);
> +	priv->stopping = true;
>  	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
>  		if (priv->ents[i].ecu)
>  			j1939_ecu_unmap_locked(priv->ents[i].ecu);

Well, this does not work, for j1939_ecu_unmap_all() is also called from
j1939_netdev_notify(NETDEV_DOWN) event.

Since j1939_netdev_stop() from j1939_sk_netdev_event_unregister() from
j1939_netdev_notify(NETDEV_UNREGISTER) event makes rx_kref == 0,
it seems that we don't need to check the reg_state. That is, below diff
will work for the j1939_ecu leak problem.

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index 5008d474bad0..d18cc98d41b8 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -65,6 +65,8 @@ static void j1939_ecu_map_locked(struct j1939_ecu *ecu)
 	struct j1939_addr_ent *ent;
 
 	lockdep_assert_held(&priv->lock);
+	if (!kref_read(&priv->rx_kref))
+		return;
 
 	if (!j1939_address_is_unicast(ecu->addr))
 		return;
@@ -122,6 +124,8 @@ void j1939_ecu_unmap_all(struct j1939_priv *priv)
 
 void j1939_ecu_timer_start(struct j1939_ecu *ecu)
 {
+	if (!kref_read(&ecu->priv->rx_kref))
+		return;
 	/* The ECU is held here and released in the
 	 * j1939_ecu_timer_handler() or j1939_ecu_timer_cancel().
 	 */
