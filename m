Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102339;
	b=hrWfXyrqmG/np3PWQ3r64NEWRw1mlJNVT0hHa2dmOLdFCPNPDeCY0bH+x0koyWGCKofY
	 /43GTBnaAPJjnpiEUL5idhRN9AmJ/otDiVl0++cnCsaDLL51aIOPUKBhgdXFFkgurqUSC
	 b6NlQdcivuh6/qJDOJgIjxwJdf+iKrS1aVS6OYXCk2jbw2nhX4INWK31paW1Z2nmthRc4
	 wUnYBV4qMA0RnuU0q42GNtXUcJTe3Um6uy0nx4vqmHq+eMr0xJpvnLsqa6EIyeLjAVyHR
	 4GpB85PMirY5+XtZnQR1YYSP17T0UW8WxWwMhzgQz/r0bSrGbTpv9D/e8q1BCeJdQ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=lp6S7YdWJ7XWVOjAtatNtjLJkwoAIkOeZSrDC2l4hiY=;
	b=yhEizVbPdvZRcEF4BZzvycX7HPQegBcXReqVnfkUBnShFnJRIRpqkthlvYg85+KNw8OT
	 xjsOeJymUCQRKalkmM5UM+9s/wOoTQe3FAMKjGTDKPubtEKTwbm0vsC4I4vQNchGbGD3Y
	 eFLYAFmTuGNlIzULbsHhqliZq1sQoFgVfaf8NffBTGANnmnDrjWDgCVPPHow5TY9TiSal
	 f+LeSGMjnIe1sQ8EZcVfNhYCDofrt3ymbzjknT3pvZHK1RK9xxtWnRhy2jid1Q41vcWpE
	 VJokJF06PcnrPxAZz8uE2XOA+zU4ZixviRdijccT7/ExOeNG5tNtgS/TOtXLH20J0aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAFWGGWr;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9D7606A320
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 05:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F9D7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAFWGGWr
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491971ac844so9795186f8f.2
        for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 21:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102338; x=1796707138; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lp6S7YdWJ7XWVOjAtatNtjLJkwoAIkOeZSrDC2l4hiY=;
        b=bAFWGGWrq6wOxK9Jon2eKXANJDZukqEjrPI9L1rGRJzjxfkBPS2EqY1wALVG61tuGr
         /QuI1i6JPJIabswCc8D9WFi3pQaI5v+Kpxivr+gxEX5/iUDBcnwNMKLUBVpNQaynIatF
         X9cAV/fDwYFtd0FNwz5DsUicteVHaxwpVFRnwWRwziLjE21e+Lu3jd6fOEkrpE9XFKLv
         mS8w6mqhOX4f9YmqM/6cKStjNeZnxVD5kAWLdIux9PvIVfCpGgqWkcOMTA9ISmt9IVge
         YXBVQl6qUsZC5CvKij7CdEM8lY4tzNmKzZ0eY96/BV27reX5o0KFl0F4uLZldVZ6vL0v
         fWYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102338; x=1796707138;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lp6S7YdWJ7XWVOjAtatNtjLJkwoAIkOeZSrDC2l4hiY=;
        b=yaR/CjFgmKnF7mOzPn7F3A8HUX4xQ6oQFWbckm3EvkCmjv6Bt6lfRTEuTsBjcKjFIa
         u44PF76c6+a4oWxDgenGgb8fpMkPTtsuZxTDiFnyjVA/pI8OTxF9uQFxkh6Zn3QoOISA
         rYpSrQPLyvZ06twfNBWVgtm/PCwkStPKAL6aJK5Oya0jkKrfVqYbxPtcJ2lNV2TOGG5W
         9qesWb/GY7i5a4fBCHOGLZE7SJAoYm7mts4qDcRhnO+byZPEKbgr3dIfPDZWoXKTqoBR
         92JaIF3Yrkh4qXwaiGgWWlTWAYTH0oWaafggp6B0t2lpq9/f3n9rruCn9JJmjkvCod/1
         LeYA==
X-Forwarded-Encrypted: i=1; AL+hErEhtZMuRv2gYdrIBawpkxs9TUddCs69333hU2gJawKt4WhLxv7afWDW82PN6JkT3zCqpyrU+azNIKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yxMaAfhOhGI2JaPSRsnAf1joB/V1qqnp/5UMttM4UYykUxcnv
	2yRWEgofVGyfIb9huGA4PCkHc7KZ1Mhre7gl1G56G2WibD6AKmqgjuci
X-Gm-Gg: AZFdTZcwAritOjkCxGcSkIQWoIIL5G3KjccxXzITialniqnEN7SoCDhEA8LEh8NE81O
	nPn7qb5QlIxY0z1nRtcsIt/AxfYFtCH6rezeo3c6uuZv3P3DFoLdprp5d4C7PLgQpqRmZPCcFEI
	GGODegFUe7pfORFS6zpPyqMT++bV55xZ3XgVmjP0LakDJBTggI0alauB4yRbTdTVxKkDDrIdDTU
	Up90jgO78DNqnoIgpFyKpLjnR00sODrmVHKE3GY3On3fKqGkvC+wfk1+sWCFwiPdvsQJG31cKGz
	qt3m5xyLJ8BEu13JuC3WiUSzGM4B6hzSY/8oYKu42UZ2r+0ol7jqCIYSLoQRbz/SIL2ENkwo+VU
	nV1T22tJREhd2G9nIaoQepnijKpgEujQEBg6Cse8Uc5/wRd3Az/fO/gUl9xeFLkby1SoE2gQQl5
	Zg49zidZOD7MeHa0Do74g7gCu4JNjlif3TH8q6jMiTnOTMOHV3u2xpAlu1syP1Lv3YDcz4+3bGV
	9m0oUrgROfYuVFJMeW4BD/yphcQ5rBunu2GoDk0Y8o44N95MHuTc0JOGHTNlWMjkIjPRyErcB5m
	/S2VGZAIhPTTtfOOCsF+9+D2zN74e0dNpmn8kfVm6JH/Ys2K0rHmhwQDDr3bhyNPncUy+dKDlvb
	enSgDLLuXmAPQTFSxAy2yrJ602Z/RTlK85Avl9UOefjNw6jkZMeUGUDP2wZxFw0fVrA==
X-Received: by 2002:a05:6000:4b15:b0:4bc:ae6f:3b64 with SMTP id ffacd0b85a97d-4bcae6f3c91mr27947677f8f.13.1796102337319;
        Mon, 30 Nov 2026 21:18:57 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm70507276f8f.58.2026.11.30.21.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:18:56 -0800 (PST)
Date: Tue, 1 Dec 2026 08:18:53 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Marc Kleine-Budde <mkl@pengutronix.de>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev, linux-can@vger.kernel.org
Subject: [mkl-can-next:testing 1/10] drivers/net/can/usb/gs_usb.c:1584
 gs_usb_probe() warn: passing zero to 'PTR_ERR'
Message-ID: <20261130164854.GxDvgW5x-lkp@intel.com>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git testing
head:   5725ebed55a274653e504746eb817c357cce8f75
commit: 1b0effd16b311489c2177d0b159de1f09a926419 [1/10] can: gs_usb: gs_usb_probe(): init netdev completely before register_candev()
config: csky-randconfig-2200-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130164854.GxDvgW5x-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261130164854.GxDvgW5x-lkp@intel.com/

smatch warnings:
drivers/net/can/usb/gs_usb.c:1584 gs_usb_probe() warn: passing zero to 'PTR_ERR'

vim +/PTR_ERR +1584 drivers/net/can/usb/gs_usb.c

05ca5270005c18 Maximilian Schneider 2016-06-10  1506  static int gs_usb_probe(struct usb_interface *intf,
05ca5270005c18 Maximilian Schneider 2016-06-10  1507  			const struct usb_device_id *id)
d08e973a77d128 Maximilian Schneider 2013-12-24  1508  {
5374d083117caf Marc Kleine-Budde    2021-11-07  1509  	struct usb_device *udev = interface_to_usbdev(intf);
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1510  	struct usb_endpoint_descriptor *ep_in, *ep_out;
c359931d254517 Peter Fink           2021-12-07  1511  	struct gs_host_frame *hf;
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1512  	struct gs_usb *parent;
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1513  	struct gs_host_config hconf = {
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1514  		.byte_order = cpu_to_le32(0x0000beef),
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1515  	};
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1516  	struct gs_device_config dconf;
d08e973a77d128 Maximilian Schneider 2013-12-24  1517  	unsigned int icount, i;
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1518  	int rc;
d08e973a77d128 Maximilian Schneider 2013-12-24  1519  
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1520  	rc = usb_find_common_endpoints(intf->cur_altsetting,
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1521  				       &ep_in, &ep_out, NULL, NULL);
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1522  	if (rc) {
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1523  		dev_err(&intf->dev, "Required endpoints not found\n");
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1524  		return rc;
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1525  	}
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1526  
d08e973a77d128 Maximilian Schneider 2013-12-24  1527  	/* send host config */
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1528  	rc = usb_control_msg_send(udev, 0,
d08e973a77d128 Maximilian Schneider 2013-12-24  1529  				  GS_USB_BREQ_HOST_FORMAT,
d08e973a77d128 Maximilian Schneider 2013-12-24  1530  				  USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
c1ee72690cdd59 Marc Kleine-Budde    2020-11-19  1531  				  1, intf->cur_altsetting->desc.bInterfaceNumber,
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1532  				  &hconf, sizeof(hconf), 1000,
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1533  				  GFP_KERNEL);
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1534  	if (rc) {
d0cd2aa83fbc56 Marc Kleine-Budde    2020-11-19  1535  		dev_err(&intf->dev, "Couldn't send data format (err=%d)\n", rc);
d08e973a77d128 Maximilian Schneider 2013-12-24  1536  		return rc;
d08e973a77d128 Maximilian Schneider 2013-12-24  1537  	}
d08e973a77d128 Maximilian Schneider 2013-12-24  1538  
d08e973a77d128 Maximilian Schneider 2013-12-24  1539  	/* read device config */
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1540  	rc = usb_control_msg_recv(udev, 0,
d08e973a77d128 Maximilian Schneider 2013-12-24  1541  				  GS_USB_BREQ_DEVICE_CONFIG,
d08e973a77d128 Maximilian Schneider 2013-12-24  1542  				  USB_DIR_IN | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
c1ee72690cdd59 Marc Kleine-Budde    2020-11-19  1543  				  1, intf->cur_altsetting->desc.bInterfaceNumber,
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1544  				  &dconf, sizeof(dconf), 1000,
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1545  				  GFP_KERNEL);
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1546  	if (rc) {
d08e973a77d128 Maximilian Schneider 2013-12-24  1547  		dev_err(&intf->dev, "Couldn't get device config: (err=%d)\n",
d08e973a77d128 Maximilian Schneider 2013-12-24  1548  			rc);
d08e973a77d128 Maximilian Schneider 2013-12-24  1549  		return rc;
d08e973a77d128 Maximilian Schneider 2013-12-24  1550  	}
d08e973a77d128 Maximilian Schneider 2013-12-24  1551  
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1552  	icount = dconf.icount + 1;
108194666a3f59 Marc Kleine-Budde    2021-09-09  1553  	dev_info(&intf->dev, "Configuring for %u interfaces\n", icount);
d08e973a77d128 Maximilian Schneider 2013-12-24  1554  
2a27f6a8fb5722 Celeste Liu          2025-09-30  1555  	if (icount > type_max(parent->channel_cnt)) {
d08e973a77d128 Maximilian Schneider 2013-12-24  1556  		dev_err(&intf->dev,
3392698d3c1db2 Fanbo He             2026-07-02  1557  			"Driver cannot handle more than %u CAN interfaces\n",
2a27f6a8fb5722 Celeste Liu          2025-09-30  1558  			type_max(parent->channel_cnt));
d08e973a77d128 Maximilian Schneider 2013-12-24  1559  		return -EINVAL;
d08e973a77d128 Maximilian Schneider 2013-12-24  1560  	}
d08e973a77d128 Maximilian Schneider 2013-12-24  1561  
323bbfcf1ef883 Linus Torvalds       2026-02-21  1562  	parent = kzalloc_flex(*parent, canch, icount);
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1563  	if (!parent)
37920a74abd6fd Colin Ian King       2015-03-16  1564  		return -ENOMEM;
c919a3069c775c Ethan Zonca          2017-02-24  1565  
2a27f6a8fb5722 Celeste Liu          2025-09-30  1566  	parent->channel_cnt = icount;
2a27f6a8fb5722 Celeste Liu          2025-09-30  1567  
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1568  	init_usb_anchor(&parent->rx_submitted);
d08e973a77d128 Maximilian Schneider 2013-12-24  1569  
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1570  	usb_set_intfdata(intf, parent);
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1571  	parent->udev = udev;
d08e973a77d128 Maximilian Schneider 2013-12-24  1572  
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1573  	/* store the detected endpoints */
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1574  	parent->pipe_in = usb_rcvbulkpipe(parent->udev, ep_in->bEndpointAddress);
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1575  	parent->pipe_out = usb_sndbulkpipe(parent->udev, ep_out->bEndpointAddress);
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1576  
d08e973a77d128 Maximilian Schneider 2013-12-24  1577  	for (i = 0; i < icount; i++) {
45dfa45f52e66f John Whittington     2022-08-22  1578  		unsigned int hf_size_rx = 0;
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1579  		struct gs_can *dev;
45dfa45f52e66f John Whittington     2022-08-22  1580  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1581  		dev = gs_make_candev(i, intf, &dconf);
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1582  		if (IS_ERR_OR_NULL(dev)) {

This should just be IS_ERR().  gs_make_candev() can't return NULL.
https://staticthinking.wordpress.com/2022/08/01/mixing-error-pointers-and-null/

e9a2d81b176109 Maximilain Schneider 2016-02-23  1583  			/* save error code to return later */
1b0effd16b3114 Marc Kleine-Budde    2026-10-06 @1584  			rc = PTR_ERR(dev);
e9a2d81b176109 Maximilain Schneider 2016-02-23  1585  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1586  			goto out_gs_destroy_candev;
d08e973a77d128 Maximilian Schneider 2013-12-24  1587  		}
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1588  		parent->canch[i] = dev;
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1589  		parent->canch[i]->parent = parent;
26949ac935e37a Peter Fink           2021-12-07  1590  
45dfa45f52e66f John Whittington     2022-08-22  1591  		/* set RX packet size based on FD and if hardware
45dfa45f52e66f John Whittington     2022-08-22  1592  		 * timestamps are supported.
45dfa45f52e66f John Whittington     2022-08-22  1593  		 */
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1594  		if (parent->canch[i]->can.ctrlmode_supported & CAN_CTRLMODE_FD) {
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1595  			if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
45dfa45f52e66f John Whittington     2022-08-22  1596  				hf_size_rx = struct_size(hf, canfd_ts, 1);
45dfa45f52e66f John Whittington     2022-08-22  1597  			else
45dfa45f52e66f John Whittington     2022-08-22  1598  				hf_size_rx = struct_size(hf, canfd, 1);
45dfa45f52e66f John Whittington     2022-08-22  1599  		} else {
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1600  			if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
45dfa45f52e66f John Whittington     2022-08-22  1601  				hf_size_rx = struct_size(hf, classic_can_ts, 1);
45dfa45f52e66f John Whittington     2022-08-22  1602  			else
45dfa45f52e66f John Whittington     2022-08-22  1603  				hf_size_rx = struct_size(hf, classic_can, 1);
45dfa45f52e66f John Whittington     2022-08-22  1604  		}
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1605  		parent->hf_size_rx = max(parent->hf_size_rx, hf_size_rx);
d08e973a77d128 Maximilian Schneider 2013-12-24  1606  	}
d08e973a77d128 Maximilian Schneider 2013-12-24  1607  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1608  	for (i = 0; i < icount; i++) {
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1609  		struct gs_can *dev = parent->canch[i];
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1610  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1611  		rc = register_candev(dev->netdev);
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1612  		if (rc) {
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1613  			const unsigned int cur = i;
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1614  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1615  			dev_err(&intf->dev,
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1616  				"Couldn't register candev for channel %u (%pe)\n",
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1617  				i, ERR_PTR(rc));
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1618  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1619  			for (i = 0; i < cur; i++)
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1620  				unregister_candev(parent->canch[i]->netdev);
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1621  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1622  			goto out_gs_destroy_candev;
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1623  		}
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1624  	}
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1625  
d08e973a77d128 Maximilian Schneider 2013-12-24  1626  	return 0;
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1627  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1628  out_gs_destroy_candev:
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1629  	for (i = 0; i < parent->channel_cnt; i++) {
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1630  		if (!parent->canch[i])
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1631  			continue;
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1632  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1633  		gs_destroy_candev(parent->canch[i]);
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1634  	}
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1635  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1636  	kfree(parent);
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1637  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1638  	return rc;
d08e973a77d128 Maximilian Schneider 2013-12-24  1639  }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

