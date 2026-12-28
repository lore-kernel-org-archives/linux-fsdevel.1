Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455005;
	b=WyOxeCpfK0j7GJ2G+J2Ag3dlCY5MdSREg+aM/t/kiu1oWQgJM2CsyjhpjgDWzsJhp0Ob
	 REgOUwAxJQBCzzM9AdfS6GUrVA051xjvB5ydPhcV4TPl8OsWam9sGij7V7Ni2iMYPBtlP
	 YLaY/XrYz6LUG0kYGe4mU7Ji68HWEyf13oRMZP6wCQ04STL7AJ7Q5Xr/ipt/v5wzy9zNh
	 vV03vXYuqiEEs022jTPso+/5AzILp0ulf4Rz7KKjak1+TizjhG7VmYeSa6+HxMcWel07m
	 sukK4OIkDqP+nP40Y1e7SGOmWhiG8Yr98I9KyboxnPL9shy3dEBcqee9UjpfPkMQN1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455005;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=vNGUe+rVQG89VnxrlUkXcOHnTSmK9i3PgvVAAC2uw1U=;
	b=tWE0yfP2QDKO2gq0GRb4bKOEOgaE/mKq/ts7oAjAKIZPh/OML5YBdWKnLDpmuERS2Sw2
	 wpavhL/82qw+Dq5gDZVQCUexrV5uTTBOPWYydkAmhRU7CkACY9S4j46y0SjMr2Wc1JBQH
	 mQMUfJtN1gQmPTftAqn+R0YEaJSIB/UEreqxZ1pD2SJmFG3OFuZuhaYdQkbDneaAJyhDn
	 ExRwXUbQ6RTiB2FGAzzD0+AUl+GYbBA320+mhwbCba4nLqm6O8ykDME6y/vtN9BLLpsTi
	 DFyccv2e/TSB6JxbOOr4422POHNXUUKczTX0HTFGTsJxsPdJESySsq/B6cgDkP43aeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=joiZotIy;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3637606A684;
	Mon, 28 Dec 2026 10:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3637606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=joiZotIy
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 61CD72C7;
	Mon, 28 Dec 2026 10:50:38 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=joiZotIy;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id CE5D2D9;
	Mon, 28 Dec 2026 10:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798455002;
	bh=vNGUe+rVQG89VnxrlUkXcOHnTSmK9i3PgvVAAC2uw1U=;
	h=From:To:CC:Subject:Date;
	b=joiZotIyl/uptD00pCbRhBWxjwnLYT7J0B7qMIwNDC5oFNgk8WLREjgc0d6HVW9qB
	 nC9PCyv6YP75o/Pt4kzBM7pgleyPxyVP7bII9vVpcrQn8QmD0ZinPC27rLq4NDdj9H
	 g0rBFkt+TXUqHxF5KIW1bfolK1Pt1VLcKbnsQFAQ=
Received: from localhost.localdomain (172.30.20.198) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Mon, 28 Dec 2026 13:50:01 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, kernel test
 robot <lkp@intel.com>
Subject: [PATCH] fs/ntfs3: initialize step before the run lookup
Date: Mon, 28 Dec 2026 11:49:52 +0100
Message-ID: <20261228104952.10011-1-almaz.alexandrovich@paragon-software.com>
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
Content-Type: text/plain
X-ClientProxiedBy: vobn-exch-01.paragon-software.com (172.30.72.13) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

A successful run lookup in attr_data_get_block_locked() can jump to
out before step is initialized. The error check short-circuits because
err is zero on this path, but GCC still warns that step may be used
uninitialized when optimizing for size.

Initialize step at its declaration so all paths to out have a defined
value. The allocation and rollback logic stays unchanged.

Fixes: 45ebf3c460d9 ("fs/ntfs3: account for delayed reservations in the cluster allocator")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261225055310.bKqZ0jlW-lkp@intel.com/
Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
---
 fs/ntfs3/attrib.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 15984a9bfc02..fc13a1a54f8a 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1009,7 +1009,7 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 	CLST alloc, evcn, alen;
 	u32 fr;
 	u64 total_size, total_size0;
-	int step;
+	int step = 0;
 	enum ALLOCATE_OPT opt;
 
 	if (!run_lookup_entry_da(run, run_da, vcn, lcn, len))
@@ -1029,7 +1029,6 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 	}
 
 	cluster_bits = sbi->cluster_bits;
-	step = 0;
 
 	le_b = NULL;
 	attr_b = ni_find_attr(ni, NULL, &le_b, ATTR_DATA, ni->file.ads.name,
-- 
2.43.0

