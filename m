Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045292;
	b=DnfsldmxysGCEEXmZ12KTDj7ElR6xgmACenLPpksEUQI413XgKQJXDjDZRmrbPE9FICC
	 J4rR8iOznHNKMIe/Red1JvoWqELPlj2+C7QdruK8AxUD2S/qt01MeQr2qrDcdhbuuVSVm
	 SHI0ODlEMbBcKkGxRyGkbUAunc0emR/eX1Vi1zUyicVJkOl4Ra6jKsnJglkYE+7h4Ubd5
	 JMnN1cDD7/hQcJrmtfkX45YbLQHEednNyVJDVePoq9AjlGuy9YpSbmIwpGFST/RAlEDvC
	 G98oSAL0SoBxjGIS5njX6iVsXF5u/+9CzJhwQUBsN3KG+VidlifwpRzXd5FJmG/TPuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sBs8kME2s2Wd7nFiGIKvREilSezoxGIDF2NLXT3YWFs=;
	b=tTc1Nt2e/oYQWgwHXZFy64PXHighKk07SdbFztjJCG8TmgiBssWppaXofpfQkHyM/POn
	 V7+3o5hM4CHm5pDudBzvQ7H+A8A0xRVqzbGgMtR+ZUGzXlU3LUfxECYCZ+3tQ7umoxGhP
	 49nFNvPTqyT7jhRb0pKes9JZJbSCRzivVf97yOTmdbPtYrNY/sKyVT7rTNJyOEmsgL2YO
	 PgqMxYeUEhT846bldl0aOIalLuuEW+tRbn+TzTJrDB5X2/og2LnXf2ja2kRqOWjheXlO0
	 zi35Co6OYt8bMkWRnNBm5RzRuJc6p2zjQLmvEfrf0AZ7es5HtOdFSdkBH4E/EdRlkGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P3Lf/482";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1701A606A333
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1701A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3Lf/482
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so592075eec.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045291; x=1798650091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sBs8kME2s2Wd7nFiGIKvREilSezoxGIDF2NLXT3YWFs=;
        b=P3Lf/4822kPaPHSJ4+YLQ1Dv7AXTW9eaDQxjyZ/xpCG4y4kq+p3xgpHplbtXtL1DCL
         XcLuduY9tJyd5SLOC4IQZinVE7cQ0vdphw5d70FObNSEc2vPiyAJzWs/OPmh067FMXxc
         41D13KxjzC6AFgNJF9aRjgNtpp+96Z6G7w1eVIDGeP0pog6aQpWGL/PoUDn2dkMrB0ES
         Ik/BmF9COrB/NRlYOqmzp/7fA1vQziF1Q9v/ghFytUFOjWP5ES6Zs/ExZIN3SBljspvu
         Xw3zQ4pkvXuwEYB5sJpPzhZ5Jgfgqb98GbbZACWaInbCjE2vnbzHuPcF1EI0RlRUGReJ
         v/Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045291; x=1798650091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sBs8kME2s2Wd7nFiGIKvREilSezoxGIDF2NLXT3YWFs=;
        b=ovX+Jeclqog8g5aDq8/FH4qwo2SxttNentfuSH2V+9Fm3pHO9x1xixVOyYN10tIxpi
         Jtrt/BJKGeXmiubVdtV62FQmatKQeoUaDewOTcd37X+Z0dJXW5A7pGPjWSUaycNw35DP
         C682GhzsclMKCn5JM20SDO3n+H/1qa8AYjPm/PEzcE4vSU9lOFQFWZ4Ul3xHq9FEUnCe
         SMN5oQvK8+NExEYEsoFNvaTaMPCWgFSlTRiKCCCCthK9ZDAXCD5oWUPDrpNh49HuPcmV
         W3ZYQxPoDoJZgDu1KnbzfsmJEHbpJDYgTTFqoNekZcTNdp8x1lBbqb+6G/qQlHBe66sW
         xo6A==
X-Gm-Message-State: AB4q+uEOnQPXyCHEG0rhv1uoA7mNqmNoWWVZYBKuTVCX1/QJ9iievKv3
	IwW7YE8Wq4C/KwuhVaGWA6QkxhNKAluZ+avVLTOY/3YiMMxpADFE2FEs
X-Gm-Gg: AZFdTZfdsew7AoXWOfm9YV9O/EK05R+rH+zsleEw0qOkOl0xws/lRblM2jM90zk3sHw
	p+0KTfyicvb1az5cAV5H6lwdxpvJBI3Z5KYmAw5A5tKImIWxPS3LINQjPA8tYsZdgie43W262JX
	lmiVicTpI8es2vZg/cpYSjK0HKJBTcr1pqR1Q8IV/a63oEpn3GLpeunEFaFFN3uVRTQg1rMTYAm
	KbaM38/6ZPlwIU9BzvJQk9ueCI9YkuiAeOdPVpSisPzoNyF7OsO0sTX2uabILC6wu+d/Oiwj1K9
	2mHHDx+JljqbwM07dykEjAyd+sLXG5jGTY2C2Rc3we43jHbWjhlDAnvPVOdcF+7lpNTGk3jvI2C
	lsCyr9KuiZAaJeU+2X+6dk6hcn1NGGyeheR05hRDt3hVDh2TIu0GxYV60r3H/8zJWLwmCQdFSQf
	oqXMiTBPZg+a0PES+dp3pTcMTNwWsn7+SNaQ8gcBZEYh6VVvL+pw8TWNU8K661LU3rtkZdsZ3Bh
	mRtQk0CaYQvz88ul2A8SjBoAHI6W9mz5LfuD9KnBtRv2IuynNlKijmoAYFN2OPLTkwNZOTEJQDP
	SqqZPmB9TtuLDYab9HnaeXTgj8c09iW1XlBTizlFho/6VxJL2tI4iE8fhdLgPqyXJTEzfrFNlin
	oYbwundOFHI/El+v4RzbSDvCB4FhltHM0mAwR
X-Received: by 2002:a05:7300:f691:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38b278cf5bemr9031753eec.9.1798045290833;
        Wed, 23 Dec 2026 09:01:30 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm41661665c88.15.2026.12.23.09.01.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:30 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: check attribute header length before reading length
Date: Thu, 24 Dec 2026 01:01:26 +0800
Message-ID: <20261223170126.73790-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

do_next_attr_loop() only verifies that four bytes remain before reading
a->type, then unconditionally reads a->length at offset 4.  A malformed
attribute record with only four bytes left before bytes_in_use reaches
past the end of the resident MFT record and triggers a slab-out-of-bounds
read in ntfs_attr_lookup().

Require the full fixed attribute header (type and length) before reading
a->length, while keeping the existing early AT_END handling.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/attrib.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ab27cc..97840cc 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -1469,6 +1469,9 @@ do_next_attr_loop:
 		if (mft_free_len >= sizeof(a->type) && a->type == AT_END)
 			continue;
 
+		if (mft_free_len < sizeof(a->type) + sizeof(a->length))
+			break;
+
 		attr_len = le32_to_cpu(a->length);
 		if (!attr_len ||
 		    attr_len < offsetof(struct attr_record, data.resident.reserved) +
-- 
2.50.1 (Apple Git-155)

