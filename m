Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215134;
	b=hojplNY3dpzpE+TiKfuABPmTxkiep2SZTo/v2JPY6CVh6ZmOkCWHkkXkRwnxQyRa1TyE
	 HTU1nE1pyEyu4z+0h+GqllDunPrjjX0rvZgA+BW1ENzH0qLoQvsmAOeVe9s4h8bfui/gH
	 YquM/M79tFlihBnfFOC1y9MHDDzhL9hmfW7z9ULKiym1Fzkfm9JWKKIyIZKWUqfcHKfHC
	 dC+Ydno4h7Jn5FLPjSZU7dM+XvrdwNVSIPp4iRUg7Runp+7cccyw7GQwsEwnSTLoLTGV1
	 E6GCsGRMpw536OolAcV/E9f3K2h1pISWrsFdUPAP6fUS1GB/RbpLkWokockoAQc0lXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215134;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3+egCpzg7k8NzogBePlJVkispCuOIsrRxb74e6FNBdI=;
	b=g3AOz8czSZ+W9BoLj4m43KBDErQ1vmDxUNl3s41Xqp7PLH1X0j7YL1tw8UQTdO7p4NDt
	 wzxYqh2Gp9GTTNGICo5g253kPclYggjVrap0XCtgRxoSmkipIs9x8L0sh1+wB++NbkC2k
	 p2rohAe3EgmUWnIsTV9Q7bYrJEVvMoPlrs06t8T1ig0VplBUsvKH+BKsZ008X8mMVO93w
	 MQjT8ieUBTsC6ay0IhZiLg/dVQg7Ngv67yuliwCvBYuCH6YMTZmFC8EZkC1Ava92GgDIa
	 SzG7Z3hQPfNi20vGRvz862gA814F4julpDYv05y9NStBNO9PmtfEVjpDADTx7Lc0paQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Nxcw9n/C";
	arc=none smtp.remote-ip=91.218.175.76
Received: from mta0.migadu.com (out-76.mta0.migadu.com [91.218.175.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3073606A690
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 12:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3073606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nxcw9n/C
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/l/JWtM8MdybAAvfq7KaB2mnZyCGmRI7+4qyUDaeVrs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796215130; v=1; x=1796819930;
 b=Nxcw9n/CgDTDdsQq+/hSq8cQSVo8iRWB92wVTi2jZ8kbyKA4Q2MUoysDIkxI8a89DVIdJtbG
 DyuL3DPaBM8gubv7Ir2Xyv2efYoN9M0+Y2kPI8hV5Az35XHYPLDwBO16Fg5H8J5Bl3esHRy0nbJ
 ZpES6HM+Cdo/huNwME8u6BvM=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6d59283daeede9c5;
	Wed, 02 Dec 2026 12:38:50 +0000
X-Mizu-Trace-ID: 6d59283daeede9c5
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: brauner@kernel.org
Cc: hughd@google.com,
	david@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	baolin.wang@linux.alibaba.com,
	andrealmeid@igalia.com,
	krisman@suse.de,
	linux-fsdevel@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH v2 1/2] shmem: do not inherit FS_CASEFOLD_FL onto non-directories
Date: Wed,  2 Dec 2026 20:38:33 +0800
Message-ID: <20261202123834.2439906-2-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202123834.2439906-1-cui.tao@linux.dev>
References: <20261202123834.2439906-1-cui.tao@linux.dev>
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

From: Tao Cui <cuitao@kylinos.cn>

__shmem_get_inode() copies the parent's SHMEM_FL_INHERITED flags,
which include FS_CASEFOLD_FL, onto every new inode and ignores the
-ENOTDIR that shmem_set_inode_flags() returns for non-directories.
A regular file created in a casefold directory therefore reports a
phantom F flag via FS_IOC_GETFLAGS, and chattr, which writes the
full reported set back, then fails with ENOTDIR on every flag
change while dropping NOATIME/NODUMP from the same request.

ext4 and f2fs mask inherited flags by file type; mask
FS_CASEFOLD_FL for non-directory inodes here too.

Fixes: 5cd9aecbc72c ("tmpfs: Add flag FS_CASEFOLD_FL support for tmpfs dirs")
Reviewed-by: Gabriel Krisman Bertazi <krisman@suse.de>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: André Almeida <andrealmeid@igalia.com>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
 mm/shmem.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/shmem.c b/mm/shmem.c
index a79e9b82d1f5..a674162fcd3b 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -3352,6 +3352,9 @@ static struct inode *__shmem_get_inode(const struct mnt_idmap *idmap,
 	info->i_crtime = inode_get_mtime(inode);
 	info->fsflags = (dir == NULL) ? 0 :
 		SHMEM_I(dir)->fsflags & SHMEM_FL_INHERITED;
+	/* Only directories inherit the casefold flag. */
+	if (!S_ISDIR(mode))
+		info->fsflags &= ~FS_CASEFOLD_FL;
 	if (info->fsflags)
 		shmem_set_inode_flags(inode, info->fsflags, NULL);
 	INIT_LIST_HEAD(&info->shrinklist);
-- 
2.43.0

