Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400227;
	b=deC4rm9f2kdfosBhd2E1ikh7qxRgmRuvUGsVngywIOUItbpAQRZvFvkgn33wYSqFyGrX
	 k937XT/ima2GcDlDUxAsU5+xLeFFD1HnHGWEW6r3g6WtiK7RrthnTEffEriCmSkZ04bLC
	 8PrSCXrNCC4/MA7A8g54y2qgEj7FDozH3JkRBTsbE1Ap73MFlbAMRDnV/EvDfCQq9v0Q1
	 2L5ww+F3MJOgCEcUuyVESlLHRl7h57hJxx8jn3XLXANQQa4GPzYRPw/nCTXzgepSwVW+D
	 aDDiB1r4gtGcbUqX6dqm1P439qMF9/FdyI6DIpbfik8fIJdfqLUvwcBDe36aQaawUig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400227;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Anti-Virus-Server:X-Virus-Status;
	bh=QY3j6Qh73g0rfYTuShdMvUK+70qx6bfMaQMBtGd4dko=;
	b=X2kboKvtrSjYBxgMIaTWPLlNlDH3E9Pd3wzR+BUlm81x+YJKIGvjw2xf+XXLnzp20TGP
	 res4+cZxTraszPPKuIcH8P2tIIGYN8gioG6MyeFfUwGM8Oz86+5mwDymG9Wkbu63MwrlQ
	 VMj1U8MeRtccUX1waApVbr5X+Epu5+VoDDJqQsjCpSCE1Ipd9CgJ+fsDszBoAAfY3YvFS
	 mRYinGe48trnmqt3pXoASw/WXvtH7VIm3gzfLOYMG51lc4kEI2Ev0JjhvZfMEGDfy/5mp
	 iFWDM063PABta4Baz45wLlO5EoDjGG3U+KXoDNCCf0pKETawf6nMQ1SWgwQDv+yf06A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2CF5606A322
	for <linux-can@vger.kernel.org>; Fri,  4 Dec 2026 16:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2CF5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6B4G3cdC010481
	for <linux-can@vger.kernel.org>; Sat, 5 Dec 2026 01:03:38 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6B4G3cwx010478
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO)
	for <linux-can@vger.kernel.org>; Sat, 5 Dec 2026 01:03:38 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <02d9f333-d774-4cec-9d12-cb181395fd8a@I-love.SAKURA.ne.jp>
Date: Sat, 5 Dec 2026 01:03:34 +0900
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
Content-Language: en-US
To: linux-can@vger.kernel.org
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Subject: [PATCH v16 0/5] can: j1939: make module more robust
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav113.rs.sakura.ne.jp
X-Virus-Status: clean

This series is intended to address the following problems.

# Problem 1

Since module refcount is currently associated with lifecycle of j1939
sockets, we need to make sure that all resources associated with socket
("struct j1939_priv", "struct j1939_ecu", "struct j1939_session") are
synchronously destructed before socket is destructed. Otherwise,
j1939_module_exit() can complete and memory for this module is unmapped
and cause UAF.

# Problem 2

This module takes a refcount upon arming a hrtimer and drops that refcount
when the hrtimer is fired or canceled, but nothing guarantees that the
callback is no longer running when the last refcount is dropped. We need
to make sure that hrtimer callbacks are no longer running before calling
kfree(). But we can't use hrtimer_cancel() from atomic context.

# Problem 3

Since

  j1939_ecu_get(ecu);
  priv->ents[ecu->addr] = ecu;

in j1939_ecu_map_locked() from j1939_ecu_timer_handler() can succeed
even after

  priv->ents[ecu->addr] = NULL;
  j1939_ecu_put(ecu);

in j1939_ecu_unmap_locked() from j1939_ecu_unmap_all() from
__j1939_rx_release() from j1939_netdev_stop() has completed.

# Problem 4

Since j1939_ac_recv() and j1939_ac_fixup() are calling j1939_ecu_put()
without priv->lock held for write, list corruption might happen if the
last user called j1939_ecu_put() without priv->lock held for write. But
requiring all j1939_ecu_put() callers to hold priv->lock for write might
be a difficult change.



[PATCH v16 1/5] can: j1939: fix possibility of UAF on j1939_priv upon module unload
[PATCH v16 2/5] can: j1939: fix possibility of UAF on j1939_session upon module unload
[PATCH v16 3/5] can: j1939: fix possibility of UAF on j1939_ecu upon module unload
[PATCH v16 4/5] can: j1939: fix "struct j1939_ecu" refcount leak
[PATCH v16 5/5] can: j1939: fix possibility of list corruption in __j1939_ecu_release()
---
Changes since v15:
- Break "can: j1939: fix possibility of UAF" into 4 smaller patches.
- Updated "can: j1939: fix possibility of UAF" to use plain counter instead of module ref.
- Updated "can: j1939: fix "struct j1939_ecu" refcount leak" not to depend on
  "can: j1939: fix possibility of list corruption in __j1939_ecu_release()".
- Dropped "can: j1939: fix possibility of hard-lockup/deadlock in j1939_ecu_timer_cancel()"
  because 32ef7b4de77b ("can: j1939: avoid address-claim timer deadlock") was accepted.

Changes since v14:
- Reorganized series, based on review comments by netdev-bot+sashiko in v14.
- Re-added "can: j1939: fix possibility of hard-lockup/deadlock in j1939_ecu_timer_cancel()"
  using a different approach.

Changes since v13:
- Dropped "can: j1939: fix possibility of hard-lockup/deadlock in j1939_ecu_timer_cancel()" for now.
  Although sashiko will mention that this problem is not addressed, this problem is too complicated
  to handle within this series.
- Added "can: j1939: defer j1939_session_destroy() to WQ context", per findings by sashiko in v13.

Changes since v12:
- Added a cover letter and split the series into 6 logical patches (1 patch per problem).
- Deferred __j1939_priv_release() to WQ context to simplify "struct j1939_ecu" refcount leak fix
- Fixed findings by sashiko in v12.

 net/can/j1939/bus.c        |   60 ++++++++++++++++++++++++++++++++++++++++++++----------------
 net/can/j1939/j1939-priv.h |    8 ++++++++
 net/can/j1939/main.c       |   53 ++++++++++++++++++++++++++++++++++++++++++++++-------
 net/can/j1939/transport.c  |   23 ++++++++++++++++++++---
 4 files changed, 118 insertions(+), 26 deletions(-)
