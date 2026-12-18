Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607718;
	b=vTM+dZ9Xv8N26625XHk+XGhuD9dPOyqFGOxS+74WuApYOGLPI0TqgXtcuHrzOSnEeLx/
	 7HcAlutUDPdUY0PBxfLUXuecsZbn0s5ruc1+UStSJ12DK5t7FJHmwz5syutpFG5Y/LB6M
	 cR07+GcGSK589sx0R778za8q3DkPstWn/vo7X9b9hk6fDDducFxMc3TWgRfXLzTn5k52M
	 JEbVG+1TDxlQZ/L02AHXrkPQTLzf/dJCbZ8OIRqQw9/Q8QIyOMT26EJnxDCfclMdhLKzV
	 ynf1jJytDuow17oUmYsf2YzWbYn8ASflqFu2Ll9lxlc+SWx4eoQ2/JLJHz3cQco/k2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
	b=Mr0A8ks7yligWPTYXPynikCOyG5Z6/aHhCT5M8mvE/knrLuYUUnjDqsbx97dlUT5kl0A
	 aCCtnIfvKoHb6FN+xdvDDapzxTT8LntTc6uCK/ik+ko+zYIuYkM9PO6+759GHhFSAIszU
	 ypNgsjXiA7pa9xdl6sHVN81BfRHrmFM3QQG4My4rCmSyWkNjMxiaZD/NN0Oo7Mefby9Wm
	 xNFdoPKKS8/iLoqzKbuRQ8de753wBpN+86GLxIxpi2UBQLSbpySIo4QKDX0RkpEVGL/F4
	 F2cj1+aa9SRdJAR2mYswqmUnSXWKmPSljjuPBAAvJWgoZCZn0WKzZ97NghJhmWfHRBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cer2G9Og;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE4A606A68A
	for <linux-can@vger.kernel.org>; Fri, 18 Dec 2026 15:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE4A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cer2G9Og
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-91c847584b8so7821026d6.0
        for <linux-can@vger.kernel.org>; Fri, 18 Dec 2026 07:28:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797607717; cv=none;
        d=google.com; s=arc-20260327;
        b=d/Z4cwjvXCRAd1Y0aRLqRO3qgoayLRKxXzGMqfkuBFS57HLpjf+uvJ1LCch0HlmLR+
         4nrV/4b1HQPWY1iNNFWvxPWDd0NPFAppH28/KnWQJGeyiWO9l1LOJzMoLTuejyfUldCr
         WS44CVyjYin9I81CkjQNu+zUDfWGQjMfsJd0hz87JYGtZl6fy9Sd8FbtRy007hg5l0na
         e+h54RHoDKGgPVLkUAznLnhzgdlQ7LqBveSrQkfQB+wdB4jXh4HlPEo70d0x0Sj0DnAh
         M2rUUZaJ3fsAB9oqdm5V5APjJt5BjAkRpOtGI0HVkMnSLC2lgHcjpSclRc2Oy8cTFx9O
         05HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        fh=/FwEW3mvN2GX65sWhLk8sTCxUmiSCgTFp8FMbD8iYLg=;
        b=BclsGizC+QwTMNoxvcd9smN56lJ/FHEY1bvopV/LPuObkH/ceOHJdFCIgs63AC9r6t
         OvxOy/2MBjigUigS1UbENyApWlZ9MC2aTYE3MVLS+F+DtUOmsulsqXUgcmDtnFtx5u3x
         IiDDSwyAZKAVFEF4cK16kg0dDOiltBh2FZ+rr/cNxWkB8kzjcUAebR/OeSjFYJLLlAgX
         NP/mOpMn3wNl2Ll7lObjNgzST30B2IfvHUvkWbJDEy2+tfKHFjbPd8xyQWW7sj3dLjtb
         l8GzbcIs/aYgxLj5PN5kmJzN+FlcoxadQf6LRSsV30FtSvA5aHXan+es4ZB0dsKx/hCq
         QhpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607717; x=1798212517; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        b=cer2G9OgJVQ6FN1RPZBDf7RFM+uWjhBzj07Wb+HyR3DYqImT+qm4hBgLTn9h2XnOeS
         ujsoySIoOMWGoG2gtN5xRKy6bmjalxSzeReUDcat3s6Cp2ucd94lqyILJsyW1POz2nTR
         6wLNKU338593Ycrj9X08ox7rWoW0SELiR+dZMdefv0uLsrrhBMp+DSGZzob5XOW1OO9q
         zl5ys71fQTbXWCgO5/Gw/WdK1V3Nb9bKatUHOGXNY00vf3dv7BQ7IJQMvKrdMgZ8JaYl
         t7iishn17sUTPX2n9QDN6UoXohLWOBaT8pFqehALO/CPdsAB+EN2gUU68pQ93h8Mzr4S
         JOaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607717; x=1798212517;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        b=YzjvaQsQh8yDMWVkbQoaoAomr9MXjVjUonGjp3AVbXYkHCQ9scOex0aOapi8okZ0R7
         +k2Mg0JtGDFyu/kj3idNX1asFhIlxtrxFvpOZYpThXjqrwKlGtxdhP0dNp8ZhzzBJyGX
         ohs2TNdVLGgSSJx/EgBF2HjNXyKlLy4o5BPUQfJzmSbIWFdkAA82xl9EaVO0vT2VM5Kv
         O/R2Ux3ToeEoGfGm0IRlVTrE4HO5w0baHCYG2dDff9y6prXsMrg/ujvT9kz2dU7FmVX6
         zjZ/keABWsjZ0E4rm0Xqmwa1oe7M2Nt9nBSKeEUwMWr7fFSc0I9XsBEu8dI5M2E4mvlL
         Us2Q==
X-Forwarded-Encrypted: i=1; AL+hErFdWyRFxM02EsMCo/aLffxvFsYxxpcKRnxiUwWt3EH48mnt1/26bbsRv+hj+73dI0P9REU4kLyO0AE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGklqdsf6tIv2PBmYOv5OjMz6Lb5SZJPJ9KWN4oP3XDzOWZ1Dt
	K5jd1TZ5fuevAgQx+ncs1JTmHrlS4LF3MDGCgykj8ffjOI4lHxzIaVE8zUbRSizhuPRAxwwDuup
	R9sFspGHAaMes1O/XtYjJbEZuaD7Oyfg=
X-Gm-Gg: AZFdTZc9MOT5v9QUYwUaxOTqtIPEwbHNuCdHY9ftKuYLcas0DbPYs/RNzJqR9KJoAEP
	g85RXuB9mqd8Las2BGyDvf09WAoXeH4I6BERfciLR26AMc5qWxwF+BIwIghD2u3pc2Y4ewz8YTw
	f4wu01r/bOI4NPunU6cTeM5HA6Rk5QU2uw1HshXoPw0XDXgGYkuhqr0I74lUDMwGzb2y50+o61I
	iMadnnaibOd2mYmKb7NFV5thY9CkKHEQPY9m7Vl0lhcXanihwoxJB6KzLm7bcWfOhidYtEN8CrG
	LIpQlmiBCxEbFgYgDZkrqdISd2VBM6EjhO+hmGISu1hJ8ThZ66iSYLfGuygZI6dKAoinBVrsFH3
	JRsoodgJeHJWIyam+RP4kCWlYLPl6YQhzqc9Ipc8EduoQAP1fhAC0tjKp1wI=
X-Received: by 2002:a05:6214:f64:b0:923:c1b3:f9bc with SMTP id
 6a1803df08f44-92469a0b0aemr4140706d6.19.1797607717072; Fri, 18 Dec 2026
 07:28:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:35 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:18 -0800
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 18 Dec 2026 07:28:02 -0800
In-Reply-To: <179756854528.3144.17912419392224309999@kernel.org>
References: <20261216151816.29692-3-samsun1006219@gmail.com> <179756854528.3144.17912419392224309999@kernel.org>
From: Yue Sun <samsun1006219@gmail.com>
Date: Fri, 18 Dec 2026 07:28:35 -0800
X-Gm-Features: Aa3M54q0D0IBacdCTCqoN03vF-KGh9zoBau-kVQwHEOq2Aj7dUjgkZQC1_OwJCw
Message-ID: <CAEkJfYNexwUD9ckjtSgas0yeqJOj64j3Yt6_0ptM2J=bSPnrrQ@mail.gmail.com>
Subject: Re: [RFC net 2/4] net: rtnetlink: Check request credentials in
 cross-netns newlink/changelink
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, linux-can@vger.kernel.org, 
	bpf@vger.kernel.org, bridge@lists.linux.dev, ipsec@lists.linux.dev, 
	jgg@ziepe.ca, leon@kernel.org, jv@jvosburgh.net, mkl@pengutronix.de, 
	mailhol@kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com, 
	sean.tranchetti@oss.qualcomm.com, sd@queasysnail.net, daniel@iogearbox.net, 
	razor@blackwall.org, idosch@nvidia.com, olteanv@gmail.com, dsahern@kernel.org, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	maoyixie.tju@gmail.com, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"

> Could the skb be passed through do_set_master() to the rmnet callbacks?

Passing the skb to do_set_master() alone wouldn't be enough. Neither
ndo_add_slave nor ndo_del_slave takes an skb.

> If not, could the commit message, and the new comment above
> rtnl_dev_link_net_capable(), describe these NULL callers as reachable from
> userspace rather than as in-kernel callers?

Yes. Userspace can reach the RMNET bridge callbacks via IFLA_MASTER.
A NULL skb only tells us that the callback lacks the request context.
I'll clarify this in the commit message and the helper comment.

This series leaves the existing RMNET bridge checks in place. The
tests described in the cover letter didn't exercise those callbacks.

I'd prefer to handle the slave callbacks in a separate follow-up to
keep this series focused on rtnl_link_ops. Would that split work for
the maintainers?

Thanks,
Yue

pw-bot: cr
