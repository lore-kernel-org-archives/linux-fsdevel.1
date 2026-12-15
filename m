Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319755;
	b=k3zQM2fHB1uHuemY0/hhSnV6Q78g4LFUlovCPebhrfDhAdACioc4QUae0s1Jf9VNKQYU
	 ggMeDOWy3WMeg7nGDRF+NgGkmuK8hZr3hbgzx1/EvR/NDUhE9AZ/l8Tja2HmkzsjzeIz/
	 P5y20p0gtbJYQOJVra+1RxPFTRmHadD2N08a5RrLCaacn7eG0yxBK55plKoiJ91t17Md1
	 FbO3h9g/azcJF4yV32Vk63ATwHBYh6mClo1avn+1mbgOw0DBQ3ZACcZ8LUwjaJYB2Xb6d
	 kW02uMTT/rYIOoAMy89WxCq0YUAWNw8ADFNwATOjRlaojAjxb8NrjRlWXULau5P2WhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/lLcbfqxlGLscnrFMdcOfYWbT4123W7lWJ9kMVcZySY=;
	b=hivEweCCJXYmV9kdTTcMRiNiP5OD3kOnXJzMppB4UmA1ZslVkxhhHHAYldNskDYwCRBO
	 zpKQZwcVP3tOoz59jOx4QFTIOKXa02DA7TPX5eXY9YOhOim/x9YWkc/8SL+4D3EWiejk6
	 L2BXVMCnj1KYKNKzZcdxHAf0QGR8J36VGGYxm3DZZb2ExVD0hI36I8yZPaLG3V4okAHX/
	 O4D4JFn5GZe4Rae098AhLp8FcmA+vt1mocGtoF8OPl4BqYMmF7NESWBpCGg50IDcOVzg/
	 elMqkR1EZMTCg8hR8kLqkJDNj03DPrK5jFW0PioIlci6a3uCRuNgcN2zaQbqI0fR6QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fGBbalLp;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA60D606A324
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 07:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA60D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fGBbalLp
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso187568f8f.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 23:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797319753; x=1797924553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/lLcbfqxlGLscnrFMdcOfYWbT4123W7lWJ9kMVcZySY=;
        b=fGBbalLp6gBage/lBjsC+TUqN7y73+SokQnr+o5YyBGmbY6EpRmTbfm5OnRfB8puqo
         +x9t71tUYz20NJ/B7VIK9+id6umE6QxNKcOK8Tj4RH4DOytNDpCMwWTjj60VygJRRZam
         pNzU0wUzuR9s0I3i6yZiAYVSjuWt1T2y2gopePAolZGk6u+MuiwCtuCP7+eSv7hZtqQj
         yn+cuIWOuzov7NK5y+m4UBmIqiGJkpyE5mzcoLTpwWlEGLqXfZevV1jtfnvV0D7PiA68
         7iDlTKILO4rYHVCbkRu0E/CKANbcr3UXnaNZBPqOhhEdBTLMAePd/YC85zJH5hFKTm2a
         cIDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319753; x=1797924553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/lLcbfqxlGLscnrFMdcOfYWbT4123W7lWJ9kMVcZySY=;
        b=EcOy3HFjWrARsn51LKDmibvwbDwp3u+AqnejYtcGS9SY9pF7ET3DTodb1Z8R/cq5Xw
         AyLEGWCFUkiugZxtqTGF6y3SIxLIUslkA1xeSEQtduL7efU647yHdvxCs2xye81gF+HD
         q7rWcEQ67gfmXtdMCPZdTM+Zkpaj4+aXO5xWjFrDbDhTD6mCYu5m8PpgO8JBTyonm1do
         KSE6Ua7M42eeMXC+Y9mcK18QaTCKRjGAaohHjrLl4Iw+HLLXzXCNyK0bBVkmPJQUJqGa
         dAD/T+ISivrTvtYeuHswGv4MQhQNGWiddWeadXwimzUm/yfXV36U+Rj7JnVIWa6NePsH
         FgNQ==
X-Forwarded-Encrypted: i=1; AL+hErGO5bRV5ur79PRE9mACI98iNxAgBxOWRTZL03Q1TpO7mT6QxhIbWJARN/XmC3k31gzNWZKFArxqgLAd4dyO@vger.kernel.org
X-Gm-Message-State: AB4q+uEFn+kF2Og7qbhlFJTCuboldB1QyVfN9xph/IVH3YUUkpctjEHa
	+YIQA5hyxu+2ecT5hCATYfvrGM9BFxClTfs+w6OGGWO3aBbl/tIZepdGK3xb1SzYMw==
X-Gm-Gg: AZFdTZdXaPam+RlAbtaIFeux1/L6usfXCqKO3pMu8clMZ/Jkv1MvQ6r7Rx5HcARpv9i
	+JrSg3T3+InGoVikmEPckgqWQ4CGM53FfYKkvYNe7kNmA9/XDrN8AFcDKZF4ZMM2ZnsnmwrgD8P
	6SdwM+Mgk2Yj7sTGMVfgRXqyPKi8VsBXCgdmQ7gcI2+fEjZcpUffpp3/1QnyauKJPsnq2WXN1J0
	syelbtN3zzkIVeD9LgsUEGQn1MHKcVMQT0CRBUF9xWG9D6ksjms/SWDF5bYge0RlOxWP6+044O8
	Kt7egfOvqOfDjNejjmLMYSsvxWLuKzlphd6oEk3Ga974L18ceQsUCE+6g9m6e/gYUuOBB9zvKOW
	vdZ5BKOQN/FJar62lgfuIlFVzsjyamDw1B1IwHCu9yCxZiZsL95RbVDtEDYEjg3fM4eup72ynWu
	I79PFt8+I3SO/rHRQSOZd8aoEro+2bS5G9pCoMPLhqoPZkBbfA4FLz1dRGbYbNZblDdqSXp0/fA
	yOJj8pjN4cIR92SYFVTbI3zc1cf7v86dAhDp1Wxi4tk/kHFOgqIbxgXp/VgdY6QgMk1aVPDTG4D
	wo/NKOBgoSCacYbUs00Hl5TxgTZa0ICHcjNXdLaD7LUkgFaVFAP1WfDMGFK7QpHXEOkzgcw88MV
	xcbegXb4xRut0/7UWCooP08ST20e/oajt6g==
X-Received: by 2002:a5d:59ca:0:b0:4a6:c3f:9d0e with SMTP id ffacd0b85a97d-4e9257de8c5mr1626197f8f.44.1797319753256;
        Mon, 14 Dec 2026 23:29:13 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e95edc6b55sm1625174f8f.37.2026.12.14.23.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:29:13 -0800 (PST)
From: Wei Gao <wegao@suse.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Wei Gao <wegao@suse.com>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fs/ntfs3: add swap_activate support
Date: Tue, 15 Dec 2026 07:29:01 +0000
Message-ID: <20261215072904.15855-1-wegao@suse.com>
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

Commit 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
converted ntfs3 to iomap, but did not add a .swap_activate handler to the
address_space_operations.

Add ntfs_swap_activate() and hook it into ntfs_aops so ntfs3 uses
iomap_swapfile_activate() for swapfile activation.

This also fixes the LTP swap tests where an ntfs3 swapfile fails with
EINVAL.

Link: https://lore.kernel.org/ltp/awQuj0rKcuvA5ro9@yuki.lan/
Signed-off-by: Wei Gao <wegao@suse.com>
---
 fs/ntfs3/inode.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 45f894d182dd..f844a1301f23 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -2318,6 +2318,19 @@ const struct inode_operations ntfs_link_inode_operations = {
 	.fileattr_set	= ntfs_fileattr_set,
 };
 
+static int ntfs_swap_activate(struct swap_info_struct *sis,
+			      struct file *swap_file, sector_t *span)
+{
+	struct inode *inode = file_inode(swap_file);
+	struct ntfs_inode *ni = ntfs_i(inode);
+
+	if (is_resident(ni) || is_compressed(ni) || is_encrypted(ni) ||
+	    is_dedup(ni) || unlikely(is_bad_ni(ni)))
+		return -EINVAL;
+
+	return iomap_swapfile_activate(sis, swap_file, span, ntfs_iomap_next);
+}
+
 const struct address_space_operations ntfs_aops = {
 	.read_folio	= ntfs_read_folio,
 	.readahead	= ntfs_readahead,
@@ -2327,6 +2340,7 @@ const struct address_space_operations ntfs_aops = {
 	.migrate_folio	= filemap_migrate_folio,
 	.release_folio	= iomap_release_folio,
 	.invalidate_folio = iomap_invalidate_folio,
+	.swap_activate	= ntfs_swap_activate,
 };
 
 const struct address_space_operations ntfs_aops_cmpr = {
-- 
2.55.0

