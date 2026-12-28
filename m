Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459628;
	b=t5ZyW41EJtg4bEc4FkNM2/LAWvFp6AruRl9EOo+HaErc0IJYucxAwMZCoQ9hbKVAy3o2
	 4QMcQbbzdjzQrkAfTv2j7iryZkUZvw3lDywbOS6lSDK+/vbJAT685LCIyDwyO5hzA+1hK
	 0tHySTy+Ytvui3s2L8BCSl5BdcvPyQByCk7c1IBaTzb0MRSkEE1OXQhVUe7dItFl8iSIY
	 Opu37jU9eA6B8D3eMIoXMiTzS0z2UzA7ruJCKlBhTKDajulfBVUPtggKFl46NODUIKzEE
	 28Te8d26WXQmmrA1HkQJvRwMgS7Ldu8qze0Mc6yEE495+wO62EwVjxzsGhyB8bniidQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=HnzKss/2ruhppHC0o8I01BszemS/zbfsUUyHnb6eR0c=;
	b=iO2PZYDLo2PDbgjNn6IPbnT5ab/iRZ4AvEcxc/PVw+020zk2b3oVeWFV0P+qi3RDmxCk
	 krllxcdx4+a00leigxYMEsAjGBYqyfb8xYvAHYDlE8H5l6+Nwvm0cHxmCHQGS2thLYoAa
	 oS8gZSQKXQ7TIGBKIpLidclVSezNgcLyhWgqepQVZlNYWV8fbPoQaFrAGY1p4lGYdgS4X
	 yOtxJnSd0oxfFIPGf0nlXvovWckDVfAlbQANfuVnnNLPizpMLOSOic2qjaAyar5M9vnw9
	 eT4fKManTURM+xxKuPPjrDpabl/rpzDgcmc18vff1N+i7iuIW4Z6sBZO7U4TofvQaZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=rEwQmhBM;
	arc=none smtp.remote-ip=46.232.182.211
Received: from out2.tophost.ch (out2.tophost.ch [46.232.182.211])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97816606A683;
	Mon, 28 Dec 2026 12:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97816606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=rEwQmhBM
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter3.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xi9V5-005Vqc-5D; Mon, 28 Dec 2026 13:06:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=HnzKss/2ruhppHC0o8I01BszemS/zbfsUUyHnb6eR0c=; b=rEwQmhBMKg7X
	CPtRVoYG0K+wQvEUil3n677KEuPC/24nQYwqdle85p3C9dqeI+POvHHMQ2vXatpsTcEESCK2UDrI6
	ATlHqRTYHtbesqY2xdJP2vRzpNuYBQonIXuWX5KfhW/SP2bScfwlbEuFa349oo6Mbj0XUiLSUghMz
	Yw0Q2Vu0qALJ9YSONDbO4cFAsrhv/jbaYj6KPK5D9XEoDQE+BlU20Rj9CyQd862FXR73F9qxhkRxw
	RCd/nrfJcU9TtP49EeCoqhE7GuIecbLIT/VC1iNB8CiI7NqN/U1kShPJJItBMoecVFllnFErdR1mv
	VjnpiA2E7RpRJw7L9Y5ixw==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:50996 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xi9V2-000000045XQ-0uPX;
	Mon, 28 Dec 2026 13:06:47 +0100
From: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>
Cc: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Luca Niederhauser <luca.niederhauser@joluna.ch>,
	linux-kernel@vger.kernel.org,
	linux-can@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH can v5 3/3] can: gw: document CGW_FLAGS_CAN_IIF_TX_OK
Date: Mon, 28 Dec 2026 13:06:29 +0100
Message-ID: <20261228120629.2800847-4-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228120629.2800847-1-benjamin.aregger@kognetwork.ch>
References: <20261228120629.2800847-1-benjamin.aregger@kognetwork.ch>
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
X-Get-Message-Sender-Via: srv21.tophost.ch: authenticated_id: benjamin.aregger@kognetwork.ch
X-Authenticated-Sender: srv21.tophost.ch: benjamin.aregger@kognetwork.ch
X-Spampanel-Domain: smtpout.tophost.ch
X-Spampanel-Username: 193.33.128.221
Authentication-Results: tophost.ch; auth=pass smtp.auth=193.33.128.221@smtpout.tophost.ch
X-Spampanel-Outgoing-Class: ham
X-Spampanel-Outgoing-Evidence: Combined (0.02)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuXnav/+9NBWdUKja8sIqAlMPqbx8jbcDldE
 R4I5zXJx/Cu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMUGYHEzjXkHefGcKWXMyweABMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKC0dSPA
 WF5lX33NAMOfDhW5x+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/fSXnG9UVGwwG3TVan7mvtuGUA53b3S89drsuiZrSO2GbrPkqCZAQy+sLrCYCjZuMFJ3SLDwh
 GMtfqmIozIhF4Qo820ZADfGOOPKhfOJP25GWGobKlla3n8NQGL7KqURIbruKGTqhsPubELOW3uAz
 8WT7M/t9t1Ob+Z7hkUEDwVvJxwyeXTpoejTtH5XZVu8NR+1r0Up/PQPcAWKAToASOLduUp/BCmCB
 emviKMjlX3ueLPOCIGVxTAuFkr9kfDVFxFurgB7Qs5L0RCsEO4UsDk/e7o1xKv3QhTSG7cE8XAkN
 EKFvAA4fbQf4TuhNZGIc+nV8WKG3TLSJLJsdgthhLAQmEiSwEv1m0cEU91trVWht5CrWyVrUNf4g
 DCFv9kGDlKt7PyLxMfec55AjijXFdR2mlP2W9u+agdcanH6cUDPOoI2gBnWrp3GCyD+NjFSiO5jG
 BP+wEOrMwSAfHIYnNLcIFe8HISL+TZZcQC5HwuUQlNvvGN+yL7LVaSql91wqEyRmlew+agiQ7yCc
 /1lapJdF+Oitd7trPoY3F+biJe/DbbmiLkWYIL93yesWGiq88GK36GRfUKnNLDTiPGUkzv+nCpyC
 SdscG09FH1xvLyxbmaor2hsWrh+43zN5DYfnTztchDkALNhB8mgCnqFxXOXqUyEKIT7QEOHjMWNS
 euiY5GPk+Dazphj8R9OuQBHCMwtyaRk3TDByirKyqjjsLc4lvHA7r2uFEYdzUM3HsNAYcTLOB57Y
 9IpWy2yUu3DFeaqa+ReN9/ZTGSApuN4jJdEQJng8HXXBHqfw8sK/PIBz8iIfcFyE6qs4BAATsueY
 TsYd4JqK1bBzK6hSIlrIvGdG4bJRq4PtIvAI65fGmIG2R2NstTDsvJsT5r4FFJ2cTucpuh1P1JNF
 YbnxGDxIFraBad3cjQ/zjizgkUx08DI8CVsONrMJuGzuoGnKTKcyBiUjniXojEMh7L8KmEpAtGY7
 QSEVk0r9ATapt/dsQv1t9mgq/tSRpMD3OUs7/hbjSE0A3nsAb260+XThZt70AgTx5m0ZMm3zdxsf
 067Mym9KvvBgSB1W26m5nnQqmRMYjbZrVn+m2GvGbxYX4OftMvjoe+qPM6HFn83kG2hSnry2VdOb
 iSs/YA4g2iPoQ2Vt
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

can-gw does not route a CAN frame back to its incoming interface unless
the job has CGW_FLAGS_CAN_IIF_TX_OK. The flag is not documented, and the
incoming interface is only valid within one network namespace: a frame
that enters another namespace over a vxcan pair starts there with a new
incoming interface and hop counter, so routing loops across namespaces
are not detected.

Describe the flag in the uapi header.

Claude Code (Claude Fable 5.2 and Claude Opus 5.6) was used to write this
patch.

Signed-off-by: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>
---

Notes:
    v4 => v5, as Oliver asked:
     - The comment in vxcan_xmit() stays as it is, so the patch only touches
       gw.h.
     - "without counting them" is removed: the hop limit is checked first,
       so such a frame may be counted as deleted.
    
    v3 => v4, as Oliver asked:
     - Reduced to the flag and the comment in vxcan_xmit(): the sentence on
       CGW_LIM_HOPS and the change in include/net/can.h are dropped.
     - New subject, shorter description and AI note.
    
    New in v3.
    
    v4: https://lore.kernel.org/linux-can/20261226213526.238269-4-benjamin.aregger@kognetwork.ch/
    v3: https://lore.kernel.org/linux-can/20261225212533.1586186-4-benjamin.aregger@kognetwork.ch/

 include/uapi/linux/can/gw.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/uapi/linux/can/gw.h b/include/uapi/linux/can/gw.h
index e4f095755..56ce1b76a 100644
--- a/include/uapi/linux/can/gw.h
+++ b/include/uapi/linux/can/gw.h
@@ -177,6 +177,14 @@ enum {
  * load time of the can-gw module). This value is used to reduce the number of
  * possible hops for this gateway rule to a value smaller then max_hops.
  *
+ * CGW_FLAGS_CAN_IIF_TX_OK (flag of struct rtcanmsg):
+ * Allow sending a CAN frame back to its incoming interface, the first one
+ * it appeared on since it last entered this network namespace. Without this
+ * flag the rule skips such frames, and a rule with the same source and
+ * destination interface is rejected. A frame that enters another namespace
+ * via vxcan starts there with a new incoming interface and hop counter.
+ * Routing loops across namespaces are therefore not detected.
+ *
  * CGW_MOD_UID (length 4 bytes):
  * Optional non-zero user defined routing job identifier to alter existing
  * modification settings at runtime.
-- 
2.53.0

