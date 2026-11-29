Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916490;
	b=zTHthJerMIn/4Tyn1RoDp0H9wf8ydPBbGBWLw4qkDnv/fT52/v9aOk9+YZ2cMgPj4FKF
	 Vb1/eVo+g2KVf64JnKdkRr9fOqJI9ieZchESLy5ajx9yTy1hImFdPNAP5wUHscMR3W+Oc
	 3ejil/pU2WT8K6ZQYYsWqvgXxYEjIGVYworO81BoNegEqeLUb4Z+nNLRnUXbqfqL54VTO
	 prkt4is0HmXa9TXnskA9JFaax1hBaTsRMOZVT9xEOGAZ7CrOInr3OTAAkUoSkWucW9QyA
	 UklZI22vf0N5xDRhU/hsGvBpfxX1+Ll5/gF/KPM+1xdHNFMRqPVm3gSxxpGCuVI9JSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DgJKiJ90pgmu/dGPYD5URv0yZ71aPUA5/BOulyoiX8Q=;
	b=cQsuEiM5xmdSXk4M9Mgh8cjIPeaerO9txWdMzeBVO+93/dc8NZmv2f53P1TPeGJ4Sd/9
	 4d3ePkBfuroA7TfBic92FdQMl7z8Q9vB/Hq9uZClDFyLUqk9mjK7nRrwSb/tKxBOgqDUY
	 UOALoEOYTgeEposhtGFnp9vSsA/WEMYcl2Ypyk2QM5cpnPVfmrCVuFgqapttvPOZC1aXQ
	 pMQnrifwxYkG4Soh12Js/LW2XWBQfO4q6NhJCyJZwEzEMHFTe+O2X5lpBBrXMGi19VFz7
	 KUol8Owb5cPkB8Yx/JQNUcim5qGAHOr0nYry2/pvqgZDdJv5a6fu5jibDG9flqbUxNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ1xVER2;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22342606A69B
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22342606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ1xVER2
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949680e6d83so853070385a.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916489; x=1796521289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DgJKiJ90pgmu/dGPYD5URv0yZ71aPUA5/BOulyoiX8Q=;
        b=MJ1xVER29eU+dCxVNTRMoA8ttQY1WSr1lvAMavXs0qLJJLjv+NqAKlLaWYii/xYsEI
         uDYqYBu7LOwc2iI33Z6aD4j4DfKOH7jDyXK643CdLyy9Z15BjaVb20oQHoCRjumGHb2O
         3sb7kOrzBsq4YZ7q1KW/430wFytSuuu1x0fd54ysuXBxxSWzw4/bCDvzc0ZEtGHcC/WA
         Zu8SJF8r84JXWkkFlhRUxOUIES3A1qx3lR5f2fasOf9SxUVOqWCoKrD51ZZWf+wZJ7T1
         LDTB54Vks6u+cSoU1AFVf6KuUHyS9V8E5miyC8oJWyUWW/bbM9991mTKc4oUPxP2D8D+
         2wUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916489; x=1796521289;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgJKiJ90pgmu/dGPYD5URv0yZ71aPUA5/BOulyoiX8Q=;
        b=ySPDCgRYAv3ESc2RUNLaHTrjbIZw2ABQN3/bZ0mmLuGmPauebXGGfdHGLdPZ5YXaRz
         OxRBmCmjCpK5+n3U+imE1d80JFx6pRhU7BvmKRXpuKFp0Yv+eXG1KeGgNysQ19IFAH4I
         SWjxiJx8rZKeUMg8mEi5Zbc/BUxQKTxQMu+VXdxDw0emSGAXVqBohekflecbsk+3DQ/u
         81VF/tzxxqjJVJGyp/HLSJUsUY5MMe6Ih4Ek4+XBt04c9L4c7NsGgTBDT9bXOf1PiwD8
         vpBm/hXxBxqs3avwMu9QrYovdukfRDlKt7XmIaZv/sHrwwATnquGS1EIw4nFAS4vU65H
         QJLg==
X-Forwarded-Encrypted: i=1; AL+hErEoBb0hSWXSqgohb9ZOGtt3v6RK0zm8j7eDYbJqZuix62hbUF6AY+zEdcvMMGE6iIKyekyh10wYxiqhkIbJ@vger.kernel.org
X-Gm-Message-State: APuU4Z8JxJJaWme330fS1jqrJiJnJUNm2zSTkWav+hRzndIFiCa2Z7FC
	79WuyfY8aQbUdBOFnrU7Twks7yAKiDg2uzpNI6gV/1zNy5l2Yo+eBK3E
X-Gm-Gg: AZFdTZefqzY4Jc+CHb3duKR9EsCVvOUz3vyRGhAPOS4XrxA1WNB8ty+XV0x/+253N3c
	8ElHnh+7RT9tmCpO1s6tFXC1rhzOeZLTTtuCXSbelf26pszMl2TdMmXsWDoJNFQhp+kJwjtJdyD
	IcNGoyo0JHcCkGNJ73PXMI5FZTj32XY+HR8pyWAs2xq4lJbAdcCWzVeIzrS/ArmP/YEOUOLcyae
	tkByuoA9IOQMXLy9bbPSQlhn0VKz2TbHIBeNXQcESXjxntH03DPjq1BGy/WdPbDswsDfHbDgw5/
	PqGm8ckIgJyJgV9q4dNtIY/vZCjO67BkGfg1Y8lRJgSkBUd+ufFHiG2iE8RgYSk/bBYXH12wWbd
	up/q4bljJw/h7nf12c1ltrlBJ7FJNaeYqdy1SWslyb1vF9aHNY09kJCoytXE9J2g8G/RHLvVmZb
	rjU1vl67i31nJO9IcdrIOYasw5nfaNxhkzW25O3bYRfjXeBEVxr3nfdFmv6VNOePqx9s3iP/Ou6
	/jGwfs0zYTkk/0cSv2ZggFRCDpYHPsKpbcvFR4yba5TE076guR9dNZltCxQWszSAt1KE+XPLNM9
	clg8EBRLAgUm/gUnUMX2Tcmaw3QaEVxyWGs4leywORZREYrnxEtna0t0Farn2k6hMnQMFZPUdGO
	zetrf
X-Received: by 2002:a05:620a:2988:b0:93e:c12c:f11f with SMTP id af79cd13be357-949bab3a1edmr5338186585a.75.1795916488983;
        Sat, 28 Nov 2026 17:41:28 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm251415066d6.45.2026.11.28.17.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:28 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] namei: drop the stale parent parameter from the end_removing kernel-doc
Date: Sun, 29 Nov 2026 04:41:26 +0300
Message-ID: <20261129014126.57380-1-ndokutovich@gmail.com>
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

end_removing() takes only @child; there is no @parent argument.  The
child returned by start_removing() already carries what the function
needs.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/namei.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/linux/namei.h b/include/linux/namei.h
index c4436e5c2ba6..09868fda71ab 100644
--- a/include/linux/namei.h
+++ b/include/linux/namei.h
@@ -146,7 +146,6 @@ static inline struct dentry *end_creating_keep(struct dentry *child)
 /**
  * end_removing - finish action started with start_removing
  * @child:  dentry returned by start_removing()
- * @parent: dentry given to start_removing()
  *
  * Unlock and release the child.
  *
-- 
2.43.0

