Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093738;
	b=qZSHj0yRmabt5Ia1SOrDmjCRsIRcx11jZ3yK5OwnO2qfeHIrtO8uHIQPEInY9IxIz2Rb
	 1ac3TOmpx7aJQfAIhaIvYrHdX16Irbp0ZoS8BxgvSanM8ONyKxFgXC7ztSHIHnH/qmK5b
	 SyO2QtoVRNQxtK2HOPzVG5XABJE6iOR/szTgVi+VAJizJhdrRGezhngwZDPmnAPuCgyCG
	 rwJLt23jatfRVOTA4RxOR0Kji3oZNZypkYaEwWc/gjA+iyDwMK5Rvllah1pxFTfMbpCwa
	 qFolput4tA8ROIxlARdXP1frNkdYaVbJqcjHXN0swP0PNP9uKwYQExWamN+JVznJLhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093738;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QYsFzSPZtaqnUGPHTDZWmX3u/emVEB+SCOHliGvqQnQ=;
	b=4RbpRv+3G+uqH3Asw1SsoRXq5KAKjujiL6aWGcK4hqSCQ0UuRc87GdOmI6uMvwYOFRV/
	 TGH1YsRwYvY+5lQ5rqy1z6rDrfwRef1wmGdSJ3GZYHHkN+V6KzpNkuVw+ODtO5WVQG71e
	 UvuD/gd0rEQ+d44Z+SYPCZqL/AJuedYIgyN94uxPHBZUA8P6/gsaPz2S0Mb6swCFsgoKr
	 xUDu1UjsNpm90Dt19qQiFGwJbUl+fEu09vZ6hR+8WZxkuEkhN6BjCpY1FJE073lLBGmt5
	 a5Xz/0FxBCo48JTcGG3Hs7pi1xZr/kQijwcf7Kf1wGXpYCzQT3/TAPaKk14ZL3myaTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78D9606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 06:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B78D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jvzSX02mRz1c04H
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 14:27:56 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 030984056D
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 14:28:53 +0800 (CST)
Received: from huawei.com (unknown [10.67.174.193])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgCnj5afuyxr_uU5CQ--.45053S2;
	Thu, 24 Dec 2026 14:28:52 +0800 (CST)
From: Luo Gengkun <luogengkun@huaweicloud.com>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Steve French <stfrench@microsoft.com>,
	David Howells <dhowells@redhat.com>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	Guo Shaohong <guoshaohong2@huawei.com>,
	Luo Gengkun <luogengkun@huaweicloud.com>
Subject: [PATCH] mm/filemap: Fix repeated folio access marking in filemap_splice_read
Date: Thu, 24 Dec 2026 07:00:38 +0000
Message-Id: <20261224070038.3514229-1-luogengkun@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:cCh0CgCnj5afuyxr_uU5CQ--.45053S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Aw48WrWDuFykXr1rJFWkZwb_yoW5Jr47pF
	W3Grn0kFn7XF1q9w4fZ3WxuF13C395JF15ZF1xXanxu3WDCwnY934F9a45Wa48tr1fAr1S
	vw4ftFyfW3W5Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9014x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628v
	n2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIda
	VFxhVjvjDU0xZFpf9x0JUd-B_UUUUU=
X-CM-SenderInfo: 5oxrwvpqjn3046kxt4xhlfz01xgou0bp/

A single sendfile() can promote cold file data to the active list on
the first pass.  Unlike filemap_read(), filemap_splice_read() calls
folio_mark_accessed() each time it encounters a folio, even when it
is just continuing where the previous splice read left off.

With 4 KiB pages, the default 16-slot pipe used by sendfile() holds
64 KiB.  Reading a 128 KiB folio therefore takes two trips through
filemap_splice_read().  On the classic LRU the first sets Referenced
and the second activates the folio, even though no byte was read
twice.

In commit 5ccc944dce3d ("filemap: Correct the conditions for marking
a folio as accessed"), Matthew Wilcox fixed the same problem in
filemap_read().

Follow filemap_read() and use pos_same_folio() to check whether the
first folio in the batch contains the last byte of the previous read.
If so, skip the access mark, even for a seek within that folio.
Keep marking subsequent folios and leave readahead updates unchanged.

In a test with a cold 8 MiB file, the fix kept all pages inactive
on the first sendfile() pass and preserved activation on the second.
The table shows changes in nr_active_file and nr_inactive_file from
the cold baseline, in base pages.

                              Before             After
                         active inactive    active inactive
  sendfile, first pass     1952       96         0     2048
  sendfile, second pass    2048        0      2048        0
  read, 64 KiB, first pass    0     2048         0     2048

Fixes: 07073eb01c5f ("splice: Add a func to do a splice from a buffered file without ITER_PIPE")
Reported-by: Guo Shaohong <guoshaohong2@huawei.com>
Co-developed-by: Guo Shaohong <guoshaohong2@huawei.com>
Signed-off-by: Guo Shaohong <guoshaohong2@huawei.com>
Signed-off-by: Luo Gengkun <luogengkun@huaweicloud.com>
---
 mm/filemap.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index fb2895bcb75d..5066d008aea8 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -3163,7 +3163,17 @@ ssize_t filemap_splice_read(struct file *in, loff_t *ppos,
 
 			if (folio_pos(folio) >= end_offset)
 				goto out;
-			folio_mark_accessed(folio);
+
+			/*
+			 * As in filemap_read(), avoid marking the first folio
+			 * again if the previous read ended in the same folio.
+			 */
+			if (i > 0 ||
+			    !pos_same_folio(*ppos,
+					    /* prev_pos is a lockless hint. */
+					    data_race(in->f_ra.prev_pos) - 1,
+					    folio))
+				folio_mark_accessed(folio);
 
 			/*
 			 * If users can be writing to this folio using arbitrary
-- 
2.34.1

