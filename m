Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874494;
	b=OYdwYxyTsU+OhDBkbvEw5pIfknx+/N8yTLU14UdsObqjglqdlF+8Rks8AJzTRZYm7lFG
	 mBSSwLWIgc54waDlKp6vzGS4DSn8niPzm9NpHgX+8yRgzDvYy4Bwi5lZC+ZYlt6OZhSfd
	 wBZntRDt7DL/5NoiYW4oVz2AJ3DAlDVFbeV3xQi70njCUnQTg2NU/3n5VIbaqy7IRgCDT
	 2TJ/5LruyPXNjWMY1sXMxjHUnF5g98yFspEdrPKLLKYocKXI1Pli/AygLp0VRELSNKpXw
	 0ipMWtcjqBg0beu+t5lDIKocnubdUnb4v0bppar+m0m24nT50MnPnKS+F5pLdK1gubA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874494;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=bQA1IL5YOTU9LnXwuyoQ44qdhBQ/0U3YtEHe4qWNme0=;
	b=OuTFJomSKhPZRyaUq0iNPuYznGv1rR9SGbpJlqT98dyhvw/CtkD3rKkYMJz0bOBtZA5x
	 nR9BzuZb24HLcOvESAMeLqkR9GuHWudiznv9AmvBxhdEYZCq6CVvGXaODDZw7g/d2YB8Z
	 vhrhSfbBQfmKd5TE7+Yqg36EfIwndGQ7ORXUj+XdFTm5hMwTf7xbHLUJ7WzY94Do/rIb8
	 uoWKNEvpMZK+Ist8stmU7xJsa2EPfkRxOzRqavEBGxCMwk2UD6L6oR3tjfpcB0jj4iojj
	 wrtcsMFZ1tfmato1iLR9US5HUzpqB3Br9Asnas0zrMbADCTfpU9kadLq/ycTQ2CtqZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WpzYBA3F;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5D6606A31A;
	Thu, 10 Dec 2026 03:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WpzYBA3F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=bQ
	A1IL5YOTU9LnXwuyoQ44qdhBQ/0U3YtEHe4qWNme0=; b=WpzYBA3F5wKbF8d7xk
	sth6kHLRu86wiDLC7vgjr4mwo7jZzRZ7F9OR+SSEIKyJH/nm8pQ7z0Z/SFSDj4nK
	c5mwj49emYcdrLXca5eJ80D279K3IN07WPsVwKVzH4iRraKb+8tUxRMdVv3R61oq
	WPYs0avR349LIn+prJUHDuuuw=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3H4btIBprHdudNg--.41985S4;
	Thu, 10 Dec 2026 11:47:59 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH 2/3] fs/ntfs3: bound the fixed-size open attribute entry read
Date: Thu, 10 Dec 2026 11:47:54 +0800
Message-ID: <20261210034755.18-3-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210034755.18-1-shxzhaosr@163.com>
References: <20261210034755.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3H4btIBprHdudNg--.41985S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFyrWFWxKFWkKr18tFyfCrg_yoW8WFWfpF
	WDCw1rWws5Gw1Skws3AF45u348uryfu3Wjgrs7Cw1xuw45W34fXry0gr1FqFZYvws0gr4r
	Kr4qqw43GFyUZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRqg4fUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7g+k4msaIO+B9AAA3s

OpenNonresidentAttribute in the analyze pass reads a fixed-size open
attribute entry at redo_off:

	if (!rst->major_ver) {
		struct OPEN_ATTR_ENRTY_32 *oe0 = Add2Ptr(lrh, t16);
		...read fields...
	} else {
		memcpy(oe, Add2Ptr(lrh, t16), bytes_per_attr_entry);
	}

Neither branch uses redo_len.  The previous patch ensures that
redo_off + redo_len fits in the record, but a record with redo_off ==
client_data_len and redo_len == 0 is still accepted and the fixed-size
read goes past the log record buffer.  For multi-page records this is
a kmalloc()ed slab out-of-bounds read; the bytes are then stored in
the open attribute table and used as attribute metadata.

Check that the fixed-size entry fits in the record.  Bounding the
actual read instead of requiring a particular redo_len keeps records
whose writer left redo_len zero replayable as long as the entry is
present.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 fs/ntfs3/fslog.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index 7b02ed6..3dae638 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -4765,6 +4765,17 @@ copy_lcns:
 	}
 
 	case OpenNonresidentAttribute:
+		/*
+		 * This operation reads a fixed-size entry at redo_off below
+		 * without using redo_len, so the entry itself must fit in the
+		 * record.
+		 */
+		t16 = le16_to_cpu(lrh->redo_off);
+		if (t16 > rec_len || rec_len - t16 < bytes_per_attr_entry) {
+			err = -EINVAL;
+			goto out;
+		}
+
 		t16 = le16_to_cpu(lrh->target_attr);
 		if (t16 >= bytes_per_rt(oatbl)) {
 			/*
-- 
2.53.0

