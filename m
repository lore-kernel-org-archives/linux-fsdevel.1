Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588997;
	b=HVTEIlo262c6Eh8iR8ITynL+qIFjZLVmnUttH6xioE2mXgRUKDGGvnG9mlwX6MyOrGVi
	 LC4OOx4fV8VubSTY6Fgk/F4Yzwf45NJNSUIGIABCX/aUCkF3H70+UNabgxSn4GFrsWN23
	 isqlfZoXsWPyqu9Bx/7/7ybztVz45dfFbN7kmrahdTCpQ7mmApFnRpZPU97hXg49jpDNs
	 5Kit+gCDZv4X/31v2ZmykQw/UdzrsryZPVOuJ94kVLOwchZtTxZivVXf54kJSxTcotdI/
	 FUwZdbPWEbU5hQoruD3tcks7LX8fpa4vdOSMJYgx9ApdGF9bnqEV5J+J3LiiRqnSKCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
	b=0AoIFeX+o5OzhbaUbOmZZfpUSBfUZZ6oOYIfVPIl05xSOQdN5mTHWsmuy97fyqUCreO6
	 oUj3j7EeZjb53mvkbzpsXhDcm1sc0pANFahFuuVdtxXmYSa2TN/6JlGYbON6ZIkbBT9Pf
	 yUlkW6dvVwyG/8hbuUxhRe+5qyz0fUT4wcW9tNAWK96/YmzcJdyKMNHqg4wZi0jpAVUci
	 TYUaJRNRH0swvshDu/cRDFBJqQ/r4o6iBoKhxoMaPUOsxBAGp0vmERXuQtaoFNv5p0qNR
	 zqeVYaLNT6/TOwTCa8KYjl2qGtly5y0UKzOiiHJuyFEEPUtrKPwP3wJYCuF7PAcVMvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7wWoGRf;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF21606A32E
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF21606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7wWoGRf
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f45de3b78eso3719875ad.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588996; x=1798193796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
        b=M7wWoGRforX3SGLW6KRcFkk9eob2m03cGBMoY5rf776Vgr4GkAaaQwdXE+SKwB8RBJ
         R9AqgxNjG6W4sWmtViRP+W9U36WjLCLQZ5t1OAamEONx+4hJyR0oxwONoVv52Sey4MCl
         ze2QBXOiwt3V+EGZnqa2Cv4mr0g+QXn1pVBWfpmD8/lBqdTPRDd/DsWL84+kmGgfqO3b
         g6NpQ/SFZi4EJcfSY4XK8aTw3lz9/EvBb8YrCtBPX0Izu55jn6GIi+Q/1IJLkJkbKwGK
         4mryXU2tHJ7StRSF02T5e4V5Ma7UsKrQ0LBkT7ZaCBdRBoebHUWGCWR8yajQp5tQxLY6
         oAoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588996; x=1798193796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
        b=u8fmWJKexOYcdlpfVEMQG5T9hPKKr3tccYOy0u9rCLWvgYHkXO+5uQg2Hi73RcPr3H
         TduAi62dk+kWQysPcM7dk9dkwRo9CJDGoKX8o3xTjvm+w0AbfKmAo6n1SirFMeTOEMei
         Rp9UfghSM+J/TLcFTsflVHxAMEum4SvCruO7eJftv0brnD4QKdmqwNBujwzmGNN8yyFN
         dY2Ien611t5uKZXFnrqKzn1RMj6nuWMPemyw3qK99MEAa+0nqThvc3Tw3Y2f9JFH8Jtn
         yKeSeJ8G6bae97Yfm4oY3eL08a8ljk6UPYd9XFb1XYlfsA4vT+pOaCPzzKRGD94zkmYr
         hTkA==
X-Forwarded-Encrypted: i=1; AL+hErEpEZE1pkixZVEu7fVXDNPNnHLViZ2G5kM2A4KMDG0sasccCAzRrhDgDHBlYHYuZfqFjZZQyNt8NTUKhuDq@vger.kernel.org
X-Gm-Message-State: AB4q+uFMMJy2YyM51PUs5hEjuqQoVz9GnjUhaaJWRDepGKDIXZBTAJbv
	kizLnRu4rFpQwnFL4uWyPuLxOkDnGUmFkGML+x4TowMAuDZBRRK5u2hf
X-Gm-Gg: AZFdTZdaCSlRdfNFe3/p7FkKKSRg+Ntj7GNHbWKr2DYjt8RQ9/pK6BxRZI9H2XD8DQ4
	k9wvccWLBUTabft80LrsrAIwx0CAEKs/IeNA7RJUbOUhOr5atxheMf0C1UXlVwSqYCAAZT/k6KV
	MVep8jZJI+/8XqqxnvSq1te/Z9cxwblqweBGsYVR12+HnxfGf5TjBHQd7EjAEqHXB3R6UrIPYrE
	Dt4hMPZb97KBvNEUBQKpOBqgjrPKjr2Ks7oynDI2iQIBzrFnnXogq8i0thnWbiDoj+ScH/3Ioqe
	yJg57uoFV8sf73BTgGDj6XBaycKP/fwL1YR7b4xeOBSX4Vt/uv17qfF3qn2kjV4btDnENdo6oEw
	TANrY80KuwLwupGmMoUBss1C8SECBmBYX1LjJedXzBrb/SvbG+xclpPDGuIy2nZp2fCrAfhv+0Y
	Nceg6fRBDMNAdzIvRU89IIOVchmPH6BBaefXiCS2Yi0ydmJoDsghR0av5iidUFrvN6Ym9w8pQU5
	bf3jkzEg0mwmjtZxH/oEqv30yJMoZeFUZV40VGeUiJNqQJH1oNXwWQFD6mbFCda55pBSZLMXj8z
	X9a975Y6auGb7fL0yZ9hbyoOhw2/j54COF54kQTlAeh4HgnK3ZXyQcPMjSSetfrOmOH0aG57xuE
	gGSzEwahtfqci66UOeBJIc3DsE7AHcnJZoj22
X-Received: by 2002:a17:90b:590f:b0:3ae:629:ca12 with SMTP id 98e67ed59e1d1-3b96fe7c6e5mr6702401a91.3.1797588996138;
        Fri, 18 Dec 2026 02:16:36 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:35 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 07/11] hfsplus: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:58 +0800
Message-ID: <20261218101202.241119-8-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

hfsplus does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Report the alignment that needs with
generic_fill_statx_dioalign(): the logical block size of the device, for
memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/hfsplus/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
index aed0866499b2..13837b4cb7ef 100644
--- a/fs/hfsplus/inode.c
+++ b/fs/hfsplus/inode.c
@@ -358,6 +358,7 @@ int hfsplus_getattr(const struct mnt_idmap *idmap, const struct path *path,
 				 STATX_ATTR_NODUMP;
 
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

