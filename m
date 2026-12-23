Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045299;
	b=UJKZd0cIovK25m9mlcpqjsZeM7IErMqckHWV5/92kBcoudlMk6kU3JGO5agNAv02TSx/
	 vT5/AhrjClOYW8vT7HtGKmh0BTkzJ9vXuDxIjRMk72ndN/Lu0MO0sjr5cd885DUZJ4/wP
	 j6nYuEY5Su2q+XzbiWSDVfcCf9YxKb37JOlgXojCTvM/amV4fPrkRZJPdifRoS+i+aBfo
	 fE17/pkETSwx69C5qbJs0we7AJMp59lyIvR3KoFIFW5s+tgP/zBQy82odkc+a1xmS/xqB
	 lNP4JCBXYyKWOE6DZBgCz/tQai5V9AFZ9nPwo9vIPdHjA7Pim42MeJkx7e7e2aID3IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7qMEAkzWfwv2Xwcle0CJg4nrsDbWXfIjR8rK+rXQPDg=;
	b=nT632645fEm2BmriruivBH5X3XfDIwIaHywkjaRnqb2lXKOs2VXfA9Msc6kw12tlnUv4
	 SVD2fKGFhrg1BZib2ph+x/l2jOfxCPc9XYFBnnHQmdqZ12qflsCn7c9qeCyHAQTUSBiC1
	 PiOGX+XasuxwzhXaRDL+9NOO5v4XWK2VnDsHnjjTptSI7WJe9N1O1GpV9wwV3jWatVrhk
	 wGsp2L+mGumoUwPkBbXnPPvgwxXtWTObBMX//8NRXwYdal8DrX0oUhI8wXIKSS7G4lUT7
	 vjGR7mDgcImKRJNViw4AxCNaXi6LOC836V+HFzbrlSF9w6iKjtnRiPn6b0iFwmi6KiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jwb4LvH0;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AD0606A333
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7AD0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jwb4LvH0
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3960821eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045298; x=1798650098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7qMEAkzWfwv2Xwcle0CJg4nrsDbWXfIjR8rK+rXQPDg=;
        b=Jwb4LvH0O8z5zEnuHDpIOUSyVyeFRxvgZqa6qvt98KfHnuliNFz7MAaRXM7zlE/t6p
         12p4rUy/q6tf+VRvCNIxaICExCr4NLYsHR4iZjrzWjNEJc8SBrAH98wEFp7Oc2LsA6A+
         LXp0txhYkbQucODaT2/jV54STGxRb62yxuxr4m/ZqazkSBMvd1JxsxnUDwInfSIhSBnV
         i1WVyivZE9+thtscxlrpZa+zxoaEqnvEI8j9XVkjsywNS3h0hwXEHSOHhAcgXOGhyqqv
         jRxFWAt9oX9FLgWUawemIONXnuTbSDym0t2njnRVUJIkqqzsn5woXwT57Fqo8BS3PC31
         0Nsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045298; x=1798650098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7qMEAkzWfwv2Xwcle0CJg4nrsDbWXfIjR8rK+rXQPDg=;
        b=z/5PVv8LcELgUzfB6E4XRdbKo3P/euHEaY5RkCvhcPZQW4IDN4WrY8AeArcSGXZya9
         m6cvYu5ViN29XMBA10bA8aQq1Gh/6EPDK395cyki4hVLEKhYX6UFRQJHAIO8tsUzz8md
         8GD/eOHiweTKjzX2Lg9crLaGiRqA/TQWHK+G5J7X/7opG7FeX5Dz3j0/YaQpSOyTPgXR
         8UnNuiv3thon6dad/4te93O20BvP9ykuCmgJcoDwDJSwk2Glh+3rexG2ISkWQXoFiQcy
         IESZiOl5uJj2AtQQ6B/L8ZtmFd6nUzeJUtJnXMfVeofTmLgI6x7emdJ2uEAJe/JSL5Bh
         Vg5w==
X-Gm-Message-State: AB4q+uFFHx0cCkUbHnublpl6aUfvuNnMbeTmkPWAyrBfrqgnVI87b3T0
	IDAWi3j4MxSKnFxvxCpPvoeKf9mazz8nAPXgYwB8Bt1lb0GSdpg50eMK
X-Gm-Gg: AZFdTZfbNn9tYBRhbSjDHaCiqPsIldenEfEfLJ3oiEZ7YbAnCdow9GaB029v4yhTrVZ
	JM57dQ1iTA29IKGGTa/unNuebPbzP0RE7rbce7Z0V6ERULMrGMkV3ykp1Zoe/0ilee2XEAdiT7C
	dbu8qiFQzNvaJAjx5UezKzO3NAC/dCn4zIHWw5laIoJ5uaxow26PnolWwGkG78TbFxFBT5ArYoT
	7V8TNx4egQDThdMG9kaPC4bbtRuk/EEzmZOraVIxzAPQar2iGZzwUCvojOnwBsUwF2HVfemjrGA
	TFzSZBifTW3Y3+ky1WqcVmO05nO2wY46pGnV79l8idPxkxhnHSuY2+YwdYuYz633wH3nHTbQDdP
	kkx/KYb+BoxWwXp6goDUIS2nhLcTVpW1xKZUsAJ9SnIE0gvMPDg8zfo8zXXNPmGSjF60lCKpDcG
	AzQgkLbVZBMs425BYzIpDIWalbXRiWMsVQ2BLdT82fRdll7/9hM0g79uFLhJhb/znQSZubUHa42
	fqWN7VqVDBXoSjrKqbzMm4N4gbPlznqBexwMRodL9ZcB6caAV2/hEyFs3O1svtZgmp4zpUfybY4
	Rr1V13vkhIsCIuVNhnRv1Hans/sqWmnvua07e2Q+XPj8t29bh1fX68uS4nJSLvdF6qIkgSh14wl
	WLR2jkL4NTPKwKt4=
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr8590717eec.3.1798045297836;
        Wed, 23 Dec 2026 09:01:37 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm43025960c88.7.2026.12.23.09.01.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:37 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: validate collation rule of view indexes
Date: Thu, 24 Dec 2026 01:01:34 +0800
Message-ID: <20261223170134.74310-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

The $Reparse and $ObjId view indexes are expected to use
COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
rule makes the lookup path call the collation function with a key whose
size does not match, leading to a stack-out-of-bounds read in
ntfs_file_compare_values().

Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
loading the inode.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/inode.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index fb84328..bbefc63 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -1097,6 +1097,11 @@ view_index_meta:
 				ntfs_error(vi->i_sb, "Indexed attribute is not zero.");
 				goto unm_err_out;
 			}
+			if (ir->collation_rule != COLLATION_NTOFS_ULONGS) {
+				ntfs_error(vi->i_sb,
+					   "View index has invalid collation rule.");
+				goto unm_err_out;
+			}
 		} else {
 			if (ir->type != AT_FILE_NAME) {
 				ntfs_error(vi->i_sb, "Indexed attribute is not $FILE_NAME.");
-- 
2.50.1 (Apple Git-155)

