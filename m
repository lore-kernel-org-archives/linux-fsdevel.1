Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311120;
	b=geQ8kIRlqv6MLIfkg6W7mdcaGfPmwXyhyagOeMMAJIu/+9GY0F1T94+vdFlXNcZCRWds
	 rSKaqjn3DeITw6EL8SGWa3YDaG9I8NsAcF+08nder6safUaeGpjw8rtOHvBBCPFPlGdbj
	 MaW1a1hNO4h7Dv8KNGX3M6owlF1bKQwF+0qQ31nxgqpF2a0l1XLtQi7tVxT/sdKm9zM6s
	 qv0MQtX9CoXM+dS3q2JEwg4SrT2Q/3KHerzQuxC03yWObDjldOqLXyIc4E7lStw80fdQE
	 DJ7j3kwPlvUaeYsUCd8d/hyvuK25sWAYF7NLXy/sFZ7MRypzSra+pYKwiOBbz71+AnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=in4fSBKnBUJfltsbeLYZ5aztDonEsnyslBqtCtqHv2Y=;
	b=aFONH2QRveiTw6igOsQUaKoovHYCcSJcRFTw0KxCkfT9/hlrkxJM70ecLq2R1D98dixO
	 PawFzPHFsUR90kyVTt6AMZHXtTsVZCALLXbLAkDGnTFqTojucbbBXtcCWxIOdwDxRzejM
	 //XTitVHH/iAGx0QQ0cMy/cOKw6sXOxPiNv8wvzsYF8n+AjiJwLrUy9+WH053STwWm/ay
	 kVoJbK9ZMkhKcGjNEqS99Nz4AdQRAdW7B1tW516P01YgyuVl6MQKIro25cGlu9C8IwyHx
	 qfuIBd6r28rKiU6AHgdqWXDoYo6R4aMHeY6vRIkVChdVk9IhmQ8oO/PDjyhH7mQS8QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4t4FJhK;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946E9606A31F
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 05:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 946E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4t4FJhK
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so229934a91.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 21:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797311119; x=1797915919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=in4fSBKnBUJfltsbeLYZ5aztDonEsnyslBqtCtqHv2Y=;
        b=P4t4FJhKBQglTfbVICafzbdKM6hpovbFfeMLSEJEsiRv3i2eVpRjeKOw2N0u7p/49Q
         4zgl64SGAOsm9zoSSl0jy4t43OQKO1krRhbjCJt6ziurB4Uvkf1TBZ9D3omkmLs+fUAJ
         OaZJrd0A9/Z5etH9sLW5OFXSOTVooQoQyhqUdJmkaGy5bW4927D1yeTnGjZGMDCxYt0M
         8hfo9WwCthGPk2Ml2sZIoiTebBH4hlHQlddT8l+XiNwiSPnTDBjKO3w7uRSW9ciI8Qxz
         EWkn21BUN0iGDOvLiAv77g77RBhY8cu+HAbthATCIsBGghVIzfP29ZEEC7N8kmLqAHhz
         8mcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311119; x=1797915919;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=in4fSBKnBUJfltsbeLYZ5aztDonEsnyslBqtCtqHv2Y=;
        b=CMdauq7wXeqbPgH9yZ4BgJln4VJrz/6ZlbzfsWNFiwB+jJ9kUrzd1HArrnwsviNsGt
         Rh4KXnTeKvhBPegJU6U4YQfURCaeDk0595nKGGu0tBoXK2kfd2yrlwFFmfUBoMzGWSan
         kw1DAII1uXLhCt9dxNdI+nVAhrud9BTute0c5nTY6OE28fLTgI4TN0HwnZrxczdYsBjj
         BOq15Tctp0VMvQSgwIgS/R7Gz1HlwOonUG61tN23wsF7Kjjh3/DPV8bhWJM/WmHY+GFr
         raZNfHIIJBCEdoKc12Zla/tr+8M8ifM0zdgHTRfmvZavVx/L75WLynNb3BwPn1V4Dte5
         PBrw==
X-Forwarded-Encrypted: i=1; AL+hErGa+GBNVAwvEBlEwR7jhINsJF5Z90m1ohoLMPBPlsmE0sITZ3cBtRf366VIOgBdSMyg2bRtdmcpdFfl1Zsz@vger.kernel.org
X-Gm-Message-State: AB4q+uHKr0SrOFbMKFugPNtHJa3C34/4PJD505Gx98NIPEC4X4Fu7hQM
	4mXkhZ/WIoWX3vye1O4vzhXAMlxxo83PpW4ZilF5O7PLj920vdND0cRU
X-Gm-Gg: AZFdTZcMgvCL4piDaOv3c8NN4072pMLlCGJkKKDScD0Uncg6TfDf2OMHTfe/mwc3awp
	0OUzW3Js6hwPfMYYJ4gE3K5E6/lE0XNI7pxlQ1V+mfFRz20rGWXA5MEnHXP0KKny0428j4toy7d
	I1l5ajkG1BNBxL0eo1a/Jtsy7XO3+rupcjmMNkm8fyAlAgfK/mA0r6wo+71LtFG8QWGb2Fdnp9i
	g6hdqeiZWjGVboWqP9UNL0EEeUUgIy3jaQF0WI1rp1cadr9gUfeGxq6Q1aZiqVhxEyJfrX4uucB
	LsVBXRmfd9ZwlmV02gqb6NwtebG16+5gc1UjW4JO8Hq543ibScbDB9WPdTI2mJBZZQJiJxC/woQ
	w64FX3CQK5BnhMDsikfEzBDcBkbUp9OzR3nAJf6jvkW60q1B/19PFkvZhP2wkOEgfXUH7tYeQoK
	+Dg1lN+uVLskE9VQiCM5+sUkIZWz3Eb4C15i3M8s6GJidpPRBSI3XSgVFRuejVvCYVXlgivVcEs
	7wnpFr4R8vwA7zP1KdHPaEIbCOL07pN6KnoonemobEyHeuoWoHBktuVq7bwSpFg2Ccq7c8H/JHI
	e6ExNtLaAM+xNRB2j7wbZi85v2WNZmXGU+eBEmlqlGSY1ihwia5wb9V6VUxe1QSVeY4S2mzHyEx
	WxNp2uzgkZrtLaw==
X-Received: by 2002:a17:90b:562e:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b8e9d2f413mr6832258a91.3.1797311118750;
        Mon, 14 Dec 2026 21:05:18 -0800 (PST)
Received: from hyunchul-PC01.tail461a24.ts.net ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93488cdccsm1397975a91.0.2026.12.14.21.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:05:18 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee.gemini@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cheol.lee@lge.com
Subject: [PATCH] ntfs: require the root inode to be a directory
Date: Tue, 15 Dec 2026 14:05:12 +0900
Message-ID: <20261215050512.547015-1-hyc.lee@gmail.com>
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

During mount, load_system_files() uses the root inode to look up
hiberfil.sys. A successful ntfs_iget() does not guarantee that
FILE_root is a directory.

Check the root inode mode before the first lookup, as we already do
for $Extend. The existing error path drops the inode reference and
fails the mount if the type is wrong.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Closes: https://sashiko.dev/#/bug/linux-c99fd534-dc40-4d03-8dfe-0d19b88542e7
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/super.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index c091825e2c70..1e60d68e376d 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -1902,7 +1902,8 @@ static int load_system_files(struct ntfs_volume *vol)
 	kvfree(rp);
 	/* Get the root directory inode so we can do path lookups. */
 	vol->root_ino = ntfs_iget(sb, FILE_root);
-	if (IS_ERR(vol->root_ino)) {
+	if (IS_ERR(vol->root_ino) ||
+	    !S_ISDIR(vol->root_ino->i_mode)) {
 		if (!IS_ERR(vol->root_ino))
 			iput(vol->root_ino);
 		ntfs_error(sb, "Failed to load root directory.");
-- 
2.43.0

