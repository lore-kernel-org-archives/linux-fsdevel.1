Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946091;
	b=bEFoZjEe3DBFYICFOLN5XJRFq3dsj0qHoBuAJicc6qWa0iEO+b5gci7PCQ4wL3fTJ5yt
	 L7VNF6GmQrIa2cU8SbV4kM5gIP/Q+HnKRxCQGbk9FN3t9bYMHbPyG08p5EJgSePqA3SGY
	 BwvB7DOQ0R6wG0Tm9CnXqR36+PqUsAd3lRvGcz3ZuIkRmIvGiXxhRmScHWoZPxk3x5Fb7
	 MM5GwcRTxJJSe7KMZkFwPBHFAOLWJSjB55zVFla6ZRrbKy0+sEXWaLkBJ4uNvdcQGrtza
	 DzpKbdMo3zlpx9wKCTZOqzafoBDYsLHFlLl8Ee9nLfTDGjHkuoSZnr46mVdj/gTJpew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=akP6uw+Tknft6PEBQ0WTgp7JiLgGWnu6KJ/Sjt4A8ZE=;
	b=VRM33bSMsx2TR5mo1d4ml2FCNrffoSqM8/DZQ7RmDNU6dQfn8D7dGyPM+FBoJQjMOBFm
	 ojz3Y8H+1kfp4HiVv/LZ74FWcF0n8T/EIPQOZJ2nzWgSbtsMxmqF7R3E9QR6DIcjpS8Ya
	 4VzfDMmIGeDMAHOIQHXMJCwQswGLo+7FzLSvTpGzQokxtUYh6x+xWgrg8/kXjd99wL/0W
	 XahVRnXpDGAm6wDy5S226O9t5THhDYccijj1pb4M4CFmRzGVeLxyS8iFV3/4M/DcH6Bpx
	 3HHME5nISeMQ664P7LwqP+qBdYtaIGPRI43mtmzrGrmwqvHfahwooRs9IcCpkpjspuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cH1WLTpB;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16D3606A680
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 23:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F16D3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cH1WLTpB
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so59443eec.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 15:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946089; x=1797550889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akP6uw+Tknft6PEBQ0WTgp7JiLgGWnu6KJ/Sjt4A8ZE=;
        b=cH1WLTpBaZABgzcNb2ypRw2KfvqaikbLplVUNbld6ihNZDM+YHHEUbl9P1MTZE6v8Y
         KYfx8suiMuKorpp7qru2ha0QBtxK1cJLG3ldon7Cg61s8nHEdLaty7VgVDzqT4WzvFDV
         HFkpMj8pj2JXQt4Oyjvbhccsn8S2GC9MNJ/GyUtxCEneRcRCqrUWf/So1xLZK5iAlgBu
         4NnXF8EtNNBgEgv/eUHe9K7ABcBYn8DlIjfUZZqMS6UuzibPh7eTsBfmq8NvmtTBHfxe
         tWGlr5CVlY+CZC+JphT82MqCYx1us4xYZAwV5BpptgJPpUdunkegaj/n+A06lVLOHDRH
         xo0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946089; x=1797550889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=akP6uw+Tknft6PEBQ0WTgp7JiLgGWnu6KJ/Sjt4A8ZE=;
        b=Jdh+PLQ1pu4+KqBXm6aWIb75XOLPoFg0oLc555Ede34B5fEbK9Fp/9Pvxx4OjhD/9y
         aIhUHLNyY0Elm6KubUeVkKH9BdBeNooSzugG+vZ31OmOSzRcE/Qy02hWwtcPJYjRXX3L
         HuHHRKSsl89hfLWO8CRjpYzbpJpW9473W/eb2/drd+u3OjWQFM2gV3VxDLS59o2m1WPQ
         KpkuN36foxGGFr709mfscXMzQ/Q+I/zdRegKQmL3uz8SVqWIHHQ4IzEE0J3rqUnrPDC3
         vh+RFkDx1Xd/mEEq+nENHvJT9JzTAr7jKuhLhANBmhlmG8TV5Jj2gxzlBRTIYsvG/KX0
         moNg==
X-Forwarded-Encrypted: i=1; AL+hErHzQ4vrFb8xA7+pp42l82P58fEOXjMBrZgO1fZm4yRgfWA2C7auWhkrVa5pF1lOOcJyOWdSztUXEVoiuFJr@vger.kernel.org
X-Gm-Message-State: AB4q+uFL8eKjOKCUwvN28Z8E5O33KGMI0YqX0ZGhWT/VgmDOQxJq7lHi
	VgvdqibPJj6mhelQmGProio2y9/fCsPyyyyLj3irA5n9YKsU6ShiZVpL
X-Gm-Gg: AZFdTZdXSLdaYC58SgSXqOzds+VRG/vaXOL70MF4Ph7o2YGqr7F4tZI1CvEWPEbpYb6
	K5yk4r1tRzaBLNlgU4gUr92qdvhNWXZz6WEZwWPxXqZF8tK/j0XmMpgyXDmu9ym6lrZFJksVAEW
	aMV1bwOscnkGNuum+Kt+NZAeHNasduNiwMhA6P+Hy/U7W0okNbABHifZG//XBqdhK6y8cwI5n95
	oRxg2Uwe8PgvJO4e94VX7JwxojKbTo7WSLxsHPkOt4OtL4qhniY1fgkUT3GSGR3WrV1J7tFZ4wh
	jFYJ9xbyR6dGy8ylR3euM+c30jmcur75oB1EVlDTPdTuH8sDS86sR8EfTZ4VlyWHhNbmX/aZjkh
	SuQZzK1Ram0GjLJHCvwj6TCCq0Zpc87mXcc+VWbd1wJSuCtRVc6rDZoaPg1wO8z+4YBBMc84I6B
	1Bd1OMdExobn9UUTSb0EIaih2r9nEjDE90QSBg6MDpdLx0909TZypsC7ikG+sFDONJt1vC7ZUC0
	6Q7QjAB2/kU4hCwVpsQ3pR5WRoROQb9pWc2fkTo99D1FPCj9U74VqIew3VOcO6UOkWotTBB4gIA
	xlWLCIzNYhZIuv1aShi2QG1vJNcUz7EOQcufzUBbPPBbWS29RS8Ptj2pg55d+ZZ3+sjn61Yr2gR
	u0rSicrWP4VDRRaS4yQ1CaXDQvMVaWiRnfpX+n7S+
X-Received: by 2002:a05:7300:7c18:b0:387:49fa:acd with SMTP id 5a478bee46e88-389e36e3976mr724273eec.41.1796946089006;
        Thu, 10 Dec 2026 15:41:29 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4dedsm1384339eec.24.2026.12.10.15.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:28 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	mjguzik@gmail.com,
	dai.ngo@oracle.com,
	zhaogongyi@bytedance.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v4 2/2] filelock: add a tracepoint for refused delegations
Date: Thu, 10 Dec 2026 23:41:08 +0000
Message-ID: <20261210234108.29596-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210234108.29596-1-dennylin0707@gmail.com>
References: <20261210234108.29596-1-dennylin0707@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

...to see how often F_SETDELEG is refused because the inode was
recalled recently, or looks like it to the bloom filter.

Suggested-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c                      |  4 +++-
 include/trace/events/filelock.h | 22 ++++++++++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/fs/locks.c b/fs/locks.c
index c6c5558e7e49..2436dd2814e2 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -762,8 +762,10 @@ deleg_open_conflict(struct file *filp, const int arg)
 	list_for_each_entry(fl, &ctx->flc_lease, c.flc_list)
 		if (fl->c.flc_file == filp)
 			return lease_open_conflict(filp, arg);
-	if (deleg_blocked(inode))
+	if (deleg_blocked(inode)) {
+		trace_deleg_blocked(inode, arg);
 		return -EAGAIN;
+	}
 	return lease_open_conflict(filp, arg);
 }
 
diff --git a/include/trace/events/filelock.h b/include/trace/events/filelock.h
index f11284be01ea..4b2099466875 100644
--- a/include/trace/events/filelock.h
+++ b/include/trace/events/filelock.h
@@ -275,6 +275,28 @@ TRACE_EVENT(leases_conflict,
 		show_fl_type(__entry->b_fl_type))
 );
 
+TRACE_EVENT(deleg_blocked,
+	TP_PROTO(struct inode *inode, int type),
+
+	TP_ARGS(inode, type),
+
+	TP_STRUCT__entry(
+		__field(u64, i_ino)
+		__field(dev_t, s_dev)
+		__field(unsigned char, type)
+	),
+
+	TP_fast_assign(
+		__entry->s_dev = inode->i_sb->s_dev;
+		__entry->i_ino = inode->i_ino;
+		__entry->type = type;
+	),
+
+	TP_printk("dev=0x%x:0x%x ino=0x%llx type=%s",
+		  MAJOR(__entry->s_dev), MINOR(__entry->s_dev),
+		  __entry->i_ino, show_fl_type(__entry->type))
+);
+
 #endif /* _TRACE_FILELOCK_H */
 
 /* This part must be outside protection */
-- 
2.43.0

