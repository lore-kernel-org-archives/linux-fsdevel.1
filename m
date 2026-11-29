Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916476;
	b=rbg4FlHhRFPkv/VnkLkxAEaWWwfZoX41kpUDuTK+VvJNzcnxg5fKDX3ZC1SeqQiNI8d2
	 7Rwk5pSiJgTDrxTp6ziDliiDnPRNorma2D6tpZ1F8kNKru1K0Fl8mMSrwawtu4eOPXzVT
	 TyUoqelluc9ZXRxCcfys+Wcd1LQZVOpKFnWcGP+/LkJS9sK0dddXMHUojXQWNUVnWLeOC
	 AamXP9QrSYLbv+QkingOi978dEuu2rkfjQoRQLUbuvT66LxdZ/+z4L5mIbYkAlQEF8c5w
	 jOkyDd8fGCPvFwYfOyKCEHUpMlKJeRAfshvAg2P7IZyGnCB+iedqLUnIellOJ7hYejA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0zwwAGLhKoVqdvjwQeoltNKnbHV0DMQ7mOMabWk6sng=;
	b=kVZdiLGMtWokY2QAUJS24BwdZ4B19xT/k2g54gx4xgSfNjOw9dW5CtiOuYPxjEWEtdkP
	 IAYTROUR3EgZVWBE81ZcBeeAXUhma8Bp8+sS4qwZcP2JV2OIn0l7dsLFKByWQwth//Vte
	 ddq2MtfWwkyoDFW3cWxfeTZiw2ksh2n7Uo5AWZscB26dRImNb0R7TMvUdAboLLibe/IPm
	 39FCc5ccMYcU+trfbsihgj99PMj8D/ags44fNVSP4DXniYe2zObbjgXtHU/aXfXM3193/
	 ojulHE22JTBnQ8dmkX8xGv1uJKkcrtA4PyKuHHPFSLAOhwt8QW++GbenARQNz3/ixdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABIjRcot;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875A8606A683
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 875A8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABIjRcot
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f3c616c84so719594385a.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916475; x=1796521275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0zwwAGLhKoVqdvjwQeoltNKnbHV0DMQ7mOMabWk6sng=;
        b=ABIjRcotmqV2HvCpRDSTCWf/yBpO2a+90YF88DNdr5O07BAYqKOsxLETomLzCD8pp3
         0fuRHXZt2hYnBidy0gg4JOWoL5nhC3b2ww6H9tX+tRpYrShBsrzzNRgB2YOhu8CpIP07
         jkyTox834M0cHff1vR1EKxkZlqfbJ3FTcfx1SOIynpKkLSFHllpL7JA30svborM1x8Mx
         xkKkPndVukX01PrzhK1Olo+jeMDHY9zT/35465BmnyEWCZv+MOXfaLGcdOeCyxsN0/es
         qzb/Kt1yXMuEvMeqlh+voNR+/ECph26qQvv1uJKAUcfsuaigWTFj1StwC4O21fjTROnH
         TYqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916475; x=1796521275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0zwwAGLhKoVqdvjwQeoltNKnbHV0DMQ7mOMabWk6sng=;
        b=VkXtKsioRULb73gg7yYxR/972AxGIMzwT6WA2ENSdbMz4lYCbFFlgSRHORASofKVuB
         V7/FfrSDRreBVLUGQCMi7Z6diJuGVcOS94RcGCb1GfaVKj4mel3KOAX/R141+IfhqyCV
         nFibf+jN21BSnNOFMcHMfdiKcaQ/6eTaqQ/Gr1n53AmP9BHEUEDAU7LHeUM2X8FJ506m
         haOuPO4BSclYnnPmbEWgVFkj6PEQlopVYzy3Dm7SK/vJx8l3EcfXRxEeyQ+/usJBg3Fp
         m/OldWHcunM15n7BNY4j+CdWSWzXswsjHvtwdatfuInRDn1zMPG9V77j910YV4fbS53w
         0yHw==
X-Forwarded-Encrypted: i=1; AL+hErGTvCnxOcWqztw7ErROmoQoPOPetAvoy9cgFxAJnWdFatzcrwtl5gdQoFob1sA3mn9ElltxCH597WW5w8/T@vger.kernel.org
X-Gm-Message-State: APuU4Z+LlzsK8208KyHGrXY11yZ5aJ+GPqUNgSM8jOTrmKhiiGjQWtaH
	rZ1Hse4VVLiZtoLTCKcIG0hiH0BRwu+Z/1cWIwHEArdbOXOZSDt6EuIz
X-Gm-Gg: AZFdTZcFwErnuaWJ6a8EYh46fektuNB5Bj896D9t3z2hBsT3cxy0N4+LXb75K01btGV
	nJMD9iVhf9x3V/v68hphmZOf3E/wer3+w1izqIiJmElq0Yeqd6YF/1DFsf+RXYxezS6t/5b9UmX
	gRlPYI4Leo3VVBdpVz7qfi2zFUZaHn6gxfovnS3VWDb0uGZPnXnL0Vpj6cCf/gXZpCYYRZFMspG
	gflVlpLh1e/7NCXyhkOMIcz8chpbMPkOziEuX79RPdNY6jkns1S//Rbx6BTXEpthml14CDUQh8E
	t0aaHREdR0wk+Phq8UcjDR5QuX3lpqo35t+JjThicz815gkwALzs8prPWaserpWCbWsRQuoZLi2
	zGmqKX7yQZRDQ1sGG47dN2co/skD4nZmjCgO3hdg4JHJFny6sat/VxwwgCTJlRknEErYhVLQkCk
	wsq571HTzrF2h11MIe4sbLFYP4+uT01mgcJg2njnCZsG/ouMl7agiiTrjAaJSbmZPrvBG5EqpT1
	fX9HELUW2Gp4y24gz2R+zTZgjTvKGMl3EqLIAS43NEWGcjeKObeVmUS1ZZnWZiQDTx3j8XSoPOR
	iVKZeKcTm3zmS6hO6wZw+EbEADPMs/RWnrmFehHv4krlV999aV8EXUr1IZtN/WKQ0SrLOcPifAa
	3NEtf
X-Received: by 2002:a05:620a:17a2:b0:949:6170:b78c with SMTP id af79cd13be357-949ba9addbbmr5236024885a.39.1795916475510;
        Sat, 28 Nov 2026 17:41:15 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca846322sm2016757685a.34.2026.11.28.17.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:15 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] cachefiles: drop the remaining histogram documentation
Date: Sun, 29 Nov 2026 04:41:13 +0300
Message-ID: <20261129014113.57320-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

CONFIG_CACHEFILES_HISTOGRAM and /proc/fs/cachefiles/histogram were
removed together with the histogram code, but the document still
describes both in a "Statistical Information" section and lists that
section in its contents.

Fixes: 6ae9bd8bb037 ("fscache, cachefiles: Remove the histogram stuff")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 .../filesystems/caching/cachefiles.rst        | 36 -------------------
 1 file changed, 36 deletions(-)

diff --git a/Documentation/filesystems/caching/cachefiles.rst b/Documentation/filesystems/caching/cachefiles.rst
index adfb7d079027..8c3c84350a16 100644
--- a/Documentation/filesystems/caching/cachefiles.rst
+++ b/Documentation/filesystems/caching/cachefiles.rst
@@ -24,8 +24,6 @@ Cache on Already Mounted Filesystem
 
  (*) A note on security.
 
- (*) Statistical information.
-
  (*) Debugging.
 
 
@@ -423,40 +421,6 @@ for CacheFiles to run in a context of a specific security label, or to create
 files and directories with another security label.
 
 
-Statistical Information
-=======================
-
-If FS-Cache is compiled with the following option enabled::
-
-	CONFIG_CACHEFILES_HISTOGRAM=y
-
-then it will gather certain statistics and display them through a proc file.
-
- /proc/fs/cachefiles/histogram
-
-     ::
-
-	cat /proc/fs/cachefiles/histogram
-	JIFS  SECS  LOOKUPS   MKDIRS    CREATES
-	===== ===== ========= ========= =========
-
-     This shows the breakdown of the number of times each amount of time
-     between 0 jiffies and HZ-1 jiffies a variety of tasks took to run.  The
-     columns are as follows:
-
-	=======		=======================================================
-	COLUMN		TIME MEASUREMENT
-	=======		=======================================================
-	LOOKUPS		Length of time to perform a lookup on the backing fs
-	MKDIRS		Length of time to perform a mkdir on the backing fs
-	CREATES		Length of time to perform a create on the backing fs
-	=======		=======================================================
-
-     Each row shows the number of events that took a particular range of times.
-     Each step is 1 jiffy in size.  The JIFS column indicates the particular
-     jiffy range covered, and the SECS field the equivalent number of seconds.
-
-
 Debugging
 =========
 
-- 
2.43.0

