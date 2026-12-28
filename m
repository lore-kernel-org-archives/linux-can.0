Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456697;
	b=xA+MFfUAccJrhxrL9YUphGOfUhIGpSYMGN4K5y6Vkk3BzW0gk1YSMPv34AlC/8FC/V/F
	 iHGBz2LTuwO048s6UcbtpRSY28T1H0K8vDv7WFpU0rDNa0OQ8i7cnuAHPZXQf4rIP8KvP
	 Cc/3kJKhxXrteuu+vZ124JhHOOCL6e6PjnNLGlE+T9Dt78AdvKMgNHW3GVCu9HdOPGMU8
	 4JASnjpnZ0kmsF/uO0xC0wfbsbx6h5NMGE2oeRfdzBpe9GHMy3TQ9kXEwN31UBnh/gGn9
	 wdTEGZCe4iPIJSL7pmTZPyL68rmMbXnj3vsObqFep5juZ6JqC6MwZuygGzmM7f4M4OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456697;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Anti-Virus-Server:
	 X-Virus-Status;
	bh=2wLm0rNqgeRa5vJCqgE5CIce5uuEL4JxA91Xuwc0c20=;
	b=eIf8/ob/jvZn6ru8qDYfdPjJHIZTz+oHBBOqCEtZvosW3pB4kq78BRrcDlsWvryCqPnn
	 hP7JBcNmY7p2QkIelEWaIYW7JcCW/4Y7WzvlrhwjnkcxCzi8ITzoV/+GsmHLMrycuuqpv
	 4rujV6le8nN2mk46RomHL842N7AfERS6fS+KZzRl2Y5TOV4Ix8oT9MW++KBfy5zX5KiAg
	 3dnF7tUauTLea178iXgEvDJyC8MNjN2KouK2cu0gL/4C24A6f9TTxuizIlKthPAz3/gGR
	 JI0U/5FHDKsQTu+8/rzv+SZrrE1KV1L0lDYUWKD4NR7Ny6UOay42eTZFLSHb13gI4Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05102606A31F
	for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 11:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05102606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BSBI1tP002851;
	Mon, 28 Dec 2026 20:18:01 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BSBI1fx002846
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Mon, 28 Dec 2026 20:18:01 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <15b6fa73-3762-4385-a8c8-981bce7b88b8@I-love.SAKURA.ne.jp>
Date: Mon, 28 Dec 2026 20:17:59 +0900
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
Subject: Re: [PATCH v3] can: j1939: fix possibility of UAF on module unload
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
To: linux-can@vger.kernel.org, Oleksij Rempel <o.rempel@pengutronix.de>
References: <b87eee7f-f257-4ea3-be25-417d46de7e6e@I-love.SAKURA.ne.jp>
Content-Language: en-US
In-Reply-To: <b87eee7f-f257-4ea3-be25-417d46de7e6e@I-love.SAKURA.ne.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav111.rs.sakura.ne.jp
X-Virus-Status: clean

On 2026/12/27 19:10, Tetsuo Handa wrote:
> Since module refcount is currently associated with lifecycle of j1939
> sockets, we need to make sure that all resources associated with socket
> ("struct j1939_priv", "struct j1939_ecu", "struct j1939_session") are
> synchronously destructed before socket is destructed. Otherwise,
> j1939_module_exit() can complete and memory for this module is unmapped
> and cause UAF.
> 
> Fix this problem by also associating module refcount with "struct
> j1939_priv" (which is held by "struct j1939_ecu" and "struct j1939_session"
> until their destruction completes). After this change, "rmmod can_j1939"
> immediately after the last socket is closed will be temporarily refused
> until outstanding timers and sessions drain. Also, after this change,
> a refcount leak in "struct j1939_*" (if any) will cause "rmmod can_j1939"
> to fail with EWOULDBLOCK.
> 
> Also, set .owner = THIS_MODULE in "struct proto_ops j1939_ops" in order to
> make sure that module_put() from __sock_release() can wait for completion
> of j1939_sk_release().
> 
> Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Both sashiko-bot@kernel.org and netdev-bot+sashiko@kernel.org are mostly pleased with this version.

  https://sashiko.dev/#/patchset/b87eee7f-f257-4ea3-be25-417d46de7e6e@I-love.SAKURA.ne.jp
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/b87eee7f-f257-4ea3-be25-417d46de7e6e@I-love.SAKURA.ne.jp

In addition to updating a comment line

-	/* The bound socket already holds a module reference through j1939_proto.owner. */
+	/* A J1939 socket already holds a module reference through j1939_ops.owner. */

, anything else to adjust?

If none, I'd like to proceed to "can: j1939: fix possibility of deadlock in j1939_tp_set_rxtimeout()".

