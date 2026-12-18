Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589022;
	b=lHv4iKodPP9NsLqsK8UiuN+G6h2bALFNcEH08QQcgLd/BkDIEav0HNpDsgan2b56cGk6
	 CZPKfmqo9fKYK1F3jHlJrLqwanajz8aszAMeyfz505mpK8szJTVeUNb3Z3BjVFhsLs41A
	 Cv/eEidbxty9eRKBl5iodHEnxHgU/yseIkVQTDDXuZKMUQnwgn/yjzUH+bRsEkrWUJRDd
	 z6yZYmyN5gPD0Wz5tVzvOk3XPqC8CF2bNt6rMtuPnnKYjnnZvsKGIg8cKiNBd8Kp1MTVy
	 BKK8ParrY8UzECXDRmrLZCZhc4pwtJjMpIu5m1j+fl0+QCGIxqbqzCOE2ryEpt0MDhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
	b=SC3tpza3IFc8JyDeADlfRGMv1FKL+43MEnrknk3a29zXtqqeru1vBx4LgSO5Ires1NN6
	 1WRYmH8+17DEXuYuy22DTz2+fZu5TTL31vCXtI/I5IVSO1lSwZKwose/nuo0FhvXeh+UQ
	 qyUB1OkW0GePKrtZhytM05yVHat4wGS0zaRziguzjl6stixNzwJfHOZPyc86y20GKz7OT
	 N0c6ipqW6lbEddG4WA+6qWySk/Zpf4Mu2/CvUwTlND+sEKy9E8kmcudvaUORlK8w9JfqC
	 vKzntYE6sne8U7rW0c9sFdAcT5Xp+09sEcK9kvkozY6umvKd8aBPw331r83neXSEaTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T/L2EBUW";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A27606A334
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A27606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/L2EBUW
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f4fcfea5f2so1118385ad.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589021; x=1798193821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
        b=T/L2EBUWEAV1jNArHO1VwvzbWeNkq5ivtm4hwE3Gt2gLtwvPBqQtywXf0+m9z0qlbW
         hQ2crrws+WRu/zpn6uTptIg/saUHxWT6h95lEodDiuDT6hD7QVs2S3QKvx57QteQ/EzR
         GzQ+wpyaxVKpGBrAmFEwOF6GT0A72aURN/IQPXvQwef/+WZYjSVudTQdJtWSqIv4ubDG
         3eweQMu1N6ML5/ktspN5ksZ1paL5Swn/sjcMjNE9TCyZcJcLm+r51gyaVCM5UHXKJPqu
         6m1NGXlk/BcKax+YTF0zR+Wuq/xVH/OPkxxqdIXYbsXsjLwSNVMdR0gz4ga1rnk9Ix+d
         Pjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589021; x=1798193821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
        b=Xe9rdrQZA2EGPNPEr1GJj6g1ubWqP3e9vmkGzDa6Vq7czLKpxhsXi6X8cgAcqUFGt6
         yMNKE08f3WnJJl8iK9yH82StUk+6vlr/CAZOSBuJtL62n8F4zJE3Nd44k7BBZzQT8od0
         9+ub53aktCZI38m9yuQNojOGh4dIcU9Uvr0ygbvjcpA2QCpRMoF0NREv5lIe+xYGbd52
         iRm26q4terZOqiIGLv4x2nimRjz4HGqCn8RD5TteIFgenI9UW7aC9UYYiHWspsD2a6m3
         HehrZlLbrcg6sjrEY3j1ASRe6CR/n6oNfs1Wpndsf38AVhmuA8LhKItc/LUXwwmPlMDs
         32ng==
X-Forwarded-Encrypted: i=1; AL+hErFeAd+bVuZK7ghrBTRZ/ir3druhVFFv9Vd9FX5Z6JIhY2H5OFQWCLUECv22Qd7yR4hicm+jJNUkrFqpl+Jy@vger.kernel.org
X-Gm-Message-State: AB4q+uESr0r+qTTRvQT+VfdncfPm+CX+bSmBjSPRPJ7zMpH/vZYUhCv6
	lSKLMILiCcSWF55wm9AUFTGcDmDIIJiWrQuXn4RulzJ2Xej/mkZT8SNZ
X-Gm-Gg: AZFdTZc4y7Pk0+ploGB0VFdSDv5148zlFaXM7ozwRSGsxxt0CXWsr6avXrhFA40oESw
	bQ/jNCS+7I/6AVQR3zfnn3kD1qCVcPCGWfdNRPE6ir8zIFfgX1fuQ5T6di3douO0IQiWkJb1kMR
	Ss6lpEEvvNgwmFKyYQTWxsmFZaym2b6nhgmhbY4R7O0yMRiVIPvnSCiERvAb/aUFaYKgtB+O0y0
	tYbq6EvDV6lzFusPKqtK/D28Tz63TrjejvCn+himOWaMOv/ipF5la2ky0urDx44eWGUwMinPfog
	WyehYXNB3GC2miknmPuvf4C9swHdF8nhu39FW1FhAFovn0NDiPsEOyZAvbnsculV4YvzTe+AMGa
	1KmNd3XipoN/Te7yOTqAc+0snR5lFMEWs6ECJS0WZzX0xJzOj/bos2IhJvj1qLuOVNEHu4Y7gSQ
	hVJEmJeTxVjhojILkjJFPybvBnCFdfiLqQxL6xYGT9wFs8NYCYFHvzsbhTKvCC9JEAlUuLQEV9T
	CANOGr2wtY77yJJHENIU5BitFdHnv0qQj+tLR2TCZc7oQh5hcwSpmYc6gqreXgGf5cy0AdDGu1k
	vjlDicxrdnCfaBLxAeaucL+gi9/G7fn8GpDIqksvsyS2fguafWZMuVcIRxHecSLA+7r/m6aDeC1
	iEGViJdQNfMmyrWOSjkvs1ZRrNPBdzEnax9Ph
X-Received: by 2002:a17:90b:4fc3:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3b96ffb54e5mr7336146a91.4.1797589021116;
        Fri, 18 Dec 2026 02:17:01 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:17:00 -0800 (PST)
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
Subject: [PATCH 11/11] udf: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:02 +0800
Message-ID: <20261218101202.241119-12-zwwe1f@gmail.com>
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

udf does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/udf/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/udf/file.c b/fs/udf/file.c
index 02e9314818dc..a55569997f8d 100644
--- a/fs/udf/file.c
+++ b/fs/udf/file.c
@@ -251,6 +251,18 @@ static int udf_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return 0;
 }
 
+static int udf_getattr(const struct mnt_idmap *idmap, const struct path *path,
+		       struct kstat *stat, u32 request_mask,
+		       unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations udf_file_inode_operations = {
 	.setattr		= udf_setattr,
+	.getattr		= udf_getattr,
 };
-- 
2.53.0

