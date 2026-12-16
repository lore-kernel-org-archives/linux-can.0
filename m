Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434332;
	b=vxTizop7ply6imCFl2CUJ7z0A6lzEtmt1nmERHOjMBOMLgyh6NDcaDJbkMsgG/4jUdXG
	 FfgUoA6s5LU3Qj5q1QpGJ1F1ImKxJvffoxs/GSolJtznAlBvtF8Ma6g5K9JtbQgd3iphR
	 dJry6IJfdzlCh9sEHdheEJObCQMjblYIpHLZupW3fos2jSLj+U55q3j/zI++umKexuBrf
	 q17VCMNXKZUbzN0wesyHBaNsCgIQF39obIaDihtYAGpdFU78NXUZFOLzByMdu15oxFDpK
	 KahCODM3oPzzD0x+Jc+lgxJuUhGrh1iWAYSmfHOOqtpGduJmJQxUYrVqmDRyzDsGwTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
	b=gXaTFSEwTdhZDvBku9Ctxnu3Y/xfW0y2meEkUGdUPV8B3YdyJMD0yto8+GRTHursyLtw
	 cvnwcDQ5WLO9WMZ0F1aL8CJISWO9+YaNeha5fE4JQxoOoVVStlGqEM/IV7woYbXWYZW6Z
	 VrBonigmmgLLA78fCZSvdoOji2761mud7VE4G/SJYQwpKwKE8/cUgZA7RMjMT2D133zDh
	 3WAQv3HSDf9I64IaBrQVIQ4i28iU5dWvCRTbcO6TT1/Y3Gu36SrqOOJaZOQdueQ/UP7jz
	 PdKbrkJR99El2sFenhnkc5g8x3eO19wTyea5AyP9uZaDCbxqXhgqRvO6Aww6EHO7Yhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ah9nnHFK;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FB3606A324
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 15:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FB3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ah9nnHFK
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so939299a12.0
        for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 07:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434331; x=1798039131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
        b=ah9nnHFKOgqJwkwyGHJv1i1v+R2IHhqoQu04xU24hS3tguBI7fF1178r6Hw8dI2+dv
         BQgfWJ8K6EAMp1dTA86JfywxR4MnAyC5HEzB6IR9L8LfWAUvlFLfXRQFTTOH0LuxnIzY
         RWsQl4J8ShgJyi+H+Yl9g5l74qW/Uo3QaIZom1ujWGcSf8NIQ/0MHDFK6jcxYO3B6L84
         voGmxcoQjNMDdDilOQr8/N/rgFLr6qaw0rDVaocOWZdsO8lIH+/2FAfFnXhwfLpgkK14
         5fjbsh+k9Ttxv+Aq7e1GfgnpniNEiy1EoT1txr7X2CUuWowesr+nVcQmpSnQHxNw63Hv
         ZO7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434331; x=1798039131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
        b=OnTOCGvkgHJKfTErfisY7L6ceWXM2J2t7NCPMXQQBfTOP147KRrbMZMLhom6s+XXBP
         7utn0LY7+z4RapC0TLc7OJUrEwnL1o+z/m+QP5hScAzYjw7+PVdkgBg/K1uaDP04UdZI
         gJbggdBX4XJZ492GADPYKeJ0gsH7xvFcQUpdu9kf+cgk1KXe1b6k7M369SfW+5fK9u9Z
         JCBJYreRld8CrzYQvRaewtPCflVRIasJErfF3tQdHi7GhLDMhPGbR1L5lwQ6BdchRaDG
         QmmQw+5AFihHQv2WbjaVQIqAYUJCWNZHivWOJc730iIbyOTMvemrY5fn+e09AkfbhWKw
         zigg==
X-Forwarded-Encrypted: i=1; AL+hErF50gWv40+lDtxq/utk9bxEoanBJhpQFfLm2Z4OcxlDlM2iEHCtICEqrMFMk79O8mfU9zODlFjIvPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqpHu9SFvV9Pm5LVdHES1C/6c3VSEhGKUBzdF3cp3gIEs0cIOt
	ILAq/l12rbiua3ZSevSW5B0xgLIefpPR7WkazXjhjWVnpLXnWyY5NaOm
X-Gm-Gg: AZFdTZeWmjqyazI/hBCred6H4yZ8y1FF+AyypXIqSg1Mkjjkq32NWDLV7aw05T1/P9G
	yz44ODp8YWZ7tS++3K3bS2lf1l+INI5CmZwT0gO1420sc3zyzcDD3LVQEFCJid3lUmiDchQdMsW
	ci4J3cJD20u9ecUskgVOo7uzEtKGN7idC0lBVVIfnMI51z8yCQdCKek9CrbA85WGMKfNLtTLLU4
	bkyd8eFr5fjYRuk3yexVhKK4Bedjj/Gu0YoWJSUhPYqmRWpfZ2kt8f1HehCJBVAryRNHJnJsZG1
	Zo6CUbCY1a8qDu9VCSgwNlhtjzA5HohWaeM0goEixDsvRcIVB93gb4v0Nr1bw4vvLtXbKMXj1vy
	hU1momd8PFN6RlcxtTfhOTAlnWDzlfVwuuVZpaoeroa7pMFLUa9b12wfMNXjsCoGJnv0FObhOxc
	c7IfP5+UpAJmI9Z8QI4sKe9puBYvYDA9uj9fzRO89UGD/o0elAW5FMpRNcAyn36GQZHJpn9H2sn
	hjm7bIi5Joxd6kYL/BbShtY66zraEblk3FxXo162dwGQjN3Z/dI5aiHh/oDy8VuS+/UxY/+otyN
	2Fp/+y/jbZj2xHoqePipmYwgsWUErIhiirU2X7AAopeImVT8eaygWCuHviLSjBxZdsp56DESukm
	IRPTS
X-Received: by 2002:a05:6a21:e101:b0:425:9228:aea0 with SMTP id adf61e73a8af0-4282fffedaamr2960239637.38.1797434330725;
        Wed, 16 Dec 2026 07:18:50 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:50 -0800 (PST)
From: Yue Sun <samsun1006219@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	andrew+netdev@lunn.ch
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-can@vger.kernel.org,
	bpf@vger.kernel.org,
	bridge@lists.linux.dev,
	ipsec@lists.linux.dev,
	jgg@ziepe.ca,
	leon@kernel.org,
	jv@jvosburgh.net,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	subash.a.kasiviswanathan@oss.qualcomm.com,
	sean.tranchetti@oss.qualcomm.com,
	sd@queasysnail.net,
	daniel@iogearbox.net,
	razor@blackwall.org,
	idosch@nvidia.com,
	olteanv@gmail.com,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	maoyixie.tju@gmail.com,
	xmei5@asu.edu
Subject: [RFC net 3/4] net: ipvlan: Check netlink credentials for cross-netns lower devices
Date: Wed, 16 Dec 2026 23:18:15 +0800
Message-ID: <20261216151816.29692-4-samsun1006219@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216151816.29692-1-samsun1006219@gmail.com>
References: <20261216151816.29692-1-samsun1006219@gmail.com>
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

ipvlan_nl_changelink() and ipvlan_link_new() check CAP_NET_ADMIN in the
lower device's netns with ns_capable(), which only tests the sender.  A
request sent on a socket opened by an unprivileged process in its own
user namespace can therefore change an ipvlan whose real lower device
lives in another netns.

Use rtnl_dev_link_net_capable() with the request skb so the socket
creator is checked as well for implicit-destination messages.

When the device and lower device are in the same netns, the helper
uses the existing upper rtnetlink authorization. This patch
depends on both preceding rtnetlink patches.

AI-assisted review identified the discrepancy. In QEMU, targeted
tests reproduced the issue on Linux 7.4-rc7 and confirmed rejection
with the series applied alongside other fixes. Ordinary link
operations passed. These were targeted tests on virtual devices.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

Fixes: 7cc9f7003a96 ("ipvlan: disallow userns cap_net_admin to change global mode/flags")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
 drivers/net/ipvlan/ipvlan_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ipvlan/ipvlan_main.c b/drivers/net/ipvlan/ipvlan_main.c
index 6197d431d71e..9691c5dae156 100644
--- a/drivers/net/ipvlan/ipvlan_main.c
+++ b/drivers/net/ipvlan/ipvlan_main.c
@@ -507,7 +507,7 @@ static int ipvlan_nl_changelink(const struct sk_buff *skb,
 
 	if (!data)
 		return 0;
-	if (!ns_capable(dev_net(ipvlan->phy_dev)->user_ns, CAP_NET_ADMIN))
+	if (!rtnl_dev_link_net_capable(skb, dev, dev_net(ipvlan->phy_dev)))
 		return -EPERM;
 
 	if (data[IFLA_IPVLAN_MODE]) {
@@ -613,7 +613,7 @@ int ipvlan_link_new(struct net_device *dev, struct rtnl_newlink_params *params,
 		struct ipvl_dev *tmp = netdev_priv(phy_dev);
 
 		phy_dev = tmp->phy_dev;
-		if (!ns_capable(dev_net(phy_dev)->user_ns, CAP_NET_ADMIN))
+		if (!rtnl_dev_link_net_capable(params->skb, dev, dev_net(phy_dev)))
 			return -EPERM;
 	} else if (!netif_is_ipvlan_port(phy_dev)) {
 		/* Exit early if the underlying link is invalid or busy */
