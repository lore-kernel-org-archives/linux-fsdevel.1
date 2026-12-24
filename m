Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119534;
	b=V57AZzeG61aKONkHGaFLeY0LG+9yv2d52t3nc9eNr4a4fP9TWe3LfGuFw+7jOniq/PBg
	 etQSPxeN18gosK9+bNvTbfNw/enTECqORUJUsC+RKk9MGlSuePsUpXj3A3auAD+yV05rY
	 R17HCfdrgxywIOhHoyb6L1JJLxL0axa0PbhL1+6E8w32iygw9Wy0Plj4lpLkYxiUuRbsy
	 R6miYa3VH3onUi2icr+P/LNXGRPtZjWc0jmk3ZlqMJk2O3MjjpW6K8JdfHNm/Cu6ApsPx
	 4WBCSIHhmDvEHrp/LISzQixJhRd3WWwgjsWhoLRUMiUy/z5SL2Mt1nQ6K43SbL2ViGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119534;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=nMAWhLBqJn7YWtIfmBiosSmPv+BfgOfEWQUX5arauz0=;
	b=DWEuLGMtBga3PUZjiQ4LxjvS57E/m+FqAaMJamvq5vmZiEZ0LV1ZfaqRZd7O8KZzjpy0
	 xuNRICCI1RWDFLSQ/wlzOcab9eOQ2BALSznbDuGU0lrpZaBf2CO9ppYqlWcMhrcxkImRI
	 BJ9Tzyi7rd8TS/MzJeXVtgYmaljPfNf78vwk1QZ4Vzo/DXL8Dr/vxFdvMdC1jR6/7Uyu6
	 xJEfqvfntGxCkgekTTivjMUjSW7SsiaXcprPsbqARMXNAdNw2ylet5tSsQNKY0PixtB6H
	 ajS1VvYPOypbHrEBIwaIePwCBZsvbsTJo0ptm6MUecW6DTakAA97NucS5FI7zv6BHSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=bgJwXW1a;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0007C606A6A6;
	Thu, 24 Dec 2026 13:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0007C606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=bgJwXW1a
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id B3CCA1D24;
	Thu, 24 Dec 2026 13:39:27 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=bgJwXW1a;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 3AE731CC;
	Thu, 24 Dec 2026 13:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119531;
	bh=nMAWhLBqJn7YWtIfmBiosSmPv+BfgOfEWQUX5arauz0=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=bgJwXW1acV9tUzkwz76QRKf/wsWZZkkgPl8+adrjY6/2BMI6RkYP1hlVyNS/zRAfz
	 cOseHnyptz6ZE8agXmxc1/s+xqgU3aNXEhmI6f7j0mdHv2H6Kar7BYoVuRntpSJKYB
	 w83fLdBzzliVu/3xhgrIbc2SqEBxEL3O6NQZQlJE=
Received: from localhost.localdomain (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:38:50 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Subject: [PATCH 07/10] fs/ntfs3: restore valid size after a failed direct write
Date: Thu, 24 Dec 2026 14:38:22 +0100
Message-ID: <20261224133825.4748-8-almaz.alexandrovich@paragon-software.com>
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

ntfs_file_write_iter() can extend ni->i_valid (the NTFS "valid data
length") while a direct write is in progress. i_valid is extended
before the data is actually on disk. If the direct write, or the
buffered fallback that follows it, fails, i_valid is left past the
data that was really written.

The range between the real end of data and i_valid then counts as
valid. Reads return whatever is on disk there, instead of zeroes.
xfstests generic/252 detects this.

Save i_valid when the write starts. On failure, set it back to the
larger of the saved value and the position actually reached by the
write (iocb->ki_pos). Data that was written successfully stays valid.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
---
 fs/ntfs3/file.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 33731302c094..5dd49cbd762a 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1269,7 +1269,7 @@ static ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	struct file *file = iocb->ki_filp;
 	struct inode *inode = file_inode(file);
 	struct ntfs_inode *ni = ntfs_i(inode);
-	loff_t vbo, endbyte;
+	loff_t vbo, endbyte, i_valid;
 	ssize_t ret, err;
 
 	trace_ntfs3_file_write_iter(iocb, from);
@@ -1279,6 +1279,7 @@ static ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 			return -EAGAIN;
 		inode_lock(inode);
 	}
+	i_valid = ni->i_valid;
 
 	ret = check_write_restriction(inode);
 	if (ret)
@@ -1369,7 +1370,7 @@ static ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 						&ntfs_iomap_folio_ops, NULL);
 		if (err < 0) {
 			ret = err;
-			goto out;
+			goto undo_di;
 		}
 
 		/*
@@ -1385,13 +1386,20 @@ static ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 						   endbyte);
 		if (err) {
 			ret = err;
-			goto out;
+			goto undo_di;
 		}
 
 		invalidate_mapping_pages(inode->i_mapping, vbo >> PAGE_SHIFT,
 					 endbyte >> PAGE_SHIFT);
 	}
 
+undo_di:
+	if (ret < 0) {
+		/*
+		 * Undo valid size growing (xfstest 252).
+		 */
+		ni->i_valid = iocb->ki_pos > i_valid ? iocb->ki_pos : i_valid;
+	}
 out:
 	inode_unlock(inode);
 
-- 
2.43.0

