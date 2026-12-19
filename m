Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709081;
	b=0TH8edrZFam0/TMYCbTISWySwbLpZf2h3vCmN0VGrnWcrRfaNKCexYa6vb8Z3WuMlBnr
	 xXPDiiBSkr24I8Slrd/v6eMCtf+a6ABG6kvTfUlauVqQClYiqJZz5ho72U5hYFZKGMjlT
	 SUr0slYjre7BN5oCpn1i+75wPCOps1iTmbl17b/nrDefYV8LIr6Ufh/lCW45ANfeqUJPB
	 wTxXUlbo15yuZKpEl0sfff3mocDxgXGyuAqwV6V9WjzWz5O4Dc9onKtJELkM/unHNASCY
	 TRVfrYFjIcMpXHqqvLaiDX4wBaN1jMNKZkICK3Ykhm67RXoBUY4tWhG6JJqJF/sx3tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yx3j7cL1qgndruJxaCRcVX2k9SX6rS9keiRW0QmNqJI=;
	b=odLdQ1ZEhE0VM8sqJnXFNH6Kk1wtOV80jg6lU7UTeVNNYWDZw8Q7B0oBR6UhLovQWZMj
	 ABvpdOTM9AaHlBagwEaHxA21oAYGdnNzPE95ABp5koOJ/e72L5cq5RcM9kaosB91GmXSH
	 tyPGZ14IRlzDN+GnAm7FdgC0ak/UcdwJRex1KNU3ZQh2TI3m/qrgHie1Ie7uZFtM6qJJf
	 43zpo+KvIXUYBmApBYktizGZwMpUsoCBiNnalbXx0TiOkDnl3cKDbgc3HVVVUfG3xfmUD
	 eAKR7UtQiMOpTpUnwJjMfRktOK/Yfl9PKZgyV9MTb/+vBPbBs4XzuhOY/Nchhi5oioA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GyQu/lqP";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F41C606A32F
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 19:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F41C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyQu/lqP
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f45de3b78eso6638395ad.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 11:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797709081; x=1798313881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yx3j7cL1qgndruJxaCRcVX2k9SX6rS9keiRW0QmNqJI=;
        b=GyQu/lqPIkzdoFXtMdvIEPVzYV7iemY2H3Vf0S3vZQBmtV4c7vWGcgPm3x4gDOo5dD
         cUO7o72s63ZW6vbkaF7i2YTcmTxMl7i+CLyrPeqQGlJEWUZhIk3ba0LstLZ9cSLDzAiU
         n7OTY9w1MnkIIpBM0CHhNbyIiMHMYyD0W5VPTHdJJo50NyNqm1pS7zl+z2Qav1/NO/YU
         pYCrKqzjGf0vydfeBxt1zl7e2fGn7zOzxAi4VSXHa2V58GpCAXTbhhMI4X4XrSAoAwuz
         m/DLtBy9ORuagd37IpkCHman90Ga1na/7yOq8cWlWp7C3YpPD5lEzwlJr8Mah+W+rnKs
         CosQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709081; x=1798313881;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yx3j7cL1qgndruJxaCRcVX2k9SX6rS9keiRW0QmNqJI=;
        b=zB/FZLIWB9umVU103E4pYhmulsRZcrVL4vwu/99q8ZBxQRVk0v7zII4f+XmeuvwudO
         KZ8GBZ6eCIXjz97Hs6C35VcFp2L90OUdIVg5p6tLmp4skg/BkQQ2kgANpjVAJOuWXQ5V
         xuk70EMv7cTZ1I1R2ER6tHMilXbketm9w/0S8Szu14KegCuOIxR1VbivgyE/PJQ0RICD
         P1v+V43wUHvGS1UJXDAOyXHggleHkRKCc7v7hxJm5ApZW/AOUxh1qowSqZ7CLPL1nVoK
         hx8LIp3Il2QWFtcW9680N5wF66eoAA7e+XxZ7h6bhhSKG55Ph+MdI5ntWTJCdNF4oJnN
         kKBA==
X-Forwarded-Encrypted: i=1; AL+hErGO3fsqib3OnRU66U8iT92eLNkBQbMf04lRg7P8QVSZFWsajKLgPCXjHhsR+l/SUn1njUXwL5g/jTfLMXM8@vger.kernel.org
X-Gm-Message-State: AB4q+uFYJqMA6dpx+XMov40uSdlAR8fW/0zzD6J0qd1Lob4JaDbHlDOk
	upDVglT4lUbPxck0FeybdYrZ4MJiydN8aCeRmU2bADD1PAtyXZ5gjz8c1IOohRc87bed8A==
X-Gm-Gg: AZFdTZe3Bvs4gDB+cIGKmhCfmNeFGZJ2k/GBmdVV0INBkhh28Pr2D+AO/t6Zwom6dTL
	jrqwrGOO44IDpYflM1pPQuIVPuqmfsbxl5tPZ7oWHaecWOTFKrAF1BRFASbdSDTyxlcEr1nt7Bb
	AD90RAa8FrjYriUIAyDRuf6yH2kS8X+5wV80L54ynKke0pQx6fXF/Lc1MANT2a3jBnlloG4oFF8
	qYO7f6ehNSoVvLkrmTbafVsF3V3pioNnWpgo6swQczuxvcjcQALKaKVueZ3sTIutZCxKJxIDu3k
	0fDjlWRfzKSekrMeXzXCqxSz43VTD6YMgL9bVfSeqBgI0FkoK2kwEw7Juj33iokJPpespTLYfUr
	Oi1JCEEBYQdNNpdhUjQ3vLL3sQY6m/+J1n9d9rQ15MxZ+SEmvL1fHeaq09FFqAgoegcT0uI/1bb
	USRbW7R4kK2japJ0J3kiPq2wo9WHqvLGDmjrlfTGU1XL4DndQgTQZaycIezsLl7/OAx2lMs4i9N
	qiOZoyR8z2Ba8nJ9KOL8VGkZdos0+/phxx88NFutW09UqtXh89aInj0p6lZXUABbjmxgRqMj0zJ
	qExpABMGqm7ws0QLwJtC3kLD8PNa+shKw0vdCTO0nocDN5A/SA==
X-Received: by 2002:a17:903:3503:b0:2e9:6468:2005 with SMTP id d9443c01a7336-2f58ccdc8d5mr34183955ad.2.1797709080474;
        Sat, 19 Dec 2026 11:38:00 -0800 (PST)
Received: from pohao-GE62-6QD ([211.76.56.141])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dc6bsm15136645ad.10.2026.12.19.11.37.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:38:00 -0800 (PST)
From: Phineas Su <pohaotw@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	Phineas Su <pohaotw@gmail.com>
Subject: [PATCH] fs: queue delayed_fput_work on system_dfl_wq
Date: Sun, 20 Dec 2026 03:37:54 +0800
Message-ID: <20261219193754.16095-1-pohaotw@gmail.com>
X-Mailer: git-send-email 2.53.0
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

__fput_deferred() queues delayed_fput_work with schedule_delayed_work(),
i.e. on the per-CPU system_percpu_wq. delayed_fput() then runs __fput()
for every file on the global delayed_fput_list in one go, which can take
long enough for the workqueue CPU hog detection
(CONFIG_WQ_CPU_INTENSIVE_REPORT=y) to complain repeatedly:

  workqueue: delayed_fput hogged CPU for >10000us 4 times, consider
  switching to WQ_UNBOUND

Per-CPU workqueues are concurrency managed: a work item that keeps the
CPU busy delays the other work items of that CPU's pool until it is
flagged as CPU intensive (after wq_cpu_intensive_thresh_us, 10ms by
default). delayed_fput_list is a global llist and delayed_fput() has no
need to run on a particular CPU, so queue the work on the unbound
system_dfl_wq instead, as the warning suggests.

flush_delayed_fput() uses flush_delayed_work(), which does not depend on
the workqueue the work was queued on.

This problem was found, and the change drafted, with the help of an AI
coding assistant (Google Antigravity) while auditing the boot log of the
affected machine.

Signed-off-by: Phineas Su <pohaotw@gmail.com>
---

Notes:
    Testing: Built and boot-tested on MSI GE62 6QD (v7.4-rc5 d14d00a5fea1,
    7.4.0-rc5-test-vfs+). Verified via the workqueue:workqueue_queue_work
    tracepoint that delayed_fput switched from "workqueue=events"
    (system_percpu_wq) to "workqueue=events_unbound req_cpu=8192 cpu=-1"
    (system_dfl_wq), with zero "delayed_fput hogged CPU" warnings in dmesg.

 fs/file_table.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/file_table.c b/fs/file_table.c
index 666104f6e..1125a23b2 100644
--- a/fs/file_table.c
+++ b/fs/file_table.c
@@ -581,7 +581,7 @@ static void __fput_deferred(struct file *file)
 	}
 
 	if (llist_add(&file->f_llist, &delayed_fput_list))
-		schedule_delayed_work(&delayed_fput_work, 1);
+		queue_delayed_work(system_dfl_wq, &delayed_fput_work, 1);
 }
 
 void fput(struct file *file)

base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.53.0

