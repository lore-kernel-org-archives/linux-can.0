Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859112;
	b=AAdfGzdELEnFgfqGy7ZYnM+0VppfWXq+jkngZEqwHMz0zxpizZjKEYSzGBkI+BMktvlV
	 TSISyAerRukJkGJGDyZtS+Xk/dYOMBWDJGglTgdQN0tYBz0rE9oUdyWWLCEBenhdAn1p1
	 NipKmHcXMGIrnZtTU+6C5RFVyv1mmVaCJBR16fIEhqPcSV0W/78fV/JtHwo7P0JJZ37T1
	 yPc07s0tsfczMJoHc6f6b6XkUT2Bqmk1LJWxkAlBj5bBqMfinPqvbbi4Oz+5Y6m0UetEu
	 sNzjPKe+ID+5sxMLAuXbE20NS1xKHAWLlwg07qXPonNqwc8eNMw6ZBNNv3Oc7R4cgNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859112;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BdVJlkbf48zUEdz2gXVzYBUzk/kvSJF61ZEmPUGKcSo=;
	b=4Cx7VSSdNj9moknRtKB1zhU131C1XIwg4X4fY8AC32tW/OCgUaJ5fHk8riqcRIo+CbY7
	 PVP+LyXHJp7pz0x41pBa+0pzVJBOZSMo7v+nCgtx3AdBlsiLbr1IH9lyzX+eOG7EQxsIm
	 aCx/k/gGga0h74lbvALNEIS/XVo45VFEl9h4LnvHswiO/yUNsVk3yxIAGOHNjEB+F2pFi
	 tJioWCmf8qVXhIfsUbwWXEZfImJda73T1QDPfLw16vlg6RBDPlsfjOn9T2nfQrciU5fiK
	 kr5Z0e2+bREnCus9M3B3TLfvm0l0fzbgvYnVUXqC3OxJCThcT6QDjgBPrOVRzQgVyxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hsec3xwn;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4B10606A333;
	Mon, 21 Dec 2026 13:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B10606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hsec3xwn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=BdVJlkbf48zUEdz2gXVzYBUzk/kvSJF61ZEmPUGKcSo=;
	b=hsec3xwnV3tBnyYRuQXjrWbOGhLEHFDxyD5trI7x9CQKhY0kXHVKArsThOVBWx
	9+4xojo8i+WvWtNbBJzSYQWeDYfzs+xbQbkWVmatk4qH01602ZIBvAwPYZJLVFUS
	g0LLLjvNdcae7dvcyiF3yXvWQ2TyF/U+z4WIy9e5TmA7g=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgB3bRggJylrY0SLAA--.35012S2;
	Mon, 21 Dec 2026 21:18:24 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAX8rIcJylrbYgxAQ--.16877S2;
	Mon, 21 Dec 2026 21:18:22 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Robin van der Gracht <robin@protonic.nl>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Oliver Hartkopp <socketcan@hartkopp.net>,
 Marc Kleine-Budde <mkl@pengutronix.de>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [BUG] can: j1939: transport: deadlock calling hrtimer_cancel() under
 active_session_list_lock
Date: Mon, 21 Dec 2026 21:18:20 +0800
Message-ID: <179785910097.243262.2512479665176790359@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgB3bRggJylrY0SLAA--.35012S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxJw45Xr4xZFW5urykuw4fGrg_yoW7Jw1Upr
	Wagry7Gr15XF45Zrs7JayDWry09FnxWw4xXr13twn7Aa17CF43tF1DKr92gayDtrWUZ3y3
	u3W2qw1DWr4jkrDanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUB2b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUfGNtDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGsn9OU47QAAsM

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I found a
deadlock in the CAN J1939 transport layer when j1939_session_cancel()
calls hrtimer_cancel(&session->rxtimer) while holding
priv->active_session_list_lock.

I am sending this as a bug report rather than a patch because simply
dropping priv->active_session_list_lock around hrtimer_cancel() when
hrtimer_try_to_cancel() returns -1 races with j1939_tp_rxtimer() (or a
concurrent j1939_session_cancel()) re-arming the abort timer and can
leave the session stuck in J1939_SESSION_WAITING_ABORT without an
active timer.

1. Deadlock in j1939_session_cancel()
-------------------------------------
In net/can/j1939/transport.c:1161, j1939_session_cancel() acquires
priv->active_session_list_lock via j1939_session_list_lock() (line 1164)
and calls j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS)
at line 1168:

  Path A (session cancel holding active_session_list_lock):
    j1939_session_cancel()       (net/can/j1939/transport.c:1161)
      -> j1939_session_list_lock(session->priv) (transport.c:1164)
      -> j1939_tp_set_rxtimeout()               (transport.c:724, 1168)
        -> j1939_session_rxtimer_cancel()       (transport.c:310, 727)
          -> hrtimer_cancel(&session->rxtimer)  (transport.c:312)

  Path B (rxtimer hrtimer callback):
    j1939_tp_rxtimer()           (net/can/j1939/transport.c:1254)
      -> j1939_session_deactivate_activate_next() (transport.c:1265)
      or j1939_session_deactivate()               (transport.c:1275)
      or j1939_session_list_lock(session->priv)   (transport.c:1277)
         (all branches acquire priv->active_session_list_lock)

If j1939_tp_rxtimer() is running concurrently and waiting on
priv->active_session_list_lock while j1939_session_cancel() holds that
lock and enters hrtimer_cancel(&session->rxtimer), both contexts
deadlock.

2. Why a simple lock-drop retry loop is unsafe
----------------------------------------------
Using hrtimer_try_to_cancel(&session->rxtimer) under
priv->active_session_list_lock and dropping the lock to call
j1939_session_rxtimer_cancel(session) when it returns -1 introduces a
state/timer loss race:

1) j1939_session_cancel() observes ret == -1, drops
   active_session_list_lock, and calls hrtimer_cancel(&session->rxtimer)
   via j1939_session_rxtimer_cancel().
2) Meanwhile, the running j1939_tp_rxtimer() (or another CPU calling
   j1939_session_cancel()) acquires active_session_list_lock while
   session->state is still active, re-arms session->rxtimer for
   J1939_XTP_ABORT_TIMEOUT_MS (transport.c:1283), and transitions
   session->state to J1939_SESSION_WAITING_ABORT via
   __j1939_session_cancel() (transport.c:1286).
3) hrtimer_cancel() in step 1 waits for j1939_tp_rxtimer() to return and
   then cancels the newly armed J1939_XTP_ABORT_TIMEOUT_MS rxtimer.
4) When j1939_session_cancel() re-acquires active_session_list_lock, it
   sees session->state == J1939_SESSION_WAITING_ABORT and exits without
   restarting rxtimer, leaving the session stuck in
   J1939_SESSION_WAITING_ABORT with no timeout timer to deactivate it.

Additionally, j1939_tp_rxtimer() inspects session->state ==
J1939_SESSION_WAITING_ABORT outside active_session_list_lock at
net/can/j1939/transport.c:1261, so transitioning session->state under
active_session_list_lock without cancelling an already-started
j1939_tp_rxtimer() callback can cause j1939_tp_rxtimer() to
immediately deactivate the session instead of waiting for the abort
timeout.

Callers of j1939_session_cancel() include j1939_tp_txtimer()
(transport.c:1218, 1227), j1939_xtp_rx_cts_one() (transport.c:1500),
j1939_xtp_rx_rts_session_active() (transport.c:1721, 1731), and
j1939_xtp_rx_dat_one() (transport.c:1980).

3. Possible fix directions
--------------------------
1) Serialize session state transitions and rxtimer arming/cancellation
   so j1939_tp_rxtimer() reads session->state under
   active_session_list_lock and only uses hrtimer_start() /
   hrtimer_try_to_cancel() safely with respect to an in-flight callback
   (e.g., tracking a timer generation/epoch or deferring abort timer
   cleanup without calling blocking hrtimer_cancel() under
   active_session_list_lock).
2) Alternatively, cancel rxtimer outside active_session_list_lock before
   state transition while preventing concurrent re-arming (note
   j1939_tp_txtimer() at transport.c:1218, 1227 also calls
   j1939_session_cancel() from softirq hrtimer context).

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.  Maintainer guidance on the preferred synchronization
between j1939_session_cancel() and j1939_tp_rxtimer() would be
appreciated.

Thanks.

