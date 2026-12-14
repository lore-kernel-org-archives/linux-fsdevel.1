Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236566;
	b=c5K/rNlZ3L6tzm+eonUIK6/CYmE31mAa+uiw8X6/bVuO5zu7ukZzCOjgVVLSSgO7uFcB
	 zd6WvT7azY+uKzrtj1N4UXD06Bi/GhiBfbQfgMX1WrvmvYwsyc7dAYkQeVdRHLKCoYq5Q
	 Ru6GOXwImnCJn07XvQFnFd34SXvtGwIV+1QCyfKMKBTEhSb2JBZuUesk40SrSbwPeu6Fb
	 yXqX3fWBOBPZuAAtxGlVWTADQ5PstQpr/+PfbSoC03OaqOKTuz4VMYv2B+e2IBKVsE0h4
	 k0MkBI7RR/1dKv7TYNyBelZoTZ68rZHD7KZMmx4hxce5+wYuDr17RzrbAABJqmyr25Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236566;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9UTmzOp/1A1QjmYpbQJD22WlHFwoQ9aS6vePG2QY7bQ=;
	b=RdK+u2jPofza8uGmMO2TYmX4EQsIzbkb/kdGYl7JdLS+rew1zzRrhiZQda3/KJCfp25C
	 lflcj6mqUHKToavf9Vt6nafB1EKbmdH5Ztn2GGE6z8SGbk1GqGXaaViw8g8Qv5E3SExkk
	 yglu3NO0f5/skVtv+L5VP1WPbML2Yk7hiBEpRSFQOG8POtNLd+EQhMDzT0lHvsme+f9Hz
	 nU940TC7a9MyAmKtFSflbBfH2Df5eN7zV/FRy2gUQwLoTPWGSVQUwHpDhs3EsUil4s/Z5
	 ptpy3gzftshF3JYqcEMscAFXfungfhtNkRhHHtKZq6FN3qpmBhqKqs2/EYYCJm4tk7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=q0zowJ8r;
	arc=none smtp.remote-ip=115.124.28.73
Received: from out28-73.mail.aliyun.com (out28-73.mail.aliyun.com [115.124.28.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B565E606A6B6;
	Mon, 14 Dec 2026 08:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B565E606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=q0zowJ8r
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236557; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=9UTmzOp/1A1QjmYpbQJD22WlHFwoQ9aS6vePG2QY7bQ=;
	b=q0zowJ8rOBdch0G+HOMkssFlfHIP5y4g8Ck5ZGqAVwS+08P0Nhil2et4EYtLOLWOQnaRDzzjPvl4W5mAK3rcGrV31ZtwmFOMZB3tUxI7P6UgRExyI14d1t2N4h1TGT7VfDwqvdmx/7I7izIH/KVx70MQfeONSoF/c5osdOa2/dY=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07440437|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0117834-0.00409601-0.984121;FP=16814250834382079583|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kNQmeE6_1797236556;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNQmeE6_1797236556 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:36 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	kexec@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] fs/proc/vmcore: refresh elfcorebuf pointers after realloc
Date: Mon, 14 Dec 2026 16:22:36 +0800
Message-ID: <20261214082236.52823-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101649.1859747-1-zhugl3@xiaopeng.com>
References: <20261211101649.1859747-1-zhugl3@xiaopeng.com>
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

From: Liu Chao <liuc63@xiaopeng.com>

vmcore_add_device_ram_elf64() caches the ELF header and the first program
header in local variables before resizing the buffer.
vmcore_realloc_elfcore_buffer_elf64() may then free the old buffer and
allocate a new one, which happens whenever the rounded up size crosses a
page order boundary. Both cached pointers still refer to the freed buffer
and are dereferenced afterwards: e_phnum is read from the header to locate
the new entries and the program header pointer is written with the PT_LOAD
data of every device RAM range, so the new entries end up in freed memory.

Recompute both pointers from the current elfcorebuf once the reallocation
succeeded. The header contents are copied over by the reallocation, so
e_phnum is still valid, and the new size was calculated while the old
buffer was still alive.

Fixes: 7ad4d1f6e6ef ("fs/proc/vmcore: introduce PROC_VMCORE_DEVICE_RAM to detect device RAM ranges in 2nd kernel")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 fs/proc/vmcore.c | 3 +++
 1 file changed, 3 insertions(+)

Resent to the addresses listed in the current MAINTAINERS entry, as
the previous copy sent to bhe@redhat.com was not delivered.  No change to
the code.

Compiled in an x86-64 allmodconfig build (zero warnings).  Requires a kdump kernel with device RAM ranges; not exercised at runtime.

diff --git a/fs/proc/vmcore.c b/fs/proc/vmcore.c
index 1fe70c4ec..68638f533 100644
--- a/fs/proc/vmcore.c
+++ b/fs/proc/vmcore.c
@@ -1623,6 +1623,9 @@ static int vmcore_add_device_ram_elf64(struct list_head *list, size_t count)
 	/* Modify our used elfcore buffer size to cover the new entries. */
 	elfcorebuf_sz = new_size;
 
+	ehdr = (void *)elfcorebuf;
+	phdr_start = (void *)(elfcorebuf + sizeof(*ehdr));
+
 	/* Fill the added PT_LOAD entries. */
 	phdr = phdr_start + ehdr->e_phnum;
 	list_for_each_entry(cur, list, list) {
-- 
2.43.0

