Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119531;
	b=FTQxCyvtTnH5JnZGhhpT6wnokpfmkvEsy1Oofk+3caO2WnhNLdVWSiFQ5/ku/wOmB50C
	 Zrs5JctAUad5tDeBXfa6CvdqmQXF5Am8t2b8976jFtW6uluL9zCyA3DHxkXU7XgjuoFt3
	 sbxVHKhrkmRTOOMRIrJwpIlHJj4BHhndRrrn4SA3+EjcOyA1Z6wjVZdAe3TdpDcHd8KQs
	 IpuHhTbPUtnDQbF2Foe6D8BUAgrVe3anNI3VO8C7ZfdAN/2KCEPLvXQ+r8qOIE/8aLuuF
	 4VY5rW9KAyS6uLxd4R+cQVBgHatUiWIBk7rWrSiD/O8/0GMjj6ssZ9rtgVuMOjywNZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119531;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=+Lbbsx8jqp+GlOESShnOHXBRIgiJGx2ZSZio2Ueid0A=;
	b=aPd82Qy/rpIltDLOGKsTj5GTQlp/gR/mNJ4qRDu2L+yBwWmvkhVvBO66Xb5W52GeIefI
	 H7IbWdIS8fOrcrp/UC5QtOIiyHS+5MqbUpKd4ml9lFsg9zKOioonZGXZt2Dcf3hzojvMi
	 0rgiVAPod1WeTxHRekerk8NWz5wfBDYIIx5rB6dC0M5bZn7S6ga/+d6CbLI/qy011Uinf
	 BUP/X/ZXk26cZnxvX0QZwVwc0Mju2xUG15ekFdPP5YqJj6zNldXwAJAkH4yFtK9Y/Dso+
	 IUZEWia5vZBdGtQwlur1nKTXqTXcZn8KZILBBOtqdnPWMOy32/UsmE2qaR1vDbocFGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=Feddbxcm;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46379606A320;
	Thu, 24 Dec 2026 13:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46379606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=Feddbxcm
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 0607D1D06;
	Thu, 24 Dec 2026 13:39:26 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=Feddbxcm;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 903231CC;
	Thu, 24 Dec 2026 13:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119529;
	bh=+Lbbsx8jqp+GlOESShnOHXBRIgiJGx2ZSZio2Ueid0A=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=Feddbxcm9XYf753hPjsxtZ62c7Rkv0V0jSk7L7O5XpZTfJPyJbuiFiaNz/lzkIKw5
	 qI7unQqtH/UassRl62I43tv7xe5Ev9nMDd/EPuGw8gurKs2NVKcvxtOMHXVIdN+gTP
	 ITEThd4CRzAomCN+ajHvIr8Sfg6mqKOp9x1EwSvM=
Received: from localhost.localdomain (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:38:48 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Subject: [PATCH 06/10] fs/ntfs3: simplify ni_seek_data_or_hole() for compressed files
Date: Thu, 24 Dec 2026 14:38:21 +0100
Message-ID: <20261224133825.4748-7-almaz.alexandrovich@paragon-software.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224133825.4748-1-almaz.alexandrovich@paragon-software.com>
References: <20261224133825.4748-1-almaz.alexandrovich@paragon-software.com>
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
Content-Type: text/plain
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

ni_seek_data_or_hole() implements SEEK_DATA and SEEK_HOLE. It walks the
file cluster by cluster and stops at the first cluster of the requested
kind.

The previous patch made the block lookup classify whole frames for
compressed files. Each frame is now reported as SPARSE_LCN (a hole),
COMPRESSED_LCN (compressed data) or a real LCN (uncompressed data). The
lookup result is therefore exact, and the guessing is no longer needed.

Replace both branches with a single check: stop when the cluster kind
(data or hole) matches the requested one. COMPRESSED_LCN and
DELALLOC_LCN count as data.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
---
 fs/ntfs3/frecord.c | 34 +++-------------------------------
 1 file changed, 3 insertions(+), 31 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 5b90b96fd80e..c01ce28731c6 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -2947,37 +2947,9 @@ loff_t ni_seek_data_or_hole(struct ntfs_inode *ni, loff_t offset, bool data)
 			return ni->vfs_inode.i_size;
 		}
 
-		if (data) {
-			/*
-			 * Adjust the file offset to the next location in the file greater than
-			 * or equal to offset containing data. If offset points to data, then
-			 * the file offset is set to offset.
-			 */
-			if (lcn != SPARSE_LCN) {
-				/* Normal cluster. */
-				break;
-			}
-
-			if ((ni->std_fa & FILE_ATTRIBUTE_COMPRESSED) &&
-			    (vcn & (NTFS_LZNT_CLUSTERS - 1))) {
-				/* Compressed cluster in compressed frame. */
-				break;
-			}
-		} else {
-			/*
-			 * Adjust the file offset to the next hole in the file greater than or
-			 * equal to offset. If offset points into the middle of a hole, then the
-			 * file offset is set to offset. If there is no hole past offset, then the
-			 * file offset is adjusted to the end of the file
-			 * (i.e., there is an implicit hole at the end of any file).
-			 */
-			if (lcn == SPARSE_LCN &&
-			    /* native compression hole begins at aligned vcn. */
-			    (!(ni->std_fa & FILE_ATTRIBUTE_COMPRESSED) ||
-			     !(vcn & (NTFS_LZNT_CLUSTERS - 1)))) {
-				/* Hole in sparsed or compressed file frame. */
-				break;
-			}
+		if (data == (lcn != SPARSE_LCN)) {
+			/* sutable for hole and data */
+			break;
 		}
 	}
 
-- 
2.43.0

