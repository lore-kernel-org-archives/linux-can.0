Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434307;
	b=j12VDGqlmk/k66Db2/fcUkbcPCTt8SOmkPbGZvpY/JCuscyEO6SNEkwzdhj3bQNETFO8
	 L6plstSf3jhA4GUSza24T6nIsBczIiBLCsnf/aHjAGy9nuJ3x0MiBwATEhYtVf7PhdFf9
	 GmqpGdpWPh6u5q49NFfRgUmW7k4CMChZ4o2vhRVJF26Xlvkwr7XlIIUyyAV5QyH9i1HZE
	 5EhHo+6MAEil/tzwozIJ0UtauafOrtcbOnYY82Lt4lBzNqNWCyYtEh4eUHwvWafEC/suF
	 sciDibFQ9gnaXEA7xLStbyNyMWGvsEj1l2sMTOOJhpv1+iQUEMfkIfUGKBmFVEym4TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dkgdHFOAxOTFe3sZiUgR54NoRVySdBAICCnNs8mpp6s=;
	b=IdHPCVZTiJYd84xaDjtLjRC+OdtyCQmH0PixRBGeXNDqMXZDL7YF4ng0LpFh+xq+svHK
	 AiMR+dK0/wJXAay3MxVdQt+hse7dLwBbyETfr/6NEn+PbM/Y/dhmU41V3uW/stHsApNdV
	 uDgSokA8Jq/Bp/l+8M0LU/aRcE+zXi88BssuIqgrW/ZmYb5BRhdDUvglVct8fbEkJdzvP
	 +Qzf2Ud/nbZx+j+OXyQisJPZ9jJqlGT5oOpxwzuX0d0z01kq7YKoRHS8bswkb1k+KqU4D
	 ZxUXeqQ8chjRuQ0+f/Y4h3ydHJjXvA6IvIFVz/LTmSfo0unbFXRQN4RxrrW6lLOcDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c+q9ux+Z;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA24606A31D
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 15:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c+q9ux+Z
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso1453706b3a.2
        for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 07:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434307; x=1798039107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dkgdHFOAxOTFe3sZiUgR54NoRVySdBAICCnNs8mpp6s=;
        b=c+q9ux+ZThZg5fhc1A8SlP+aYmNK1yUTVLYC6qzJE9v9YhCOC3aBhmAK63xtzaUr6O
         5SuCoLXyCkSJ/8MCJD+oPTydNvfHKF+7hH/6hziGitQoFeXf+2QBGf54YjTsgxETQg7k
         o1vkgxRfhPxQGnXPZWwy3EC02BYtp14tYrwbFtpFb4CI61AKgRWYlKELwsbEryho+FTx
         VnNWIsEqjoqgK84vIJ4jLbbKNArnB03/J/5maJGDeLnaEfzIENg677Tk1HNTJ1LeO5mK
         AsBEwPy5gQETYC8T6DUcUDoAbBokSr4N5dwaIaHmM34YEBaZny51/xSYMR8Mg0kndM+x
         qy5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434307; x=1798039107;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkgdHFOAxOTFe3sZiUgR54NoRVySdBAICCnNs8mpp6s=;
        b=Gn5k8Jjs+28JoNdQ1fHhvu2leT0hlvpurgI8dQvJ0il7yq8KoiIO7KesMK7DXvNATb
         ayxIzCQWpWib2Oiv0G3ykuqNKIzQnpwHt6ellkqHiyqdjoQEV8JZOCiy4KeRaCaPD5Nt
         FhPgjOgGmvJZ6Z/4g/fidmauAFjDqe0YFzRYkzl6kPVJjwnW3DnNMfK9h1h79wfvZWEt
         ISb6ydSQeMuLKH5QHB41SAd4H+2EKhelxJi5/LPfdsA5cNIF2BP4ROqy+iQPRDKwXZrX
         29jpRnF+v+qCzqV0tt2G/14xvyOXB6dpxfbV35eskQmdjQF0w+zkB+FTvz+b49ce8C+u
         ItUA==
X-Forwarded-Encrypted: i=1; AL+hErEKNfwKwRJVyJaY+GHdX7pCra4mSPMImolqvXd5vdBDg2NoafN6pXrNTjN6j8W6470FXCEBw+WS2qk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEffFSHAfYsbXN2IUEkmplqZYznIXv81L8feNsBTOJQSimgvGpX
	OxV78xGYhl6NvvTnT7P4Qrng9K1TxBXJjqshk9qLncgELU2RbbnBgeyv
X-Gm-Gg: AZFdTZe1yuzhXrYzO1Lth+TrUIv5HqrwLHm6klhVrfgIWMpFPnl0wzULtG0FJL508o1
	RYRGBEAp64IJtiiN1QyObUSlglbZS2KGbciAKKN3kAYW8j7zohGPSX28j2wUUi4H7eBQ5bmzivF
	P78tprDHqhu7RgTmnMhUrGcT/pi1xD7+2HgPu/rMW3UhfWev3C4NQpUA8JtD4k7+iTLbloaLYPO
	fEJS43fXXcpZtyfT6tX/oEXEpzL+2Tq3K39aC5st4SPWC2dpEmMf9Bus7W+dSp17xGXo9NSP8WH
	4ZElqyTMn4+TapXhh+xgsDWi+p4vuGhRw6t6e/Fn6MjVbyibnTKqNWAgkmktvFTH9SM0JRwUlcj
	wkNMolONpd37yLsPGurn60AZ/8fB8hcVXEK4wNZEduSzuVva94QJ0KeJHsABbCuQ7ROcQwI5Xtb
	Y53me5cjYnYwi9wHU2RqPooOImYUK7oasVyTvTBgIB7xjhGOPipVLciWkk2ok3FRdJPz0pQ9lFu
	mcn3iHT5WIx/7gPofrWLmtVp95pA/Wdv6iKSu0iAitW94MqgI1xZXKIz6n1EGKxG4eysIBVywUI
	Mw2j7cVaz/H+6HyosGpC07d6wmRxnwcOX9OXxchJ4mYHZ842y66gOwUo4REeRSU/Pusoh5BR9n7
	x93SDxeU8Fanh4+mC4mc7JTcjeg==
X-Received: by 2002:a17:90b:534f:b0:3b9:53f5:da24 with SMTP id 98e67ed59e1d1-3b953f5dea9mr1567904a91.45.1797434306536;
        Wed, 16 Dec 2026 07:18:26 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:26 -0800 (PST)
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
Subject: [RFC net 0/4] net: rtnetlink: Check request credentials in link operations
Date: Wed, 16 Dec 2026 23:18:12 +0800
Message-ID: <20261216151816.29692-1-samsun1006219@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Some link operations require a capability check in a namespace that
only the driver can identify. The driver has the device and attributes,
but it lacks the original netlink request needed to check the socket
opener's credentials as well as the sender's.

This RFC asks how best to pass the request to link callbacks. It is
based on net. Please hold off on applying it for now.

Patch 1 passes a borrowed const skb to ->changelink() and adds it to
struct rtnl_newlink_params. It makes no policy changes. Patch 2 uses
the request in the shared cross-netns checks. Patches 3 and 4 cover
IPvlan lower devices and MACvlan broadcast queue lengths respectively.
The RMNET bridge membership callbacks still have no request skb and
are outside this series.

Why pass the request down?

A blanket check in rtnl_changelink() using ->get_link_net() would
also cover operations that only affect the local device. For example,
MACsec distinguishes local changes from requests that reach the real
device, and MACvlan distinguishes shared port settings from local
attributes. Geneve and RMNET do not provide ->get_link_net() here.

Of the 23 distinct ->changelink() implementations on this base, 16
use the skb in this series. A second, optional callback would spare
seven implementations but leave two interfaces for the same operation.
A separate changelink parameter structure would allow future growth,
at the cost of converting the existing attribute arguments now.

I'd appreciate feedback on three points.

1. Is a direct skb argument preferable to a parameter structure like
   the one used for ->newlink()?

2. Patch 4 moves the queue length check out of ->validate(). For some
   malformed requests, this can change -EPERM to -EINVAL. Should we
   preserve the original error order?

3. Is the interface change suitable for net together with the fixes,
   or would you prefer a different split for net and net-next?

On net 4f5fcf28ef40, all 22 affected C files and wwan_core.o built
with Clang 18 and W=1, both after patch 1 and after the full series.
The two alternative interfaces were compile-tested only.

Runtime tests used a separate Linux 7.4-rc7 mainline build with this
series and other fixes applied. In QEMU the Geneve, IPvlan and MACvlan
cases rejected the previously accepted requests. Ordinary link
operations passed. The tests used implicit netlink destinations.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

AI tools assisted with the review, patches and commit messages.

Thanks,
Yue

Yue Sun (4):
  net: rtnetlink: Pass the request skb to rtnl_link_ops::changelink()
  net: rtnetlink: Check request credentials in cross-netns
    newlink/changelink
  net: ipvlan: Check netlink credentials for cross-netns lower devices
  net: macvlan: Check netlink credentials for bc_queue_len

 drivers/infiniband/ulp/ipoib/ipoib_netlink.c  |  5 ++-
 drivers/net/bonding/bond_netlink.c            |  5 ++-
 drivers/net/can/dev/netlink.c                 |  4 +-
 .../ethernet/qualcomm/rmnet/rmnet_config.c    |  9 ++--
 drivers/net/geneve.c                          |  5 ++-
 drivers/net/ipvlan/ipvlan_main.c              |  7 ++--
 drivers/net/macsec.c                          | 10 +++--
 drivers/net/macvlan.c                         | 41 +++++++++++++------
 drivers/net/netkit.c                          |  3 +-
 drivers/net/vxlan/vxlan_core.c                |  5 ++-
 include/net/rtnetlink.h                       |  8 +++-
 net/8021q/vlan_netlink.c                      |  6 +--
 net/bridge/br_netlink.c                       |  6 +--
 net/core/rtnetlink.c                          | 15 +++++--
 net/dsa/netlink.c                             |  4 +-
 net/ipv4/ip_gre.c                             | 11 ++---
 net/ipv4/ip_vti.c                             |  6 +--
 net/ipv4/ipip.c                               |  6 +--
 net/ipv6/ip6_gre.c                            | 10 +++--
 net/ipv6/ip6_tunnel.c                         |  5 ++-
 net/ipv6/ip6_vti.c                            |  6 +--
 net/ipv6/sit.c                                |  5 ++-
 net/xfrm/xfrm_interface_core.c                |  8 ++--
 23 files changed, 116 insertions(+), 74 deletions(-)


base-commit: 4f5fcf28ef40d1da0e6d7fd8334500a1d96b9165
