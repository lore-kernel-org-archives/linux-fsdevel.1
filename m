Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524550;
	b=lu8VQjaYbZHhYWBiNVWm9S66ZuJwV6EsOsl49zS7TFSth55DJa0WLN7tcsFtshIviRF8
	 J8FUX0B0zAT1v9GKf7Q15MycbsrnVANQHSsXp05GbcikRLFe6H2CppZpVQYasTe5jBuL4
	 THulmIAfebuCluu77fHVtUtikpRaQyP4OPYHw1sNcn+2Z5kKZr0fZc/KyuEb3TaLePOCc
	 4nEOfu1MRUhdRcxreYG12JkT89TXyYj1ziVXrrrwXyd384VYnb3aG9m9L1zrpC1XIMfAC
	 ztSSRBAuzLkpbolnPguHxzqi+VSx1TTjzYaQnCZgJ78lbIi7LhjetS5bUmPaKj41LQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524550;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2BoTvYdWLa6ORryBSOLTazPrPGjVjv0b7ryCIwL4XfE=;
	b=e4WKhzX94LQTXtRHjqVYjet7afoHzfZQISZ/FKP6QF7WupSM+ipyglZBhAdwAi6rjWt6
	 kBi5b5srsZOWTMtd3P+nXod/Pj/gtRcfvDV+T/RBECZRzUwTUnw86S8u5EmxQAOWT9mGM
	 A3ILs4uQlGBr9A4vhpLo4aR0jUFTvrawzZRdNKGY82EV5ZJ2pw7gb4PzGuNgZF4s8d7ex
	 TO0AFFrSeJ/IwZKDRI5o103leuHA7xXk0E2agvaZm81Mx35+EQPB3JMLuptolxJBGLS3T
	 gEQ6PYnrj4icViFXmngnvfoTHzaUFPyEvfwrvNCXIYRRlYJcba8aKreatj+u3DDo8JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=0xmV7X2l;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BDCA606A330;
	Tue, 29 Dec 2026 06:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDCA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=0xmV7X2l
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id C0321C9314; Tue, 29 Dec 2026 15:09:07 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798524547;
	bh=N7DbFUkzc8tigVov0SwcHcQrnUdIlBpdapC9o9OjcgA=;
	h=From:To:Cc:Subject:Date:From;
	b=0xmV7X2l6rCkmtQOUwzoST8bGzOrWA4A1u67OKFaPBf4h5r2jTDvjVd6fpI0ZUqzJ
	 PDfdp2LKgGdbb+4IsZjtGAgZKP1sVKAYw1QaCytMA7v8vAxAvREzV//L7MSo5/kez8
	 tay73kaBFdwcwSzRLMxlnm4LZaNsyR+E7sn2lV9TlPqEAWTP92rvaWyFh2Kf70QtiN
	 VjKjPweDhVJoryP2v5TVVuw9TAapLMxGalYDMLwsys2xoaz/1Vsf+NLp24BD3fE0dR
	 RebLyxJq6dLqc+4XMB1z7GQhUATunaIzQY/l6JPROYEgUiyoZYgO8+AG8q/2i+ZQG7
	 ZKetZzaywSCYw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] fs/ntfs3: update the segment in which the frame begins
Date: Tue, 29 Dec 2026 15:09:05 +0900
Message-ID: <20261229-ntfs3-segment-frame-1@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a compressed file, or a sparse file whose holes are filled in frames,
attr_data_get_block_locked() allocates a whole frame for a write into a
hole.  If the frame begins in the segment before the one that has the
cluster of the write, the runs of that segment are loaded, but the segment
that is updated is still the later one, and the runs are packed from its
svcn on.  The new clusters in the earlier segment are then missing on the
disk.

This needs no crafted volume.  Windows ended the segments of such files at
a frame on all volumes I have looked at, but ntfs-3g does not, and neither
does ntfs3 when it writes to a sparse file that ntfs-3g or Windows has
made and the free space is fragmented.  I made files in both ways, punched
out the frame at the start of a segment in those written by ntfs3, and
wrote one cluster into the hole just behind that start.  In some cases the
write failed with EINVAL.  In the others it returned success, and after the
next mount read() failed with EINVAL.

Update the segment in which the frame begins.  The code below extends it
over the start of the next segment, as it does after other allocations.

The second block that goes away came with commit d7ea8495fd30 ("fs/ntfs3:
fix missing run load for vcn0 in attr_data_get_block_locked()").  The runs
of the segment that was looked up are loaded before the frame is worked
out, so on a sound volume the block loaded the runs of the segment with
vcn0 a second time.  If the segment that was looked up does not have vcn0,
the volume is damaged, and the block went to look for another segment.
Fail with EINVAL there, before anything is allocated.

Fixes: c380b52f6c57 ("fs/ntfs3: Change new sparse cluster processing")
Cc: <stable@vger.kernel.org> # 7.4.x
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
Two fixes on the list are for other damage to the same kind of files, and
I tested this one together with them:

Shawn Shao, "fs/ntfs3: preserve hole marker when trimming a run",
26 November 2026.  His mail has a crafted volume, but the files above run
into it as well, when a hole lies over the start of a segment.  With his
fix alone, the writes behind that start failed as they do without it.
With his fix and this one they all went through, and the file could be
read after a new mount.  Where the frame had some clusters already, its
contents were still wrong until the next fix was there as well.

Kamil Chojnowski, "fs/ntfs3: do not reallocate clusters of a partly
allocated sparse frame"
https://lore.kernel.org/ntfs3/20261030-ntfs3-resident-fixes-v1-6-7b6c857d4330@diath.net/
It adds a call just above the block that is changed here.  It does not
apply to the master of today as it was posted, so I carried it over by
hand for the test.  With all three, the files were right after every write
and after a new mount.  With the other two alone, one write still failed
with EINVAL.

 fs/ntfs3/attrib.c | 41 ++++++++++++++++++-----------------------
 1 file changed, 18 insertions(+), 23 deletions(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index fc13a1a..b2204d3 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1160,34 +1160,29 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 		if (vcn != vcn0 || clen < to_alloc)
 			zero = true;
 
-		/* Check if 'vcn' and 'vcn0' in different attribute segments. */
-		if (vcn < svcn || evcn1 <= vcn) {
-			struct ATTRIB *attr2;
-			/* Load runs for truncated vcn. */
-			attr2 = ni_find_attr(ni, attr_b, &le_b, ATTR_DATA,
-					     ni->file.ads.name,
-					     ni->file.ads.len, &vcn, &mi);
-			if (!attr2) {
-				err = -EINVAL;
-				goto out;
-			}
-			evcn1 = le64_to_cpu(attr2->nres.evcn) + 1;
-			err = attr_load_runs(attr2, ni, run, NULL);
-			if (err)
-				goto out;
-		}
-
+		/* The segment that was looked up has to be the one with 'vcn0'. */
 		if (vcn0 < svcn || evcn1 <= vcn0) {
-			struct ATTRIB *attr2;
+			err = -EINVAL;
+			goto out;
+		}
 
-			attr2 = ni_find_attr(ni, attr_b, &le_b, ATTR_DATA,
-					     ni->file.ads.name,
-					     ni->file.ads.len, &vcn0, &mi);
-			if (!attr2) {
+		/*
+		 * If the frame starts in a segment before the one with 'vcn0',
+		 * update that one. The code below extends it over the start of
+		 * the next one. The runs of the next one are loaded already.
+		 */
+		if (vcn < svcn) {
+			le = NULL;
+			attr = ni_find_attr(ni, NULL, &le, ATTR_DATA,
+					    ni->file.ads.name,
+					    ni->file.ads.len, &vcn, &mi);
+			if (!attr) {
 				err = -EINVAL;
 				goto out;
 			}
-			err = attr_load_runs(attr2, ni, run, NULL);
+			svcn = le64_to_cpu(attr->nres.svcn);
+			evcn1 = le64_to_cpu(attr->nres.evcn) + 1;
+			err = attr_load_runs(attr, ni, run, NULL);
 			if (err)
 				goto out;
 		}

base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
-- 
2.54.0 (Apple Git-157)

