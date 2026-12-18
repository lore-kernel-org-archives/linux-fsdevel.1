Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.148.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631749;
	b=MQaKTqD1lhcIhyfX2DVEioIe4dvblVoHIP+2RqyoSFyEz5wM8MWDCe5u5W9wKTYYJn4k
	 aJ4EMbZmmtoQt848xPEe6CE6LEqH796CUeNj1xBogE/KYBju5eNSGwtPKTTxDKNdueL4T
	 t+CQYF9XPHfUNlGAdwLweCbvme/HtNegFPPTKrsmyMc5/gH8ZJ+WZ/vFgWeqX3KPyOBhH
	 uzxbEE18yQCcmfCWQfXFgYBDz52JqBsY+rlh04GaQMrPhM35nvFx11t69ox0+LzC4vonR
	 cB6MaKlsrUBTwPOQ10L5MD0JwjKQvpei5GJUjM4UX5fktfc1LW07qAAGshuXHhrDDVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=UWaLr5drneSoUu69lTJXWUz3p6BS/Nppmz7rjOFP+9k=;
	b=XOtspPPPoCW8SKAZAiY1LdrGNDjb9F8bkgFahMUqrtKIrkJLtrI0M9sDlNpmsbfZlJO0
	 5BK63FxMqPE7MjIWGkH0ng/n6onYt/X++fWvJOHizJTd2+M+5FCnJDQbASeL24/VLsu/C
	 wUNVzu4AolwwQMH3vpAOb7fwX788CDnblO2UGa9njWZC/6kMQgn2BxXcqU/vPjHhmBzTt
	 +tHQBAkTLBEu8hFSve/DEehmA9KH2QjnFmI5Bnqv2F1riLq0sXkwEO45fOu+NjPlv7DKO
	 54QO9cXqrNUT7LQoi60Rk8E6jEMY340Sq7+N4QXM29/xIxb9Il59XQlB9NknDV48xEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=coreweave.com;
	spf=pass smtp.mailfrom=coreweave.com;
	dkim=pass header.d=coreweave.com header.i=@coreweave.com header.a=rsa-sha256 header.s=pps05102023 header.b="O2EH9ZO/";
	dkim=pass header.d=coreweave.com header.i=@coreweave.com header.a=rsa-sha256 header.s=google header.b=S6l33mCv;
	arc=none smtp.remote-ip=148.163.148.122
Received: from mx0a-0072dd01.pphosted.com (mx0a-0072dd01.pphosted.com [148.163.148.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98384606A337
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 22:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98384606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=coreweave.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=coreweave.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=coreweave.com header.i=@coreweave.com header.a=rsa-sha256 header.s=pps05102023 header.b=O2EH9ZO/;
	dkim=pass (2048-bit key) header.d=coreweave.com header.i=@coreweave.com header.a=rsa-sha256 header.s=google header.b=S6l33mCv
Received: from pps.filterd (m0355329.ppops.net [127.0.0.1])
	by mx0a-0072dd01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BILiJUQ2589119
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 17:09:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreweave.com;
	 h=cc:content-transfer-encoding:date:from:message-id
	:mime-version:subject:to; s=pps05102023; bh=UWaLr5drneSoUu69lTJX
	WUz3p6BS/Nppmz7rjOFP+9k=; b=O2EH9ZO/kaZWwOElACUoHZYJv1fg4mqXPDWk
	RCnuVrRxEVMd9jVHTuTMhliT9hgQwyuipgHqt5hZMEWBzEmdpVsI/7ZlJWoA2ZWv
	9F/G6i8QOrs9JBp2CM+g2SuGH3nIolASVMS9dwTjw62D8xsjYQl2u5R2LPnrbNIx
	aw2Bi+xDE7gZx9lLWoRpqCvpRgRQfGieXYRApCubU+ZpFGCi6IKJP3UGYCpmkm81
	8PtHXUEyDd+iVqr0EubvXHTPmDq+N5tmB1mWjRoA0CoA0eoLQW8Lt8oSu9hsACa7
	SpQr0fo7yzKgjG6Y279pGOp7Qqlj1V+cD+WLovNG+s1bQbetBQ==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0072dd01.pphosted.com (PPS) with ESMTPS id 4jnah5187p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 17:09:00 -0500 (EST)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-68039e1fcceso1567484d50.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 14:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=coreweave.com; s=google; t=1797631740; x=1798236540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWaLr5drneSoUu69lTJXWUz3p6BS/Nppmz7rjOFP+9k=;
        b=S6l33mCv7IPomnWTKyClnCTQ1+J2hWnu3AuNm516RzeQP5HWbADXkeahwI7H8GzGLw
         8ariE1k2/E3FhWZhN2OvxQOw7JS6/oMhFvjz68rVmxN+5/v9gHySVSQs1qUY+4SOVZ91
         YR3OxHaN3oLzQffzgtrPy9Lb0sIKN+YEx96jFebsJv56QMhx/5VfgfnF2IrG+/1XEXvn
         hfZh3JSXJ0vk6NQQw89hOo+CLn7bqrG67BTp1UWeUyiYjEPibFT0cBrrzhdeZur6JHGl
         VRIbUyei0K6SWT12leLqGmERZk/JPFY4H7wCYMVHFxi2nUfIv5aRbnxEwen7Fw2KaARR
         zUKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797631740; x=1798236540;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWaLr5drneSoUu69lTJXWUz3p6BS/Nppmz7rjOFP+9k=;
        b=zpoN6uSCv+j5cBeqh/hfHtm32hiQpTSvluztlqRR7zcRCbpxrJik300GL4bzAxlWsS
         RYZYjgJHFgj5BNICfxQYGUng1gKgF+e3aRsYnB4+/Ifpfa96RvE8oKNgqfjYFAUhI9+b
         /o1fOY9rlaDH+Hd91oIua7HxVNgqMfSuXYQtCDPAYQfG3asJGPiYIl/XPCLk6zz7KQsl
         qzvYQTn4/vGlEyI95eO23LjzhNbAArHHGbL+v0/tDGQ6At6h+zvgs0WKnAZKNO9B+xUu
         D4IfAjkOBmMqnGVRjoHHw8tc60qZBQXT7IjasAMU1gIsgGcJnKbITV9KSN/NIftEgndP
         9pVg==
X-Forwarded-Encrypted: i=1; AL+hErE8S959KhV171X4Uwdg4CD87c2lO/C+jepl0/IF8Xfu4QOfLCXxv9NgtZa/btopFYItPlyUNH/ww3WLbYaY@vger.kernel.org
X-Gm-Message-State: AB4q+uEOBVzrf0+kB61l/TN6G8fzIYqu9Hzha6RmFsoRJCopEOZTzNak
	/k0jyKP4C/c1mc7oFq3WONyZ4KVRVqoNID73aSyaFuNWf6C0/yoJiFNaKVCzVoAHs3I4dNIUTXO
	kUlnaEoBGH1AL9fLUgLzCsnjhe3SxWgdhFuv5AuvxmzsXtt47Ru4DvYa2nlMv3WlODoSu
X-Gm-Gg: AZFdTZcPa8BDKZRLQbt9UWf7VNYwsj62mlWoOnMibY67CO5XEMhcXo9M04VeInG9Igk
	A9FBj7Udv6m/9nWwGhGyz7++jDWJ60CyIN84XdoU9VjTCRoJahL5BLUgm4d4gpXn3DQ2dncd1sJ
	tAvLPCoM9WhEUBStrUOnfDtA15dlo+EBxKL3ygnQt38pF2eqO0+mXogfRLD7sKnc+6n2KtR5bA5
	c3iV4sKBLoTyLG2zJI92dcPZVrtYxLlkWQU4LTZZ2ESjAPf6x16sfoWBnRjht+NRv7el5AXUqIL
	Q9UTiT2z9Yp/d4wMY31CzgUkSF9QTn9jgfLhXzfswsbvBfzdtXFn60ZNiM53OPKTl1GYvMNSjZk
	pyVs4YMv2xLYzxHjmkENcfbszdJleLaQGcVVhVWwPpdvSuNxjYAzm/HVKBRE2WAwBN7sJ2qRVjG
	XPs6evHOWS1VWHBc1pth0s0UBg/+TH6diQD56F
X-Received: by 2002:a05:690e:812:10b0:680:3b00:ba99 with SMTP id 956f58d0204a3-681d2a4edafmr332452d50.48.1797631739997;
        Fri, 18 Dec 2026 14:08:59 -0800 (PST)
X-Received: by 2002:a05:690e:812:10b0:680:3b00:ba99 with SMTP id 956f58d0204a3-681d2a4edafmr332436d50.48.1797631739429;
        Fri, 18 Dec 2026 14:08:59 -0800 (PST)
Received: from CW-HWDT69VRF6-L.attlocal.net ([2600:1700:6476:1430:140f:67a3:2863:def3])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680953823bfsm4959490d50.13.2026.12.18.14.08.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 14:08:59 -0800 (PST)
From: Viacheslav Dubeyko <vdubeyko@coreweave.com>
To: cgroups@vger.kernel.org
Cc: linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
        linux-kernel@vger.kernel.org, slava@dubeyko.com,
        sdimitropoulos@coreweave.com, bly@coreweave.com,
        Viacheslav Dubeyko <vdubeyko@coreweave.com>,
        Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
        Roman Gushchin <roman.gushchin@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Muchun Song <muchun.song@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Matthew Wilcox (Oracle)" <willy@infradead.org>,
        Jan Kara <jack@suse.cz>
Subject: [PATCH] mm/page-writeback: flush memcg stats before throttling on them
Date: Fri, 18 Dec 2026 14:08:42 -0800
Message-ID: <20261218220842.97513-1-vdubeyko@coreweave.com>
X-Mailer: git-send-email 2.55.0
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
X-Authority-Analysis: v=2.4 cv=Hp3jiETS c=1 sm=1 tr=0 ts=6b25aefc cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=l-fz8MELSNkA:10 a=VkNPw1HP01LnGYTKEx00:22 a=ahbaqjHlhroLXWnmo6YI:22
 a=IaAOgUANRG-zq2CM20li:22 a=59x7OiLhAAAA:8 a=ufHFDILaAAAA:8 a=VwQbUJbxAAAA:8
 a=Z4Rwk6OoAAAA:8 a=JfrnYn6hAAAA:8 a=37rDS-QxAAAA:8 a=TY8PyRA50TKpnKXcblYA:9
 a=yHXA93iunegOHmWoMUFd:22 a=r0nIxo0k5eNsyZar2h_5:22 a=ZmIg1sZ3JBWsdXgziEIF:22
 a=HkZW87K1Qel5hWWM3VKY:22 a=1CNFftbPRP8L7MoqJWF3:22 a=k1Nq6YrhK2t884LQW06G:22
X-Proofpoint-GUID: IASQqWn4Ao-4OBeRdF92EKUEhryS5ysM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfX5yiRK+jUsGbJ
 9xDQNWvRWSyA/WEp/g/ghn/FrMI3wW0uyRVh3ydzv/0Tx+0f1/sp9mf3GO/lxq8dEjO/Ema0NuF
 p1qImtfql+2r93wHsxfprEr0LUtY1gnmVMz2TEP2OwOo9SAIDETGiarFa/SMTCCwRH8sk4Qj2QS
 E0c7BJOFUnH+74gp6RWWeP2FjQpBE511QUS+H9+SICMbw/ZNt/8UAzPWXqUfrGe+pRxJaoKmIWl
 +UxlKxSbaJpTuplnwolHCyhXVP79/1S0ABebbT6U6WdPHrxsW0ZiABIvDazcbjD70pGInS/96uB
 aWTQxfdP9AFuLqA9JV+vFasBpNt9iQo+jfGfYY6o8b7wbmA4fzdnPVA2lHszzj6Jn3UVYSJEDMm
 bNRlnEs9N/7F106mcsIXmb0LIGUWur8p079LW7gmom7sCdBMRSHb54s2iTi5utPpjVW4c12eTli
 wQWGKBCsZUku6+ZrMWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfX+1Wid961Ng9g
 xTvR1EhHmWHMT7UZeCLit1EIrHFgiPG++8eZWt55kjY2LuiQm1YnD8XlAIBZe2MicP2MDkGVHBc
 yd+MjyC4YT4m2P3aRR4RGyUOJm+MoiEuY7q3O8nSzwSS2v16Zd+T
X-Proofpoint-ORIG-GUID: IASQqWn4Ao-4OBeRdF92EKUEhryS5ysM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01

Since commit d9b3ce8769e3 ("mm: writeback: ratelimit stat flush from
mem_cgroup_wb_stats"), balance_dirty_pages() sees a memcg's dirty and
writeback counts as of the last periodic rstat flush:
mem_cgroup_flush_stats_ratelimited() flushes only when the flusher,
which runs every two seconds, is a full period late. That commit
accepted that "the dirty throttling might be decided on stale memcg
stats".

The stale stats can stall a writer for up to two seconds. A task
dirtying pages quickly in a memcg overshoots the memcg domain's limit,
because it runs free on the old counts. If the periodic flush lands at
that peak, the domain reads above its hard limit until the next flush,
even after writeback has cleaned the pages. task_ratelimit is then zero,
and the task sleeps max_pause at a time, making almost no progress.

Reproducer: an 8-CPU, 16 GiB VM, XFS on a brd RAM disk, and a 512 MiB
memcg (cgroup writeback in effect):

  systemd-run --wait -p MemoryMax=512M -p MemorySwapMax=0 \
    fio --name=w --filename=/mnt/xfs/f --size=2g --rw=write --bs=1m \
        --ioengine=psync --end_fsync=1

1 run in 20 drops from about 11 GB/s to 0.94 GB/s. During the stall the
balance_dirty_pages tracepoint shows the memcg domain (cgroup_ino set,
limit=25544 pages) with dirty frozen at 117956 pages for two seconds,
while wb_dirty is 0 to 37 pages. The task pauses about 230 times, with
task_ratelimit=0 and pause=4.

Before the first sleep on the memcg domain in a balance_dirty_pages()
call, flush the memcg's stats and evaluate the limits again. The free
run and the short-pause paths, which are what that commit made cheap,
keep the ratelimited read. mem_cgroup_flush_stats() also skips the
flush unless enough updates are pending, so a task that really is over
its memcg's limit pays at most one cheap flush per call before sleeping.

Results with the reproducer above. In 20 single-writer runs, before
the fix one run stalled for two seconds (0.94 GB/s); the others ran at
8.2-11.9 GB/s. After it, no run stalls. Three still pause once for
200 ms (5.1-5.5 GB/s), where the freshly flushed stats show the memcg
really over its limit; the others ran at 9.5-13.5 GB/s.

Eight writers doing 4 KiB random writes to the same 2 GiB file for 15
seconds (fio --rw=randwrite --bs=4k --numjobs=8 --end_fsync=1), 5 runs,
median [min-max]:

  before  237K [214K-284K] IOPS
  after   363K [350K-390K] IOPS

Flushing whenever the memcg domain was over its free run ceiling, before
deciding whether to sleep, also removed the stalls. But it cost about 4%
in the single-writer case, so the flush is limited to the sleeping path.

Fixes: d9b3ce8769e3 ("mm: writeback: ratelimit stat flush from mem_cgroup_wb_stats")
Signed-off-by: Viacheslav Dubeyko <vdubeyko@coreweave.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>
Cc: Jan Kara <jack@suse.cz>
Cc: cgroups@vger.kernel.org
Cc: linux-mm@kvack.org
Cc: linux-fsdevel@vger.kernel.org
---
 include/linux/memcontrol.h |  5 +++++
 mm/memcontrol.c            | 13 +++++++++++++
 mm/page-writeback.c        | 15 +++++++++++++++
 3 files changed, 33 insertions(+)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 69e1bcc67c58..6dc5177bfeba 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1620,6 +1620,7 @@ struct wb_domain *mem_cgroup_wb_domain(struct bdi_writeback *wb);
 void mem_cgroup_wb_stats(struct bdi_writeback *wb, unsigned long *pfilepages,
 			 unsigned long *pheadroom, unsigned long *pdirty,
 			 unsigned long *pwriteback);
+void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb);
 
 void mem_cgroup_track_foreign_dirty_slowpath(struct folio *folio,
 					     struct bdi_writeback *wb);
@@ -1659,6 +1660,10 @@ static inline void mem_cgroup_wb_stats(struct bdi_writeback *wb,
 {
 }
 
+static inline void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb)
+{
+}
+
 static inline void mem_cgroup_track_foreign_dirty(struct folio *folio,
 						  struct bdi_writeback *wb)
 {
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index ec5acc3f8303..b91ac32fafc9 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3917,6 +3917,19 @@ void mem_cgroup_wb_stats(struct bdi_writeback *wb, unsigned long *pfilepages,
 	}
 }
 
+/**
+ * mem_cgroup_wb_flush_stats - bring @wb's memcg stats up to date
+ * @wb: bdi_writeback in question
+ *
+ * mem_cgroup_wb_stats() reads stats that only the periodic flusher keeps
+ * fresh, so they may lag by up to two flush periods. Flush them before a
+ * decision that should not rest on stale numbers.
+ */
+void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb)
+{
+	mem_cgroup_flush_stats(mem_cgroup_from_css(wb->memcg_css));
+}
+
 /*
  * Foreign dirty flushing
  *
diff --git a/mm/page-writeback.c b/mm/page-writeback.c
index 0694ec4098f6..0b9fa2ed911c 100644
--- a/mm/page-writeback.c
+++ b/mm/page-writeback.c
@@ -1809,6 +1809,7 @@ static int balance_dirty_pages(struct bdi_writeback *wb,
 	unsigned long dirty_ratelimit;
 	struct backing_dev_info *bdi = wb->bdi;
 	bool strictlimit = bdi->capabilities & BDI_CAP_STRICTLIMIT;
+	bool memcg_flushed = false;
 	unsigned long start_time = jiffies;
 	int ret = 0;
 
@@ -1948,6 +1949,20 @@ static int balance_dirty_pages(struct bdi_writeback *wb,
 		}
 
 pause:
+		/*
+		 * The memcg stats come from a ratelimited flush and can be
+		 * two flush periods old. Pages that writeback cleaned long
+		 * ago may still count as dirty and pause the task at a zero
+		 * ratelimit until the next periodic flush. Before the first
+		 * sleep on the memcg domain, flush and look again; the task is
+		 * about to sleep anyway.
+		 */
+		if (sdtc == mdtc && !memcg_flushed) {
+			mem_cgroup_wb_flush_stats(wb);
+			memcg_flushed = true;
+			continue;
+		}
+
 		trace_balance_dirty_pages(wb,
 					  sdtc,
 					  dirty_ratelimit,
-- 
2.55.0

