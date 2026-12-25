Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193744;
	b=o2LAxrP/r3Z5qHsuEZa8e25INdsNdkfhFOJuqN90hRJmQOWD8nu5Ji3nwk0Rxp+NT5ZM
	 cdNU5ueCZ+E9f6SeUA6ZwNU8w/VVC/AEC4gYCPwAMa0D5SQf1ASx83xTg0PEnPHku08FR
	 VvprXJ64WthZtmS1/1TMuXiMf3QZPYUNGYOvcs2Rrgzk2kc7HhxeeYLj9b2VIhXLBsA+w
	 DqxT/JcQNl3GiXsgU+vvRg4PqK0jsGGgTmfH1L5JCyaDcilQbbr6tVmbAjP5CRZ457IrC
	 tKeLBIw3yQuAm6csAFz+G5zwEymTE6R6cNiunBpnTFsAUEEWy0IITT1K+USf01ylI6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193744;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7wPR0pjLQfd0p4K8FwCVdBFaUGt6ll/l886n5nXZBL8=;
	b=hnMyHctr03N981dLZDFYxgJqOhMOKAPHZ334naf2h35JXEQ5UgclsxntE9PCWoACZAuo
	 tq1JjNVADPa+Ukm8qM3RV72EZrILcdfsJnecyyscv0HZTBIPsp4oNWrtWsFn309SQ7sRl
	 r19v6KB9Rt+py64dGFVjXIja43LonA536sNNmTuRe5rI0mJxMecHzOwDjHM/b06FPA2Mt
	 OuJXC97OKqEvJypbY3iaSbf97icdszfpl6WJ+hjfGTXdtajXzgxNNKDUqXgVKnZewkKrD
	 Lhy5+QiBjJ1nYI48yX3OOCRcJtZHxRC2Icw0yQxdD25Jd96Am2FEfcBzMV3PIZvQy8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ApXgGKUn;
	arc=none smtp.remote-ip=203.205.221.239
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EDB606A31A;
	Fri, 25 Dec 2026 10:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ApXgGKUn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798193740; bh=7wPR0pjLQfd0p4K8FwCVdBFaUGt6ll/l886n5nXZBL8=;
	h=From:To:Cc:Subject:Date;
	b=ApXgGKUnIl4DY1US19Mlw9ElkOrFAzHpdPVGHVMthrdKnOhkCLnZ56FNmD8d7uX1f
	 Dxb9l69vtyYD1AXIcgSKQx5uJOtTLQRIpMp+Iaeg4ZX6QxcqpX8Q5g+NP6QGEzfuO1
	 nNTuGZd8xoeep0PeNS0saxNnejMmHahdCHC9bivA=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 3E6014B7; Fri, 25 Dec 2026 18:15:38 +0800
X-QQ-mid: xmsmtpt1798193738t5xwo445y
Message-ID: <tencent_C49918D14491BBAAB4040B973C5ED3036E06@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9XlZ3haGflViec1YDhnikWz/VOcgJ9+/3rsaFcj4ACFmBvkqFndE
	 ml6LpdHabdzSAno7SeYmzlmG2wubo/jTkpiX+Ecs9uToNie9tW3Qae7PXvaegSQr5JQsZqTTzXM7
	 3GYZRzChI4jDitg0NAAYogC3gIxRex0+tO+ZNYhRtxY8ci6M3IraOImt1hLcVAKQ6zFJx11QCtFK
	 mHqY41kNRwlZG60V2HQbUQ/ZdY6r7LIVRH51ZElmvy+Uv0l9uECeDq0EAZzyPtVeVqXUhddtPlXQ
	 MasbYcvkIPvNRfe3t7g7Qy/cNjrezay6T+osxrn4fcXOAoU+NzoZJPz9Jdz+f8kAxythlN06cV+o
	 twcrxYu69F9EkzQF0xkpAJqLnW+/uHFw1tf48I0raMkkRzWOMp6MG0nk7zbW699kRngl5ii3mMC6
	 rk0qT+O+Vj35788cdUG7xYqtOeUSziOiAGM2DXDA5y0lFeu1ndenkEsV3bFOGO5wBGla1AhEKIFa
	 Mn4cJ3rpzQqVtUdcC/u/XZ5+x6NzgsYNlJrIGdeKRBgKFIDrzXsFTP5n1J1jK/WIkQSbpB0pw7oF
	 IAS6D+p05rDIDnq/D8lZictfW3tul0IxgRIXK5mzLwA+H6c6sneXGhbsJwQEL06mp17we8EBGHrd
	 3EP14RJ3Sb4cGW6cluMpyC7//VmlrOgvSmNBrQjnQ1zyX/GVFS+ZOzuGoeqtxCGcHAXUVD2xwtan
	 awrsKOym/LGcfppzIZQEGnJUHb98oYBNR4cZmRoXl2pUTLlukog0GzvB2y6Jfw7yunsAvIQG1TJe
	 cbpcYu8GZmFgkBV431yVAkTqfQL5ZtGan17kX/HFDxlaZQhn0lK+tfFwvTcQZuhtgdpxLPyobbsg
	 pm4II6hzAvlvXDRwbUCY4Yv+TotnyA9EBfb6qFIBgtQe7ryJGECGA9hYeG3JncXbLAvCj9mSyyID
	 n3VKjqd1zZg0zKrUtAQCx+O8LEEpuSuZp5l2+CYERO+Tll1B2q8Imwpr8sT1bHUe6e36OTxPVfFp
	 JqpF5bm+ER4Fm5KMLn5ZyRpDBxixlz9I6zu1ZSAmuwTPenO+R0e1kCNL7qrmVM5Jc5FT11sg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Shuai Liu <847807867@qq.com>
To: linux-fsdevel@vger.kernel.org
Cc: slava@dubeyko.com,
	glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	syzbot+0bd31fddddb14dd36714@syzkaller.appspotmail.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] hfsplus: reject reserved CNIDs for the hidden directory and in lookup
Date: Fri, 25 Dec 2026 18:15:37 +0800
X-OQ-MSGID: <20261225101537.727829-1-847807867@qq.com>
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

A crafted catalog record for the hidden directory
("\0\0\0\0HFS+ Private Data") can carry the CNID 6
(HFSPLUS_ALLOC_CNID).  hfsplus_fill_super() passes this CNID to
hfsplus_iget() without any check, gets the already instantiated
allocation file inode and uses it as sbi->hidden_dir.

hfsplus_link() then moves the linked file into this "hidden directory"
by means of hfsplus_rename_cat(), and dst_dir->i_size++ grows i_size
of the allocation file from 1024 to 1025.  The next writeback of the
allocation file calls hfsplus_get_block() beyond hip->fs_blocks, which
reaches hfsplus_file_extend() and hfsplus_block_allocate().  The scan
does read_mapping_page() on the bitmap folio that the writeback
currently holds locked, and lock_page() deadlocks against the
writeback thread itself.  The delayed sync work hangs forever and
blocks all writeback of the device.

Reject reserved CNIDs (below HFSPLUS_FIRSTUSER_CNID) at mount time in
hfsplus_fill_super() and for folder and file records in
hfsplus_lookup(), which a crafted record can also use to expose a
special file inode to userspace.

With these checks, the mount of the syzbot image fails with
"hfsplus: invalid hidden directory CNID 6", there is no hang, and the
image stays unchanged.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: syzbot+0bd31fddddb14dd36714@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0bd31fddddb14dd36714
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 fs/hfsplus/dir.c   | 8 ++++++++
 fs/hfsplus/super.c | 6 ++++++
 2 files changed, 14 insertions(+)

diff --git a/fs/hfsplus/dir.c b/fs/hfsplus/dir.c
index 4244493e02ab..d17cede0da84 100644
--- a/fs/hfsplus/dir.c
+++ b/fs/hfsplus/dir.c
@@ -104,6 +104,8 @@ static struct dentry *hfsplus_lookup(struct inode *dir, struct dentry *dentry,
 			goto fail;
 		}
 		cnid = be32_to_cpu(entry.folder.id);
+		if (cnid < HFSPLUS_FIRSTUSER_CNID)
+			goto bad_cnid;
 		dentry->d_fsdata = (void *)(unsigned long)cnid;
 	} else if (type == HFSPLUS_FILE) {
 		if (fd.entrylength < sizeof(struct hfsplus_cat_file)) {
@@ -111,6 +113,8 @@ static struct dentry *hfsplus_lookup(struct inode *dir, struct dentry *dentry,
 			goto fail;
 		}
 		cnid = be32_to_cpu(entry.file.id);
+		if (cnid < HFSPLUS_FIRSTUSER_CNID)
+			goto bad_cnid;
 		if (entry.file.user_info.fdType ==
 				cpu_to_be32(HFSP_HARDLINK_TYPE) &&
 				entry.file.user_info.fdCreator ==
@@ -160,6 +164,10 @@ static struct dentry *hfsplus_lookup(struct inode *dir, struct dentry *dentry,
 		HFSPLUS_I(inode)->linkid = linkid;
 out:
 	return d_splice_alias(inode, dentry);
+bad_cnid:
+	/* reserved CNIDs belong to the root and the special files */
+	pr_err("invalid CNID %u in catalog record\n", cnid);
+	err = -EIO;
 fail:
 	hfs_find_exit(&fd);
 	return ERR_PTR(err);
diff --git a/fs/hfsplus/super.c b/fs/hfsplus/super.c
index 61d518559e6b..5a4a486c5b34 100644
--- a/fs/hfsplus/super.c
+++ b/fs/hfsplus/super.c
@@ -834,6 +834,12 @@ static int hfsplus_fill_super(struct super_block *sb, struct fs_context *fc)
 			err = -EIO;
 			goto out_put_root;
 		}
+		if (be32_to_cpu(entry.folder.id) < HFSPLUS_FIRSTUSER_CNID) {
+			pr_err("invalid hidden directory CNID %u\n",
+			       be32_to_cpu(entry.folder.id));
+			err = -EIO;
+			goto out_put_root;
+		}
 		inode = hfsplus_iget(sb, be32_to_cpu(entry.folder.id));
 		if (IS_ERR(inode)) {
 			err = PTR_ERR(inode);
-- 
2.43.0

