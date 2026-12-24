Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081680;
	b=KlXLuFRJwXW+6QJhRlgTDd8X0wQxZnJvfgGMi4vsaMfjS/2rjFb4DZ2tETjr7HRctVuj
	 v/PVb2d13fNu+R1eHdkbGkPwuAVHvFvhwLh0CwCt8JFjS3t9EMtYan2SHMdiflpSbAdyF
	 cqc9PVUfg+Y7kp+T6nse9TJx25GXttIYDdXo1p7nRUXz+BPhq1jvggu5w2ei9weNSNmxF
	 Jbs7Eyj4Va43W/2AyI7bHOvMKR0SbziDVy5OM3oFphwZSb9BrXljs2CZ5FMTBYlHoqZBK
	 6Ia33PXpsqZUtXXgiJuU5WR65LVX8ayAEojdzsx9eIr02Zf4I8LIXl6+fuus814+7+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081680;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2ZVMbpW5vtd+cFBMV05OjMU3lOgqVoRopzBTn7agtQ8=;
	b=BqxzKqeWo2BXIAgivriFmcLPgaKZ+fVntfgUo8TxRIc6OJg9PBqKes0yhQTnzVawTxK4
	 Xn3KeLLEvBPczBh5EkkZ9/W/cFmzM4+hQMcfjR7bhlmACGJRJI2mthLWVLiqPB0/3VluY
	 LwW2/L+kAYYXnQvbUnQ3mSp1S9IEMF7v3YQmBUi+dzG2LkA9xbcr1k6RIAxvYcs0uBoAr
	 4UO1rhEvPcBrftKioHQ3p7lJocIHH8i1bDvwx90B5hiWFTRDVBfi+tcuEW0AqSPSaxSx6
	 o6x8nQOZ+p8ruAAZnNhY6nR3/QDVrnRCY0l6TQkNHRL3btFwM/OwySIBPxv92H1//rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=zsgcceNr;
	arc=none smtp.remote-ip=203.205.221.240
Received: from out203-205-221-240.mail.qq.com (out203-205-221-240.mail.qq.com [203.205.221.240])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF42E606A31A;
	Thu, 24 Dec 2026 03:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF42E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=zsgcceNr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798081675; bh=2ZVMbpW5vtd+cFBMV05OjMU3lOgqVoRopzBTn7agtQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zsgcceNrc0pUnOuYi7HzI24jG9IophQk7SDfwjHrLUxyQ9sU2Nihb5x+4/oBdB4/o
	 A9vnI3gaku45gV3I7JNOCeqcUzdxwKd++lMwzLqAnRmcGrFq7IoWSn0JcmtyIC9+yL
	 DETDjnykn8eD7Pgdwe2AjCeZgLXjP/i3qnrS8BcM=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 1F4382AC; Thu, 24 Dec 2026 11:07:52 +0800
X-QQ-mid: xmsmtpt1798081672tlcinwdad
Message-ID: <tencent_5B9FC54A7EA1A90AB74D2C6DA2D67D503A05@qq.com>
X-QQ-XMAILINFO: OIJV+wUmQOUAppuvKFS5bUoThPtw7AFpGYzKBAbsDeUHvOMSUSVnyoJ9lQpWsy
	 Po3AKi76QwM96DXrhDPsrqBOMQKGAdMq93Uzj933D1qtQW7D0TSK+A0ogv9XswRtXBHnvblhRT54
	 Qq481g1OVS1vmoObKs1bwVsZeobxd2LICFI7utEMXpXQET+yCd6SYz2nkhDzai4tiOVwq/9fK17P
	 HaUCg+Y/wBUxH5y4nhOmjQSs1OO0OvgPmUHy5dyk2i9O+0+Tjp1iRsMmkDAABSa/en53KE5aZUVR
	 rtXdltQHUAlphOtXxBnM/8N6K8CGXj4qLI2FViV/BCtVD22UA5Yfl4m1uJ8fO2shqyWXb7XhYBPg
	 fx+yahiQFWmTIR/JQHHBZpMPPsjPjjaevbc8dEji5gXaNPiBUAtE7SUMnOnsPMPVr4hpelosd4oL
	 ZAkG6WCmE94PJPwDnU+w/I0wSBu9P0K4pQjIYmWvud/HsoYoNRAOQxuznWjRjhFH12BAU/H11/lT
	 xUvB8zqNww89i1hqK8rD0EHHuJn9nabaZrfDM5/zdGjSDOlnFEt42UUwFCcjf4YxbfGZ/iBfO+gW
	 sIjLrxHpZZRqTLRO8YghpQxhYtpzZV54DdB28x6kM38hTUfDmXqcOtcTORijG2dKJwOYz5PnetHc
	 floCFoXv/H7qx/Qv+fAd/0U18CMC0iOpaUsBj+Mae02LJIjxvCfFmecfco/Hzpqdeqr48aeKs1t7
	 pxR9N03FhAqYBNkrhYCdK12KGNs495sjGqcUrGEtgIOpBIWAMfNzSv74NqOx+Gv2Bc998VtBVdPP
	 zvCs51PZ97ysEjXJexYw+8hACJGco4YHYvXY1QvYRILxKS8rWPF2VS8Q8sjS55j9Wz7CSq0npOPG
	 2ZzMffuv+alt+3V/Tx8xiHab0My79Py/vyHXeiIdSMRkHBXPMKp5irk9byp9fEBprjWLxltdw7WJ
	 qlzzNhjJCBAMJ+qEklEu/WW3iYaFuAMVf0Bn1aNSgc7P9gXZQhIClSrsQoyPRkJgO+QnRIg9Ugwq
	 RzevK2wS6s4CvpwKWtp6vOTtqyD5L5T/kCku4uq+WJLsGDOTHazZxwnyeeU1CHAuFC2tZsYg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Shuai Liu <847807867@qq.com>
To: linux-fsdevel@vger.kernel.org
Cc: slava@dubeyko.com,
	glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	syzbot+0bd31fddddb14dd36714@syzkaller.appspotmail.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hfsplus: do not extend the allocation file from its own writeback
Date: Thu, 24 Dec 2026 11:07:52 +0800
X-OQ-MSGID: <20261224030752.1300246-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b2bbe01.17e21be8.380889.04b4.GAE@google.com>
References: <6b2bbe01.17e21be8.380889.04b4.GAE@google.com>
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

A crafted catalog record can expose the allocation file (cnid 6) to
userspace: hfsplus_lookup() passes the recorded cnid to hfsplus_iget()
without checking that it is a user cnid.  The resulting inode gets
i_mode = S_IFREG with empty_iops, so a truncate() falls back to
simple_setattr() and grows i_size without touching hip->fs_blocks.

Commit 34ee5f8c2198 ("hfsplus: take the bitmap page lock for
allocate/free") made hfsplus_block_allocate() lock the bitmap page.
The allocation file holds the bitmap itself, so when a dirty bitmap
folio beyond hip->fs_blocks is written back, __block_write_full_folio()
calls hfsplus_get_block() with create = 1 on the allocation file inode.
That path calls hfsplus_file_extend() and hfsplus_block_allocate()
before the i_ino switch rejects HFSPLUS_ALLOC_CNID, and the scan then
does read_mapping_page() on the very folio the writeback holds locked.
The folio is uptodate, so read_mapping_page() returns it locked and
lock_page() deadlocks against the writeback thread itself.  The
delayed sync work hangs forever and blocks all writeback of the device.

hfsplus_file_extend() never grows the allocation file in practice: the
bitmap-full check returns -ENOSPC before any real work, so extending
the allocation file through get_block() is not a supported operation.
Reject it with -EIO in hfsplus_get_block().

Also reject catalog records pointing at system cnids in
hfsplus_lookup(), so metadata files are not exposed to userspace in
the first place.

Verified with QEMU: syzbot's C reproducer hangs the kernel on a stock
build (task stuck in hfsplus_block_allocate() -> lock_page() from
delayed_sync_fs -> hfsplus_sync_fs -> hfsplus_get_block(), matching the
reported stack), and runs ~1900 iterations with no warnings and a clean
poweroff with this patch.

Reported-by: syzbot+0bd31fddddb14dd36714@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0bd31fddddb14dd36714
Fixes: 34ee5f8c2198 ("hfsplus: take the bitmap page lock for allocate/free")
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 fs/hfsplus/dir.c     | 5 +++++
 fs/hfsplus/extents.c | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/fs/hfsplus/dir.c b/fs/hfsplus/dir.c
index b3a1193a491f..a760d2bd1bce 100644
--- a/fs/hfsplus/dir.c
+++ b/fs/hfsplus/dir.c
@@ -114,6 +114,11 @@ static struct dentry *hfsplus_lookup(struct inode *dir, struct dentry *dentry,
 		err = -EIO;
 		goto fail;
 	}
+	if (cnid < HFSPLUS_FIRSTUSER_CNID) {
+		pr_err("invalid catalog entry id %u in lookup\n", cnid);
+		err = -EIO;
+		goto fail;
+	}
 	hfs_find_exit(&fd);
 	inode = hfsplus_iget(dir->i_sb, cnid);
 	if (IS_ERR(inode))
diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
index eb7c11524d18..da76e5407ead 100644
--- a/fs/hfsplus/extents.c
+++ b/fs/hfsplus/extents.c
@@ -245,6 +245,8 @@ int hfsplus_get_block(struct inode *inode, sector_t iblock,
 			return 0;
 		if (iblock > hip->fs_blocks)
 			return -EIO;
+		if (inode->i_ino == HFSPLUS_ALLOC_CNID)
+			return -EIO;
 		if (ablock >= hip->alloc_blocks) {
 			res = hfsplus_file_extend(inode, false);
 			if (res)
-- 
2.43.0

