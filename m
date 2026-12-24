Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119523;
	b=BO34ehFgTNZczWuxgDgM7u3gdpeAwqYZRRfLYedEpzM5V7rhHaZCTXH8kYqtKuccSpSB
	 q9Xlc8sc/xuQiCMbn129Fdz2aNYQPcUBuM+NZRmR9eQTD9lx0jEkNDjw3WwTutsVb7GOX
	 9osbGbYXlQXgM14SYVXkZAHJyG6p+fj43CRsEA911TmrLNIEaA8ThvbEW3WrxJdFxaoG5
	 M5+a8Dkw79ozhqAZNvL6xdVSZCG4x54suG8fZ0SwsztgDvjsGeNir2S/85oyUXN6mGPRg
	 ek8VOLnTdEjDvqMKUB0YWAkRHx9aQynR9DaJJq9bnCaXIJHuaMAiGugtR/E4gRig6KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119523;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=JqFBeaTzrGfoFb9Vurjm2zJlP3N6WVDyL0y8wfecWkM=;
	b=VF/TXaxrb6EdbGOxMXIvWiGerm0I8r2Jt1Z0kOmMlP97LCLrNjrID73oUxwMozUAXpPe
	 j1u/LWJMSpVWt2Xwn4ITFDB0FT6MFx2b18hFr7zgl0pX7tIN+ckpQVECUoUYEHMJyLgJe
	 kLvFAVjjB4y4o7q3rPGCVNeFling15UwcBvioCJpn9LtNGUAMFB4Dm/C86Lhk6z2f3Am9
	 O52NBClpgz8pg2zjqjWF4gdrO8nn4dJo5qq7Y57WXxyW9yCbC09icJx0tN1MuQ+kM7H+L
	 vSluJLlJxMS3ImTfqwMmCvzY04PtQ8xvHVTdBvwDOYB/6Skfiy9JDMtD1Aps3JgpRDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b="keY++CA/";
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D76606A321;
	Thu, 24 Dec 2026 13:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D76606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=keY++CA/
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id AC2F41D28;
	Thu, 24 Dec 2026 13:39:17 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=keY++CA/;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 454F91CC;
	Thu, 24 Dec 2026 13:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119521;
	bh=JqFBeaTzrGfoFb9Vurjm2zJlP3N6WVDyL0y8wfecWkM=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=keY++CA/Bt1cVAJV+iJiaN83pV1twQ+uN2sTXBXq8tsEztVnxTBn+gZPlPtI0u2Q3
	 IZoumJroG4z6l6ybs4g6w4+gepalJBPsOpeLOnE+yBvGncRPcIMPGt8bixHW94HXuS
	 8O6okPs1YolyshlxqCltoOLxkzJdVdVlmoeigNkE=
Received: from localhost.localdomain (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:38:40 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Subject: [PATCH 02/10] fs/ntfs3: make ntfs_set_shared() and ntfs_put_shared() static
Date: Thu, 24 Dec 2026 14:38:17 +0100
Message-ID: <20261224133825.4748-3-almaz.alexandrovich@paragon-software.com>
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

ntfs_set_shared() and ntfs_put_shared() let several mounted volumes
share one copy of identical read-only data. ntfs3 uses them to share
the upcase table, so each mount does not keep its own 128K copy.

Both functions are defined and used only in super.c. They have no
callers in other files, so they do not need external linkage or
prototypes in ntfs_fs.h.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
---
 fs/ntfs3/ntfs_fs.h | 2 --
 fs/ntfs3/super.c   | 4 ++--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index fe9eebfe71c7..ae8541f5f734 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -922,8 +922,6 @@ CLST run_len(const struct runs_tree *run);
 CLST run_get_max_vcn(const struct runs_tree *run);
 
 /* Globals from super.c */
-void *ntfs_set_shared(void *ptr, u32 bytes);
-void *ntfs_put_shared(void *ptr);
 void ntfs_unmap_meta(struct super_block *sb, CLST lcn, CLST len);
 int ntfs_discard(struct ntfs_sb_info *sbi, CLST Lcn, CLST Len);
 
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 7c1299cc457f..0e0cec4971a4 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -194,7 +194,7 @@ static struct {
  * * @ptr - If pointer was saved in shared memory.
  * * NULL - If pointer was not shared.
  */
-void *ntfs_set_shared(void *ptr, u32 bytes)
+static void *ntfs_set_shared(void *ptr, u32 bytes)
 {
 	void *ret = NULL;
 	int i, j = -1;
@@ -229,7 +229,7 @@ void *ntfs_set_shared(void *ptr, u32 bytes)
  * * @ptr - If pointer is not shared anymore.
  * * NULL - If pointer is still shared.
  */
-void *ntfs_put_shared(void *ptr)
+static void *ntfs_put_shared(void *ptr)
 {
 	void *ret = ptr;
 	int i;
-- 
2.43.0

