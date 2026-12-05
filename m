Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462708;
	b=XXUZwE59rccVNq0fjK6IlLbew19XMJR5I3H3I62RtA1lxOfbWqDvSsb7sJq5YDpBWP3a
	 0waqhUwRqIF3M1sf+ZhA4kNz+m6wv5aEzjsdlMpPIRVO5/NASeAXlPZuU06SGtrkXGUak
	 hhJZWHx1NTuHZN5Slceu0FZsNobnvchSkT7TLFMfCgdETFFV9zQV+uu4tECsY9PUUQRkU
	 bK6ZVGnh41McMwJBl4BToDclclS6Vi7cX/5c7/LjKsECtuydQp3G6Wqh7u02wfANRzNey
	 mmDfD3uYWHcTfDnvy3kGaBJe16yYTS1QtA5CxEDSWPkygTW1ESh33qnJ6YHxhnFN9/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462708;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JTmNGVFiRV2UzHkwJX6fZWHUhHozr+pg4A9xQ1Mbxig=;
	b=WtrJx8G6SDm2T8UVrnWtHDhJO/ktkHlneQaU6r8Txy3GRQrPa1TG/n9l1c6r6nCCXfYn
	 x+qNprZab2wOU/OF37kaBYjNHLU+1UlKeTNm2U0LDC/5O484XDg73aLiXwTRTn+ZgUmo9
	 cpuInMXqq6I3IPzvTZppUZb4594BE8Fpsm2cznWQ1FiO0MVOINwe4BoiiyXDMGarsnouB
	 blf0YGAVmWSr6/yGkSJT8rxlWg8svXfRN7FLMbCUVFIzRYSTh+8AkAJXviNA4lANbqTG9
	 lZvUaLX8vtnPqPpC3Pl/ZJu3xnOmhUWLR4OqVOmGaMDqQFuEfCxBnXB5JDf9DATM+8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xhXNqveU;
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6148606A330
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 09:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6148606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xhXNqveU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796462696; bh=JTmNGVFiRV2UzHkwJX6fZWHUhHozr+pg4A9xQ1Mbxig=;
	h=From:To:Cc:Subject:Date;
	b=xhXNqveUzqYgWNlXIxQpvHgup6x9SkIreOifX0dH8eBl0JgimcvGO241oFUyv3PhP
	 j64+e8fTkMnCB81DaYEQykqlVTldRdns6AKGRsVhfirHoVlXl0cM6ztkbI+lpToiGQ
	 vVOVDRLRLdWC6/vO0UpGVy7HNmYYDbI+fW2E5NCM=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 63622ADA; Sat, 05 Dec 2026 17:24:54 +0800
X-QQ-mid: xmsmtpt1796462694t222fnj72
Message-ID: <tencent_13BC58D584B17B82F43C8BBF7C61D3096E06@qq.com>
X-QQ-XMAILINFO: NT7uTz3cNku2GMTizeVAxdemSU9CvgyMXm5BS367/0HDFsZWnj+cTyZMWsMWA6
	 D1Wvf8sGJwTkMLFm182rNSaBjSVx6uJ/LuIcBqSdp1eEYRwm+RsGDCMBAokvGTnof3p+uXlLwuvm
	 2LofKK5Ue8hRAbXLFU20ZkTCZsRzJxpakacTgj6sX2SrOKZD+jraqzP7Kz6PgTckPFJOQ63pebWO
	 lXqJG8d7od9VWze2B1XerVt0wVB7kA3ixs/I4UtSC6pFuVYYw3dWanCLPYey3Q/fd4dXhkLFfRTp
	 6TchNdi/YqZZUMGvJW/z5LnYORqoXmp7N+vfxtAkBpY0q9icFO0Ir1okYZ/Pm5P+xPRrs+LDTXeA
	 xipCr+k1llc4K5l+xmKJd9vGXJO3lE42C//fLENQovgcmnWySquHUAyncXr/QEMJMeqP3tGQ/ZGJ
	 ZVWTjrqVKQKSItEFgSJ0K/xcuVuuJQh4cRxDWWeWXNXTk3aJz2AFT5X99d/RW5MCeLIXaeewP3Ez
	 mKgzo/Pd26E8jRxsn38i8dWSnijPRTAR5qJKZVH+pdClDaeHjkyzD9HGAghuqbHvz3fGcGT4Czni
	 pw5HLdoEpqtbnJzUys9vNZgpzptuk0XEij6uDgMGLqtck6rzE7QmaxRddirwg/6bViq+8t4jk4nL
	 cxFze1weWU5Zt3ZUwsUcEhuUq+HVn9TW0xX1EOMt0NvjwMbtLpv/mlKmrRfF5vanZVKNkMP6ukwT
	 0V/suIhiHO2YRDUJgjU6d9Hi9BjDE3FS4Y9/aM2SmVnR5PVxVjZo3Lc5kICua4dQDzb+G+ERccsr
	 7NRwWJeyqnkKlKRbimGW9KStlAvomZT/E4jsZVYhkj17C4pRiTT4cKPwHy9GZWTCCG2E2VITHG0C
	 eyCdu20jCkt8a+07CdE3CmLTgHv3kAiRfFSg1a2h3XGA1uOm87nYLBL9LQ0R7sUHslhwfwjqamHu
	 iXI1Wm1QZ5EF+PxEnleD2dYAKK+NN4gVncHvDKtUyMkGNqoVZbaMsEGCY+VSPCYqfuEg8NvgCmcx
	 ZMoWyoAY/TCxFB0D2bhhkiq4AU46h/tyxxApZU/pUY8UhdumDO+g5Idez2buNM/msTI1LBqqgOjg
	 WPNCCF
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Shuai Liu <847807867@qq.com>
To: Matthew Wilcox <willy@infradead.org>
Cc: linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	syzbot+cc64b6bdf649b54047e0@syzkaller.appspotmail.com,
	kernel test robot <yi1.lai@intel.com>
Subject: [PATCH v2] xarray: add READ_ONCE() in xas_find_chunk()
Date: Sat,  5 Dec 2026 17:24:54 +0800
X-OQ-MSGID: <20261205092454.1444284-1-847807867@qq.com>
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

Snapshot each marks word with READ_ONCE() into a local variable, then
do all bit operations on that snapshot. This silences KCSAN, forces a
fresh load on each call, prevents the compiler from caching a stale
value across iterations, and covers all XA_MARK_LONGS words so the
32-bit path (XA_CHUNK_SIZE=64, BITS_PER_LONG=32) no longer reads past
a single word.

Fixes: b803b42823d0 ("xarray: Add XArray iterators")
Reported-by: syzbot+cc64b6bdf649b54047e0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cc64b6bdf649b54047e0
Reported-by: kernel test robot <yi1.lai@intel.com>
Closes: https://lore.kernel.org/oe-lkp/202612020910.b06ad2ef-lkp@intel.com
Signed-off-by: Shuai Liu <847807867@qq.com>
---


Changes in v2:
  - Snapshot all XA_MARK_LONGS words with READ_ONCE(); v1 only read the
    first word, which missed marks in slots 32..63 and read out of bounds
    past a single stack variable on 32-bit architectures (Sashiko,
    kernel test robot)
  - Add Fixes: tag (Sashiko)
  - Add Closes: links for the syzbot and kernel test robot reports
 include/linux/xarray.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/xarray.h b/include/linux/xarray.h
index be850174e802e..09e2ca9e35e1a 100644
--- a/include/linux/xarray.h
+++ b/include/linux/xarray.h
@@ -1743,20 +1743,24 @@ static inline unsigned int xas_find_chunk(struct xa_state *xas, bool advance,
 		xa_mark_t mark)
 {
 	unsigned long *addr = xas->xa_node->marks[(__force unsigned)mark];
+	unsigned long marks[XA_MARK_LONGS];
 	unsigned int offset = xas->xa_offset;
+	int i;
 
 	if (advance)
 		offset++;
+	for (i = 0; i < XA_MARK_LONGS; i++)
+		marks[i] = READ_ONCE(addr[i]);
 	if (XA_CHUNK_SIZE == BITS_PER_LONG) {
 		if (offset < XA_CHUNK_SIZE) {
-			unsigned long data = *addr & (~0UL << offset);
+			unsigned long data = marks[0] & (~0UL << offset);
 			if (data)
 				return __ffs(data);
 		}
 		return XA_CHUNK_SIZE;
 	}
 
-	return find_next_bit(addr, XA_CHUNK_SIZE, offset);
+	return find_next_bit(marks, XA_CHUNK_SIZE, offset);
 }
 
 /**
-- 
2.43.0

