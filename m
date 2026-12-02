Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219760;
	b=yz4/UY2Xgb+0W2pYY/bWqJGwBMgoSFty52mZmq8NtfQPAuX//gmkjr4k5y2eixKN0vr1
	 205fIWYUmQOHJTMiMR0Jv+ghysRTw2Gp5LP4KYHmJFAtJOWKLA1nfML/jFC1a7B7pST0n
	 aHsKQajaVh2Q4hi5MSXI/6EgJYLG+tZ/DSD96A4abYDLJI/446m4I+1ERk6o6tSgQj/9U
	 qpTYn4J1arcl9mG5T61zTkxGjqmnjjPbv5dkuMQlckU3rF7P096NGfjx0kp5qCXSyp33T
	 ynQgv/gA+HlKJLed/3u/pA+vTwFOEaxXFVn5QEH8SEKwebHKD2bvAa2XAHh72SL5N0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219760;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Status:
	 X-Anti-Virus-Server;
	bh=6UyPtrucq6/6OA0WjZuMnswlYPJDza153DRSi28WJEY=;
	b=X8PKfGvR4VSxR47+x8RGVJK9919GmuPw8i0OV39nHBZQyYdWaF0RtnDOitsJhOCZfVr1
	 NUjSKRAzOIXm/zpitk1sQ55/cNPF35RbrW1GawOhcGwl7dhdtdG1js4aB9QJLXqPE6oq9
	 0z6MI7kR5huMS6TbzeZ8Ly6AC5WDYP0OhTBNOqh4p6/Bqi3aIrzclQwrQpC9+MZTpNTne
	 bh7Ms+RPeFStf1iFw8gIg4NS40X3AP8PfT95srnrGKE+sFl9DlPfNtxxVFnt1L7K0JCvS
	 TiWnRHwCrpMT2hJHQ+wI8i5+VSXoYmQLw7JLC9K5TqWBmmDo1wZuLPRrAR60Qr2Rryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BAD606A31A
	for <linux-can@vger.kernel.org>; Wed,  2 Dec 2026 13:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6B2DtZIv092166;
	Wed, 2 Dec 2026 22:55:35 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6B2DtYop092162
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Wed, 2 Dec 2026 22:55:35 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <4345c2e0-b4c3-4a0d-a962-78bf43ce7eca@I-love.SAKURA.ne.jp>
Date: Wed, 2 Dec 2026 22:55:34 +0900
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
Subject: Re: [PATCH v15 3/3] can: j1939: fix possibility of
 hard-lockup/deadlock in j1939_ecu_timer_cancel()
To: Oleksij Rempel <o.rempel@pengutronix.de>,
        Marc Kleine-Budde <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, Robin van der Gracht <robin@protonic.nl>,
        kernel@pengutronix.de, Oliver Hartkopp <socketcan@hartkopp.net>
References: <98c16a74-5ea7-476e-ab36-c98fb77b6be4@I-love.SAKURA.ne.jp>
 <b0a388e4-6094-497b-9c5d-c633230a4f21@I-love.SAKURA.ne.jp>
 <awwMhaqnVBqQy39i@pengutronix.de>
Content-Language: en-US
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
In-Reply-To: <awwMhaqnVBqQy39i@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav311.rs.sakura.ne.jp

On 2026/11/29 20:29, Oleksij Rempel wrote:
> Hi Tetsuo,
> 
> On Wed, Nov 18, 2026 at 12:57:44AM +0900, Tetsuo Handa wrote:
>> Therefore, fix this problem by introducing ac_process_lock that works
>> as
>> an outer lock for temporarily dropping priv->lock in order to safely
>> call
>> hrtimer_cancel().
> 
> The approach looks right to me. Please send this patch with 2/3 as a
> new small series. With the changes below, I think it is ready.

It seems that Marc Kleine-Budde already applied the write_trylock() approach.
https://lkml.kernel.org/r/179621160553.1399824.8259351278712513267.git-patchwork-notify@kernel.org

> 
> Please say in the commit message why hrtimer_try_to_cancel() is not
> used here.
> 
> [...]
>> +     /* serializes j1939_ac_process() processing */
>> +     spinlock_t ac_process_lock;
> 
> Please say what the lock protects, not which function takes it.
> 
> Please place ac_process_lock after ents[], for example next to
> active_session_list_lock. Then the "above" comments in the struct stay
> correct, and the comment fix from your 20 Nov mail is not needed.
> 
> Please say in the commit message how the problem was found and how you
> tested the fix. maintainer-netdev.rst asks for this in every fix.
> 
> Regards,
> Oleksij

