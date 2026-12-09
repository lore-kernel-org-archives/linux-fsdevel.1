Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819302;
	b=mLdzTGWkTRopkwnGwS+RWUfhPfRiLuheKYJL9n1Dru8OBM82uXx4VWi4YqF+SjBvkrQk
	 pJ7wsOLh0elAD5TvB2/QQhDlHfLSJ/MHu2JF4i2U+yngUTtOqYXEow3uqPjOug3lnGu3g
	 96j7u3HLDEZKS0Hv1eqJL/+vEfUU0JW2Zn4pnCA/qHEp7hnq1z92VP09rtVITqcq6xeEa
	 Qq130nrV3TcxczUFVBm1w9XSs9Pj141h6BV3USTtAfs5y3Q9427BfmwvterwM3BTNs8I/
	 y/gXvKggsalreM5GXOS46eP9ikHArO1Lv35j2+maBg2TsAIT0PjXkDPaoWrmfMx1ZiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jsLYP3fbOgtEZ6Pcvl8Elu1/fttUXrbBmNDX3bA+KIM=;
	b=bh9lbjwfRkhiMXfXg/xCrSHbaxAXx7IJePlEFAdEyas5fMJ4L8A6jnmPlMWS/QU8bqxv
	 52hCIzFQ1y03thMaGqV7KKfGRXeuYwMVuGQ3Fbrizzznu4JZUsAdoSSA1D0MR70FRyH2/
	 mEObt1oZ6NuIrc0l+DVLC9xDp3RdAIvDQjw9XCWBZDlfS+OBXTWqlghktHiZ+CrlpFad6
	 fewk2uEm9g2XyfgxvjLUlB3qyvcEaFE/dpsy8+W5nLT5XouAsKqcbTsjdra68EPn9hHqp
	 /olWbv+WbFg5tyhlWTzPtgZ8B7pbpGIh/QAgiI/4+Tjv+d/ZS44nR4a0QXps6Srl7Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkXRJCDL;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19872606A699
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 12:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19872606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkXRJCDL
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2efc8c9ba9fso3410865ad.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 04:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819301; x=1797424101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsLYP3fbOgtEZ6Pcvl8Elu1/fttUXrbBmNDX3bA+KIM=;
        b=wkXRJCDLWG52OJQZ0DcJWKi4ic9JQQ+DLIPfPNgv5lfyjyZU8bqjONCOY8nAfq76Ue
         ULbsZaKNRwHtBE88R/ywaQkSlhxS+sApi7tTzHx3DpFrmL/oUFkO8rKaZ15q47+l3IqX
         vLxhWkbDWMvBN6Dx7BdXa91yXN36JstNfZKMpgr1f9zUeWxRHxtKivytEu0M5wL93+o0
         JOaOUxNUEW7uhlmmQEw9yAGQ6hhdm5PQ20YeWwwyCgfqJ7n7tVZEPj5FhVdRLE2NwRn6
         L1NQpLKsIlsKaoLVNvslHoqScV0rE2hNjpzSKsm0ooiegC8g1qQ8+pvZEjvvD6dJFefp
         FxLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819301; x=1797424101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jsLYP3fbOgtEZ6Pcvl8Elu1/fttUXrbBmNDX3bA+KIM=;
        b=u68OH5dhrR7Xzqxr0vFez2YxGRsjs2hSfcRA/BQaWZuGcSUz4ICE2Mk/HY0rmHTGGK
         AiItA8cDbjNzXSuf0TTaWkj6BO9XUEeaf5Ti49aQ+si6x4pt6lm8N4M4w9Er13G+huUw
         AavPSRNWMbUxOfsyKylnFr0xNL3mhLx0/w6cj13Tx8ZvM7KCgzB9euYcqoEkX8TKDkRV
         LSlHwdVlSSXYKtmWgSkXgbVAm5L24E5kv7V6W2My7Y56YGyDqYRW8rHkl379FxXAmBMg
         tnBox1BZE8Lq3TYXlOylZG2DpJupS5AKeg0qW/P9tfVAT/EAj7RmDND73rLNbRBvue+o
         M6MA==
X-Forwarded-Encrypted: i=1; AL+hErFUYo/+GTEtu8PcIew9TMp34KXPqWzvTuQ8jyq1H9eeCq6LxlZSxc/arttyOPUvvvRwlHz79p4jPjCu4Sm3@vger.kernel.org
X-Gm-Message-State: AB4q+uEODprOR+sE8OEHhm1DzkbSifb31uJLVzmCgUm945zPVIBoR+xx
	Zl49WZ+NK8lp0X9cn5FXFuhClSWCfLsB9phxf88sE6jjPLgOa1miRC6+
X-Gm-Gg: AZFdTZc+44ab1m0e8g1puIQDjRRYzaGAr+bA5h67m7nfa2uGQaI4Tapq4pJ+WJRMa4H
	4vRcCDTXk98RmnXLG6lUStGNgLKgGTgrw893AVKYPXrAEurLUDoX+L6tMVIH4Dk97xuiJ35gEli
	ug8hBMObCzWvncPokLP2EMxeu16xvinyT4ZFzWSAcizPQDKYSx+plhXQIpE5k8qBhl4cCRPHNNI
	WCCXInWRwMe3TT5Z5k9e20RJLeo8Z56yMHMC39mFoQUZ2WCLAwcX3QcbDiIva6QfRGfts9ArAdh
	eIR11tRgOh01FTHcAhi4itTOF77jt6quGJeAhRCGwK31Nh3hz4wGnPAbYb/SsDR5xAtDjAWnlKo
	9TB+I42zj/7xzRqmDD1Darkd/itv2/jdH2bKtwdJ2d6R97znhVcseVziUO3Ijl1OTignRoWsv64
	yWxbIxuruZTWawaY1Ml7FQgna+suwtr2JMxpJLzHLeo1wnnUOJuishMAjcvi0D8tZEyEoErShSt
	9za8aAs5VN4aABvdrWYLXLtnjrH+FKgEO4AMg4yXngLdzgTC0eWvPis+Kr0d1RNApXue0pubv/7
	synK/sGJbUdErEN2Ze1q1aYbpR9TZInSYvd19nKuroSuRh5Vaq3Mmp/JD4vT/Xqr4M3+Gg83Bm6
	dHANCn8ZBYdYNnjuqHThAP4zkc+Qr36c7xHabrUG7
X-Received: by 2002:a17:903:3787:b0:2f3:fc8e:25ba with SMTP id d9443c01a7336-2f42c55f55bmr27547375ad.71.1796819301415;
        Wed, 09 Dec 2026 04:28:21 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5713sm15528725ad.21.2026.12.09.04.28.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:28:21 -0800 (PST)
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
Subject: [PATCH v3 2/2] filelock: add a tracepoint for refused delegations
Date: Wed,  9 Dec 2026 12:28:06 +0000
Message-ID: <20261209122806.87651-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209122806.87651-1-dennylin0707@gmail.com>
References: <20261209122806.87651-1-dennylin0707@gmail.com>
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
index 5a3aef8c7519..7d7d0a2bc5b4 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -737,8 +737,10 @@ deleg_open_conflict(struct file *filp, const int arg)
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

