Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265034;
	b=DkJoCwnv/PTDor7iTyRoQ4sw//TGltVX0FNTuf+XoWKxAbhg/qoVYyJwfzZtHqrpvbqN
	 cSEM9GeBwFhMUzoXGAJ5fTL3wYLoLxm6vjHJGi3zsjjLgl2RZ/H++jlKq98H84bdieqQD
	 wXZkWit5vkF4/I5gnC/PInQxViXncHMVPsNfqodpfaBjb5gj8heFW421aBVEpaR6O+Ogv
	 LjyzkcPGYBuxytbvU22GZ2OGo7IJkJLtIm3+MRwsg8ZckChZh6u0HrzKLF3FrRPZdZguz
	 eaQ1ErIWJwxKse0Fz/LlY96CnKUu8rkpSid8UaZ0bBwmpfDRLp6j9kVz5O8MfrHE1Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iLMmGjgJ4MiheTdShVOx2bOwieIlGi8y4ru/BtKfC7o=;
	b=g8mcclsGpIUZFcHAcCn9Oo3PUK/UH7K09WVCut07GMWSjiCGvjVh4OiRgkLo2nORC2TE
	 w+tnevaPvNMeQZO86Jor8oYm8p54ZU3GEJ+IffA1FsNK8+tRu3aZyaLH9nKOFl+7NpZBG
	 qdYx0HAIgzVTdewzRzztkpbwyodml9leQbX8bbkPr+DFCJcbAAdxJW6t/1YW20druVabt
	 lRfu+2Uff/hRCBfN7Ti3eoY4gPg2z9/f77kySE3oU2isVuUdiovn2yOEfbE36tUvJeXZM
	 3cX0xJm/Gp6+Av00A9RPZzcBSP+5j5JxikT25DJyaT7FyW1AZ+Q6ejxVcQUiF+auDdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1KQksTY;
	arc=none smtp.remote-ip=209.85.215.196
Received: from mail-pg1-f196.google.com (mail-pg1-f196.google.com [209.85.215.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478FD606A333
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 02:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 478FD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1KQksTY
Received: by mail-pg1-f196.google.com with SMTP id 41be03b00d2f7-cded3aee68bso240436a12.0
        for <linux-can@vger.kernel.org>; Wed, 02 Dec 2026 18:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265033; x=1796869833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iLMmGjgJ4MiheTdShVOx2bOwieIlGi8y4ru/BtKfC7o=;
        b=a1KQksTYBg7g8q/Fy2PAH5D+OvMSY7eq2i1NKXjs5umXnPmlNxc3iU8MJSjQl1S+lo
         PpvjtCpEZ5BLcVouYNdRtYy19rcOVSywM261T0BnIzVBo10HSZvlFlX1vJtK7aJ9kt8L
         cVerXxOBqzUJvD3YthB8XBnMmqH11clHkX7zlI7BR5OiM7oe/gh1hKL4wQG4RmFeO0N6
         Cd+haQaFIbPtKu/7sQFIS3dLiOZiE6nJ/eyaTo73FHWjXmYld+JkUXrLuWM3vHFWWiYM
         XQaHrg0HrH8DkQi5QLTo5uUJ0kk1C7kCjEhkzCRnFDh3yB4Hj2qrl1QqgTmd8DC6JsFG
         +wYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265033; x=1796869833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLMmGjgJ4MiheTdShVOx2bOwieIlGi8y4ru/BtKfC7o=;
        b=B0YuDjhwVniBXmAlLtAaG6Iks63HDvrZyy78FbsAk8G8ehLaZq7xYNh+ZvJ3G47KAk
         4q/+LDjNUAAOPP3BZ9K3S0bsSrDWLsZSwGEckxK6rlZMaVajgabxbppVJgUVi/6bCYO1
         Lqr71MtTe+wqCf7lzuH6HT2VkyxyfKGOqBQBYQHtGexVv9JIeTVLeS6MtUCVRej8PsNZ
         Rclnq+tuz4bqXuGYKosca3I2cj3hXo8dBMFJouMCZGnlilSADhH2uGFJxCoT1NalGitZ
         Oz6kBE3i2zD8FD1sNcSK29uufJ/pYvBw5EM7tVMQKRkf+8s+YV2arf7StQ1/YawuI3Tu
         QQSA==
X-Gm-Message-State: APuU4Z/VauWFDVmVRf88X9HHbOCMxpjLwGqlqtNNhVfVsPo1DTsoFSCN
	705TQwgA1agdYe4A/wOM/NXmhKDQJ7uByDYDZTlYxpfNQZzm/E8Z8WSU
X-Gm-Gg: AZFdTZcWj9JCUbDS2N4/Gl1+lZ+l9iLLIoDiNDAXaRALQ09oeJhS+UbCtZXPiCuEdRF
	3jT2f4YO3Pkz8eIfut1OEvNBi8gVujseeIccZj4TsMILTGPnqg80IZtDRcwHanIBK6T11sGqGOp
	QMRkNIGjzQFpgy7Wui6FHc+Poez8YcNCHIZJtcKl5Smz6mlU1ya+LxAZ7yCNKDNb31SdqJ6vGQP
	8tU0geT8LGU6+fiXAs+s3xlSSV/1oBHMXT24LjamW47wI8KVsCHQRUcPqyawp8dOdQ90JoZLSk8
	UbymQ1gvG1p0zeeW6h6eRDAQ7Yb7Atbwx55iiqUuv6jbyppafGesDxllarXDW5CyGX2kp9R5XLu
	U8mBrOkzgeebwzO9yvXi3wNAG0vhSPBZwFaTDu7iQdmLOLQQGQ+jTM8gwrg+rw0+ChT5NeMMzKg
	F/C6HdYONRHDVSLBxSu515Jy90jP/9xpGWXXOAdhNzl3cUBghm3YZ4arb5fbYC5GZUQglHI/qo8
	qR9e4uD1RTi+QWy/EmCk3DnRXGGuQqbSYLjtv+QbSacaidqEYMGCyAJaObT+R8mQRKZ1oZGoYmJ
	EDxEchmK20I7NJkReMgLwDftAOT6MVecJXTxwsp+RlIWRXiP/p2LYyaNGPG5Et8EJ6D7B7D/2pd
	My1bKQuID53l6UMM8RkenO/CWJS1js6jFuM58QZuliSi38b9Mfh3lRHsiY0x7to4=
X-Received: by 2002:a17:90a:ec90:b0:3b5:438e:68f4 with SMTP id 98e67ed59e1d1-3b5cbb99a53mr502679a91.26.1796265033177;
        Wed, 02 Dec 2026 18:30:33 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cded0e3cf3bsm11428953a12.7.2026.12.02.18.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:30:32 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: socketcan@hartkopp.net,
	mkl@pengutronix.de
Cc: linux-can@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next] can: gw: reject frame format changes in UID updates
Date: Thu,  3 Dec 2026 02:30:18 +0000
Message-ID: <20261203023019.109-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

An existing gateway job keeps its original flags when its modifications
are replaced by a UID update. cgw_parse_attr() selects modification
functions using the flags from the update request. Changing
CGW_FLAGS_CAN_FD therefore installs CAN FD data operations on a
Classical CAN job. A CAN FD data modification can then touch 64 data
bytes on a frame that only carries 8.

Reject UID updates that change the CAN FD frame-format flag while leaving
updates to the other flags as before.

Fixes: 456a8a646b25 ("can: gw: add support for CAN FD frames")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 net/can/gw.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/can/gw.c b/net/can/gw.c
index 8a5327d8a00e8..ff2542f388b66 100644
--- a/net/can/gw.c
+++ b/net/can/gw.c
@@ -1122,8 +1122,9 @@ static int cgw_create_job(struct sk_buff *skb,  struct nlmsghdr *nlh,
 			if (old_cf->uid != mod->uid)
 				continue;
 
-			/* interfaces & filters must be identical */
-			if (memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
+			/* interfaces, filters and frame format must be identical */
+			if (((gwj->flags ^ r->flags) & CGW_FLAGS_CAN_FD) ||
+			    memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
 				err = -EINVAL;
 				goto out_free_cf;
 			}
-- 
2.50.1 (Apple Git-155)

