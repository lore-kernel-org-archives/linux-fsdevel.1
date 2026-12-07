Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606531;
	b=1z3yM263pFZvaPslSlgNVDkTcnbazqGr8mFH+3NayaFu5r+Da+bX6Tuj1wLUKmSRrqrM
	 Lyu26Nz/UT0TTTNr42IKfdEWyUlcKT2NrGN7G2uGGPwuVi4QMXLcirQIKaJcDyos1brGc
	 6gjbzUerCqFokReiK+oA4lWEaV5q90XnvTiYPCvB5rVpf/co3sgfl+jbjIvftJrO9oIwR
	 0cz8m9glNyYpfj9ugki9lwVPIvRNQx+yp9lU2bkwLjrgVzlz/PhDxec4rVxdUMyb9k1+Q
	 d7+JVhyNiSaMnpqsQWfMVy1LC1ezGa8fDfO3HGEzTow+rfkPiHqhSwblPOMhtdjKdeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606531;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KSYI16gbx8EiaTJyeD0pxjha1NeutjDZYOShj0SGnD8=;
	b=O3nICsILXgSB5tB2Hvg9MJ2b+7zMcsVp8prc6BuN3SMVxlwg6rTsKDLGZSWWQlXvqAEI
	 QQpuKy2as60nW4ux3vxgXpfR3PBq85X684k1rtvOxSsKmh1gUUCQXNZOvEHmDRpbEW5+A
	 AWvKCwOCEVWLxkTHRxmf9y8ae7UJA2uQlGv2tHMj8Qyl77EOiNyyPH32AazAh98Mwyrim
	 jfjlqEoEsM+96Kjui2tjrE1uTM7OAtB/M9DMLzKbHsBQf3k1v7OmvYVx8qpG8oTpwh1Ld
	 XyeM1NVjvNwOZBJwQNgr+/qhYDYvc5YvOdxohC4e2ka2+KMYISxEg+geEUuR04pO74Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=aH4BHLUN;
	arc=none smtp.remote-ip=203.205.221.231
Received: from out203-205-221-231.mail.qq.com (out203-205-221-231.mail.qq.com [203.205.221.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A77D606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 01:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A77D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=aH4BHLUN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796606506; bh=KSYI16gbx8EiaTJyeD0pxjha1NeutjDZYOShj0SGnD8=;
	h=From:To:Cc:Subject:Date;
	b=aH4BHLUN8skvWaKnFxF8JHhQsG7OkazAYwYcK39/RhCf8OhMBmhxVo9ZHxwJyVrrm
	 FZ+bydAhOVu7RcZyZf05zf9xyYHN8Zw95IxWrd+kUO1o9USpHa1MxYbJnKQXDWbE+V
	 ZPfHKjTqal9OZ6c6gqN6EVJm61+i638v18aGGl6s=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 56C294AD; Mon, 07 Dec 2026 09:21:44 +0800
X-QQ-mid: xmsmtpt1796606504tnyn2zlji
Message-ID: <tencent_D4C4B42648DD43A47D5802E41B9BDC70E909@qq.com>
X-QQ-XMAILINFO: M07Ulnfy3VHK3USlY4/MIBiFoSsf+0CnsST54c8OPikBRhP+PJRA+AFPiloD/f
	 ksnjRQEsr66udHrt1QFpUSp6Q2pNjClWdI678ycZu7jxnip+FZpcc9r1ysdA7nRSx3qvK8hrWdIh
	 haDXbTYbSOgaU/7Bi0BPKOodF9BMiSg4R6hwqmKkiCmJg0AAy4MPRiy46lvr7BKXwlfLdgLgzDVw
	 cKnuG46DSvkNqa4+OebpEmnYAOtiRHPEkQYtMdgZKhi+twqpW2H3c9VR3WmUMoHzuFEfuiYPdhkI
	 zpK7SrMvPPTdLERewVqdIlqNNnJV6GtbKcpz7LE/d08S/Aet9W+ia/90Tbfyq5421Ub6aKKs4JRF
	 znel7/cqh+wN2pe7QA6i43fsjZSPocEJaIdBePrJX5CKWmPOGgcev45P4AEgdQpFhs7MbX8jIcE3
	 yqljCTEMaatuk1hkUrQz481u4iP8ojprpOU+loLYdoqd7L7Ky30HyvuHe8hMJ3Su7OPJRIVsr1+Z
	 qWV125Tw/NX6vK2MiPTMYCJDB0D3vh0o/nZ6m+lUhOcOu2ShCArKgIZfnlXJA6vVQwqG1th7Wteh
	 cBIKIjd+a0sWvKuVGOGU0ABGqqlr3lqlAP1jHBF5sTdxbQBJXo/nwV8CE3jInVEHAk6FLD3BqKY3
	 CYPkhJZXTvG8zHaxS3x4F1USf1SVXjIah1DPV+76XRr0GrSDitWKcXu3nQKPUhnhNs1V0icD0ZTz
	 JrYYLZDI/j3Eqwh2qurPVBGLF/5O9gt48257YIKJXQqJdJNpyNMK4IrB2CtnOsjDWuFcBuXls7vl
	 AeqLCweNbpNo6OcKS9IVRhC1o8hTaor/lBHbXalFlcPaZSXxw61c2DFfOx2xq+G0H85E8LEs304K
	 U/vjFFifOOCdC5wSh+Ev57WPBIkMUNR0Coj5QWxiHO5KAg8hX8hLIxPtAHGUQKIF+ugBDG5TqmK2
	 XSbjDw0/DZL1Qic/GMn6iVqkWuh2xiickRzywUMpo0dh1UHZOE9I8DEdyBDlV+NeU84sbY3Hf29c
	 DDhaE6pb89t2P2VVsK0nIpjMWOWaxrWTuk0sfpLWdkAk3oYDCy
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Shuai Liu <847807867@qq.com>
To: Matthew Wilcox <willy@infradead.org>
Cc: linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	syzbot+cc64b6bdf649b54047e0@syzkaller.appspotmail.com,
	kernel test robot <yi1.lai@intel.com>
Subject: [PATCH v3] xarray: add READ_ONCE() in xas_find_chunk()
Date: Mon,  7 Dec 2026 09:21:43 +0800
X-OQ-MSGID: <20261207012143.2635005-1-847807867@qq.com>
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

xas_find_chunk() reads xa_node->marks with a plain dereference while
concurrent xa_set_mark()/xa_clear_mark() writers use non-atomic
__test_and_set_bit()/__test_and_clear_bit() under xa_lock. RCU readers
in xa_find() -> xas_find_marked() -> xas_find_chunk() call this without
xa_lock, so the plain read races with the locked non-atomic write.

KCSAN flags this as a data race, and Marco Elver notes the failure
scenario is worse than benign: the compiler can hoist *addr into a
register on the reader. When a concurrent writer later clears a mark
bit, the cached stale value causes xas_find_chunk() to keep returning
the cleared offset. xas_find_marked() then loops forever looking for
an entry at that offset under rcu_read_lock().

Read each marks word with READ_ONCE() on the reader side and scan the
words of interest inline instead of passing the marks array to
find_next_bit(), so the compiler performs a fresh volatile load per
word on every call and cannot cache a stale value across iterations.
The multi-word path works word-by-word without a local copy of the
marks array.

Fixes: b803b42823d0 ("xarray: Add XArray iterators")
Reported-by: syzbot+cc64b6bdf649b54047e0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cc64b6bdf649b54047e0
Reported-by: kernel test robot <yi1.lai@intel.com>
Closes: https://lore.kernel.org/oe-lkp/202612020910.b06ad2ef-lkp@intel.com
Signed-off-by: Shuai Liu <847807867@qq.com>
---

Changes in v3:
  - Avoid the dead volatile loads at chunk boundaries and the 32-bit
    out-of-line find_next_bit() stack spill: return early when
    offset >= XA_CHUNK_SIZE and scan the marks words inline from the
    word containing offset, each with READ_ONCE() (Sashiko)
  - Reword the commit message: the parent commit's
    find_next_bit(addr, ...) already covered all XA_MARK_LONGS words;
    the "reads past a single word" defect only existed in v1 (Sashiko)
 include/linux/xarray.h | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/include/linux/xarray.h b/include/linux/xarray.h
index be850174e802e..2754013fcdeb8 100644
--- a/include/linux/xarray.h
+++ b/include/linux/xarray.h
@@ -1743,20 +1743,28 @@ static inline unsigned int xas_find_chunk(struct xa_state *xas, bool advance,
 		xa_mark_t mark)
 {
 	unsigned long *addr = xas->xa_node->marks[(__force unsigned)mark];
+	unsigned long data;
 	unsigned int offset = xas->xa_offset;
+	unsigned int word;
 
 	if (advance)
 		offset++;
-	if (XA_CHUNK_SIZE == BITS_PER_LONG) {
-		if (offset < XA_CHUNK_SIZE) {
-			unsigned long data = *addr & (~0UL << offset);
-			if (data)
-				return __ffs(data);
-		}
+	if (offset >= XA_CHUNK_SIZE)
 		return XA_CHUNK_SIZE;
+
+	if (XA_CHUNK_SIZE == BITS_PER_LONG) {
+		data = READ_ONCE(*addr) & (~0UL << offset);
+		return data ? __ffs(data) : XA_CHUNK_SIZE;
 	}
 
-	return find_next_bit(addr, XA_CHUNK_SIZE, offset);
+	word = offset / BITS_PER_LONG;
+	data = READ_ONCE(addr[word]) & (~0UL << (offset % BITS_PER_LONG));
+	while (!data) {
+		if (++word >= XA_MARK_LONGS)
+			return XA_CHUNK_SIZE;
+		data = READ_ONCE(addr[word]);
+	}
+	return word * BITS_PER_LONG + __ffs(data);
 }
 
 /**
-- 
2.43.0

