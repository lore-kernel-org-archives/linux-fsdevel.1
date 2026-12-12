Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089703;
	b=mIOduZ1VOXGT3VyV0o48MRv+79ZK2oa6Vb3a29IHeppATcwnXdD1gx5TXL9I3D9Yu8bV
	 pedn4K2ejHtbC9VGEhEZME6fZuRwqIho5GW6cFRJyUrmQkXlkpUME4QRwALSZJZUFKi8v
	 ZaHU2+BPzqlypOzmaTblR2adcitwq0NJNFgli+5ihzEnDR2oNTRXdTCi4g0VVV3rRGzZU
	 qB76H4JRR9Km1Qchpecdq69EANVFp/kPqQ1MShAB1cxKdpA19fJS9XFTWp5WMJ0QEJfKo
	 S5/sp/7DAVTFL2tQZLEiJQP2IibiFQlr0SedbBSMlves/0tonqu2c0kyppwPENB8CEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089703;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=cJvK5rNs6sH9GfLyOiKqotECPNke/vdXKrbq3zAy99E=;
	b=c8JWB3jUwTJQDkwmCtZcFmADK3Y7HTtfFG9hWnsRHBMxo3z1MfFaqYVt3hChbdT04kE9
	 HaiQuequRbetCkywNCbd7bBzFid3dZnKgg7umfQ+7CxDPTDqkOMgGH6NAlHwU0ZVlc8JF
	 DGoTYa2OMBvRu6j6FIImVosjCPcDwpEXxE2aHLVeoDAo3uAbwvvKcDXEFsa70wxN1X3gN
	 A+GoplF3bzXpQEQXnzOnHZ1UtVKtlpPVoFdID7T4vp+3NMSBjnUHMCoffPrfByhUW/fnO
	 IsiHCK0Tzs760MZMh8U3RbVRXhnGOCfs51bF7DXzV93UAJFwXJeXfrX4rC0xAHq8R1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=CXnSv7Qn;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F27606A329
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 15:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F27606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=CXnSv7Qn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797089698; bh=cJvK5rNs6sH9GfLyOiKqotECPNke/vdXKrbq3zAy99E=;
	h=From:To:Cc:Subject:Date;
	b=CXnSv7QnzIwMNiUPV+eggbH62eWeEyOY9D93X3q7WT1gNQLDLDIqFlRNLJ+l308pP
	 uJ83bzMLzvdDIL4G7xrg08bblW/jKkQT9j4BkSbdthJ14+4OHz+cjAyHv1hwtT992a
	 UEZDzJBNnAnHCjTegbc6MsJt1zBqWmOq5926c+hU=
Received: from kkU1444.localdomain ([182.90.223.54])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 8B81DAF8; Sat, 12 Dec 2026 23:34:56 +0800
X-QQ-mid: xmsmtpt1797089696tv0lg5e92
Message-ID: <tencent_998AEA7300D27CB5F1BE7673606D8BB92509@qq.com>
X-QQ-XMAILINFO: MzNwb/pqyJTk3v8LTyckX8kGJoMo50Js5WuSoR6zk5KDP+PRnDpXNySV/hGdsV
	 XewnpEe5boohceSBRBE8IcAUkYVOhmKu+bJ5rcy6m5M7pfhGPBauaHVfHNrQhIBhYjG59aKJ2Vx0
	 ctw2hvwMo+C6fKDq70qN//IpU3i9yEzmR+LT1F/1tkKzmNgGok6QYRmGdwyAzZ4gwJ4D/+7VgSm3
	 j2Z09LPQ9uv+lQEdu90iugZhUHYNHC9pTextoxJ5mn4vX0IhSv4ALbBoePmgnw8bOoT6zyuzszpZ
	 C4V/MQt1fT3kiB+RVKMxI4WJFYjQ6f4wz4wgzELlsse+FwRvLygkUkeYdU32mVF1R/usY6QN8cWA
	 wyX7wiZ+fxUHjbioCZ7C3pF+GWCSldneSsyaAWtTYaOph+fVaYr/+ZCBE0YGHV1h+8olUje60tTn
	 zS6klcsq4FvscXm/Uso/NbVD24TuJMA0AZotobi3ZgFQygUvZ0E4ndqOwF3Q7B6UqrE/ZOYRWpd7
	 PinFN1UMKSAGKkzLi42ZqNw+N7gMZ6p6GSc0xKK8Frg/EWCBkocZj1dFXoe56xgB3KSujcJBVVjI
	 uxXVObLv/ykwjeLt4srELynqvAUZXZLR6qf7F+huXWuw16vLBwU5QfPaaMvQQeLWGgF4QuEVVxYA
	 aihwWh/76kS3pBQKO+2Ltz4aWv6bXSK5MqrXXhgzLWSnwUZZAnI2nc5J7857JLrd2Ns1Qsya6VXY
	 J4lj7naT3erb/J3CiVU2NopdcNDssyNJ0vaWjV+xccyl6TcGDW4aY/gwB3hkaDtbfA2JuP+U0zKG
	 lG48A0mx8mRD67TsccKcrt7hIkIiN0gAjtuyKiUXzNXE3OpDaQJRf42q9+J2wdJ4FL++Ve9M3/5T
	 lpdjTW4GLPaVwa9luQ/vy1dyyWHOvRVx9CU0OxVz8OtAmpz4U25Ij5uHtDlJvYuAsu8OI1GymtAN
	 E7uI7qyY7sVfYSqaH8K7iVqXMBId8wsgLG4XG0e0I=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: kkU1444 <1691565877@qq.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org
Subject: [PATCH] ntfs3: validate index entry bounds before updating VCN
Date: Sat, 12 Dec 2026 23:34:55 +0800
X-OQ-MSGID: <1797089695.3276.patch@qq.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When a log record replays SetIndexEntryVcnAllocation or
UpdateFileNameAllocation, do_action() takes attr_off from the record,
checks with check_if_alloc_index() that it is a boundary of the entry
chain, and dereferences the entry at that offset.

check_if_alloc_index() walks the entries and returns true when the walk
ends exactly on attr_off.  That includes the end of the used region,
which is the offset AddIndexEntryAllocation() uses to insert a new
entry.  For the two update actions there is no entry at that offset:
de_set_vbn_le() reads e->size from outside the used region and stores to
e + e->size - 8, and UpdateFileNameAllocation() writes the duplicated
information at e + 1.

With attr_off at the end of a 4096-byte index buffer and e->size left at
0x20, the store in de_set_vbn_le() lands 8 bytes past the allocation:

  BUG: KASAN: slab-out-of-bounds in do_action.isra.0
  Write of size 8 at addr ffff88800b2e3008 by task mount/758
  The buggy address is located 8 bytes to the right of
    allocated 4096-byte region

Reject attr_off unless it addresses a complete NTFS_DE that fits in the
used region and is large enough for the part of the entry the action
touches, and route such a record to dirty_vol.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Signed-off-by: kkU1444 <1691565877@qq.com>
---
Tested on 7.3.7 with CONFIG_KASAN=y, same reproducer image and mount path
before/after this patch:

  before: BUG: KASAN: slab-out-of-bounds in do_action+0x6fb4/0x7c90
          Write of size 8 at addr ffff8880037c1008 by task mount/75
          MOUNT_RC=0
  after:  no KASAN report
          ntfs3(vda): Mark volume as dirty due to NTFS errors
          MOUNT_RC=0

A regular NTFS volume still mounts (MOUNT_RC=0, no dirty marking).  The
reproducer image is not included; I can send it to the maintainers on
request.
---
 fs/ntfs3/fslog.c | 46 ++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index 2dc12e7..3c1a693 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -2999,6 +2999,44 @@ static inline bool check_if_alloc_index(const struct INDEX_HDR *hdr,
 	return o == attr_off;
 }
 
+/*
+ * Bytes of an allocation index entry that UpdateFileNameAllocation()
+ * writes through a struct ATTR_FILE_NAME pointer.
+ */
+#define SIZEOF_DE_FILE_NAME_DUP					\
+	(sizeof(struct NTFS_DE) + offsetof(struct ATTR_FILE_NAME, dup) +	\
+	 sizeof(((struct ATTR_FILE_NAME *)NULL)->dup))
+
+/*
+ * check_existing_alloc_index - Check that attr_off addresses a complete
+ * NTFS_DE inside the used region of an allocation index buffer.
+ *
+ * check_if_alloc_index() accepts the offset of the end of the entry chain
+ * as well, which is what AddIndexEntryAllocation() needs for an insert.
+ * The actions that update an existing entry must not accept it: there is
+ * no NTFS_DE at that offset, so e->size and the destination computed from
+ * it point past the used region.  min_size is the part of the entry the
+ * caller is going to touch.
+ */
+static inline bool check_existing_alloc_index(const struct INDEX_BUFFER *ib,
+					      const struct INDEX_HDR *hdr,
+					      u32 attr_off, u32 min_size)
+{
+	u32 off = offsetof(struct INDEX_BUFFER, ihdr);
+	u32 used = le32_to_cpu(hdr->used);
+	const struct NTFS_DE *e;
+	u32 esize;
+
+	if (attr_off < off || attr_off - off > used ||
+	    used - (attr_off - off) < min_size)
+		return false;
+
+	e = Add2Ptr(ib, attr_off);
+	esize = le16_to_cpu(e->size);
+
+	return esize >= min_size && esize <= used - (attr_off - off);
+}
+
 static inline void change_attr_size(struct MFT_REC *rec, struct ATTRIB *attr,
 				    u32 nsize)
 {
@@ -3729,7 +3767,9 @@ move_data:
 		if (!check_lsn(&ib->rhdr, rlsn))
 			goto out;
 		if (!check_index_buffer(ib, bytes) ||
-		    !check_if_alloc_index(hdr, aoff)) {
+		    !check_if_alloc_index(hdr, aoff) ||
+		    !check_existing_alloc_index(ib, hdr, aoff,
+						sizeof(struct NTFS_DE))) {
 			goto dirty_vol;
 		}
 
@@ -3750,7 +3790,9 @@ move_data:
 		if (!check_lsn(&ib->rhdr, rlsn))
 			goto out;
 		if (!check_index_buffer(ib, bytes) ||
-		    !check_if_alloc_index(hdr, aoff)) {
+		    !check_if_alloc_index(hdr, aoff) ||
+		    !check_existing_alloc_index(ib, hdr, aoff,
+						SIZEOF_DE_FILE_NAME_DUP)) {
 			goto dirty_vol;
 		}
 
-- 
2.47.3

