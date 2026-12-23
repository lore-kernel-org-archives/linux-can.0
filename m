Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985586;
	b=hvCvNXDTqG3M5cYKAASg5i87q6qa9piFT9UYJzx6uCz73IZX/NVsTxzf4JvxONt7Tu9W
	 n3OTY4yNIVdWvCHekeLtvj7DpywnmdAe1sq3xnIX8Zg6RoCgUQMt0BqcW+DwKicLrmQfU
	 doScyKvJCkOKWXEt1WtwMdUYqf6rKaSSf+uRkAunkZRBUxFtrg9+Nz6wHBDeCbztY+rhL
	 1T7P0/tFYTaQoY8twg8A3oT5ua9k7p0jmk+HAq+ehpqsC2fNEbkAQ/EKXhc+nQKbTD95x
	 P+qsIpwHR/J919BkcF/QeoyHqdFpxZ6M8Tfs9ZG4pAUYIW0njVqo09FfssWZokfPDDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985586;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Anti-Virus-Server:
	 X-Virus-Status;
	bh=b2Ez73h48IUU4QyjpAFZlsSdCvewdUtt2vxDgDlFPVA=;
	b=LbQZKpzCg3zon+2O/C6ZMgOxpC/1amskQoCaRZPERfp9EPRpoVe4mRJOSzZGK//FYuMc
	 9Jj28smQDM++CtV7RQS+31NsUrhEdc+DLb09EKUKdpc7vtb6zxfh0nyPB7aF/LUu/JJ3d
	 Xw5wcin3uxRExCGK7EcgKYgJWd0MX/QygxzqxEFMGDL9bhOCITymzcwWCe+sFSRPWtdm0
	 nEguQW3fnWs4C62A3Bh/+Oa5fiWB9q4k5nHoINEzWMsb6NTu2G/2ikfEgfmbOKawXdS0d
	 ZS3tjmhgr5lhdESS14UJ6o44Vg/EimP8z50pVs2oT8Bxmp0Mzp4BiwaTabA+FSdybOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05535606A31A
	for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 00:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05535606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BN0QIDW039985;
	Wed, 23 Dec 2026 09:26:18 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BN0QHH1039982
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 09:26:17 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <7ff406b6-50b8-490c-89d5-d892ef2ad895@I-love.SAKURA.ne.jp>
Date: Wed, 23 Dec 2026 09:26:17 +0900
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
Subject: Re: [PATCH can-next v2 01/14] can: j1939: transport: serialize a
 session's state with a lock
To: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org,
        kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>,
        Oliver Hartkopp <socketcan@hartkopp.net>,
        Robin van der Gracht <robin@protonic.nl>,
        Shuah Khan <shuah@kernel.org>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
 <20261222-ore-j1939-rx-fixes-2026-12-13-v2-1-e3a5f622780f@pengutronix.de>
Content-Language: en-US
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-1-e3a5f622780f@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav213.rs.sakura.ne.jp
X-Virus-Status: clean

On 2026/12/23 5:54, Oleksij Rempel wrote:
> Add a spinlock to the session, and take it in the receive handlers,
> both timer callbacks and the socket paths.
> 
> These all change the state, packet counters, error and timers of a
> session. They run on different CPUs, and nothing serialized them. This
> led to a deadlock with the receive timer, a leaked session reference,
> data frames sent after socket close, and lost session results.
> 
> Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
> Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
> ---
> Changes in v2:
> - New in v2. Addresses the transmit timer report on v1 patch 2 (sashiko).
> ---
>  net/can/j1939/j1939-priv.h |  16 +--
>  net/can/j1939/socket.c     |   8 ++
>  net/can/j1939/transport.c  | 337 +++++++++++++++++++++++++++++++--------------
>  3 files changed, 252 insertions(+), 109 deletions(-)
I am making a patch to serialize txtimer/rxtimer refcount management, and it was
time to wait for your opinion.

  https://lkml.kernel.org/r/ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp

Both sashiko-bot@kernel.org and netdev-bot+sashiko@kernel.org suggested
removing a call to j1939_session_rxtimer_cancel() from j1939_tp_set_rxtimeout().

  https://sashiko.dev/#/patchset/ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp

Do you want to address all at once in "can: j1939: transport: serialize a session's state with a lock"?
Or, do you want to split into several patches?

