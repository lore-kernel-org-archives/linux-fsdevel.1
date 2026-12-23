Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066295;
	b=F5jp2wmp1l0KbdZ0d/zX+4Yfcj8DLuNvjMEj74K5Bhsp2w7Usmw2bgTB42qScnTJojYa
	 eJtQ7t5jn8MbdjfqD+CPvSWtqBdHmk2C45FHVkIxGcRDHwj2qi1xFKLzpEgHDWoz3vaFJ
	 MJI7yO9VMgDU0cdh3We9XjuKhNoXeoeVGrs3/KYZ1yGzmyDx7bTXcWC5XUS6xyv/BR35N
	 sDnj8F6HhD9if8+TS+rmmoYE31OwJMyzxKZKfIrt8b+7iiNpNgl6lC2NFnWc0tK3083L/
	 d8/ldSIQAGacjv2UhENAe0UrByrR/HBo/otakqkwA8YjYN6fBmAOB/s2xVSpgvMSJOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
	b=UQ5Tn0WOLpad2gMv9JbNckv/+4ROaQiUmVzYTbfUj8jnfJCIuaAAUpw8cu3WiuMX3aoM
	 vl3eN5Fv3oIrsCmeZVHd0s6KD52wqLdmAe9pGr39Dhgy+E71oQwiaM251HIjLKkPx6jj6
	 EYlmxEistt+0KUq9Pt3bDkn5vRG4C0R2pwGK9tFwRocUdu0Vierw4BEgIGWXqbmcntW0I
	 Wv/ihKempVX8t2P/fYwdKli0swcfOY5pIo3ptDihi5R3JmVHmGABE/OqnbeN9wmyJ2wXe
	 FtslCEJx7w9vcQLw/wrcMdd1J4UcY0zWArzg7k/tZvuNPry9TnB5JAIIXkW2q3K+CsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exkkeLWu;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81993606A691
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 22:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81993606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exkkeLWu
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-930c0f9c1b1so288934585a.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 14:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066294; x=1798671094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
        b=exkkeLWuQkle9E+uUSiWUiDL5Jdbg1iM1nAYwp8jrXwNRpdcNOs2rgVCqp8BKikT6U
         hn80t+vdTyni29fo/Za39Psnj9X39lqLbxcuXpFXRfv6UENL4+Nv8CAHD8KIgtKVUgfT
         FXJRma3C9fCrZlEEw8r7NpWFKtiHRaKnecieMprX7Qsaq92dWVqwUln2kn+EMRwpgKoL
         g6SQeLfmXGUhI17l1eJA9tEiYyc6tbQoq6UCWJagDbS0Bo02DeZNAwD8vwwFCnT+JfR3
         EfQVn/vY2xFYaKtUMRGUkO/NqpG88bVQjEW3sw9krP3DduWZ5nrAJerza8JoVjXUvs8E
         Fhrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066294; x=1798671094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
        b=AFyWphD+mGrued8Ug+aHEq2VCkFCknlrvGYbolhGt5zwikHhvaFGWrEvTCL6be17SN
         Os1lGiaQZyabNt/VYeR22LG7KSUYTdgz0qo/3LXUIl65Vrog5gqu6aVuwfYvcHs2FerS
         uAbdM2C0GcmIyN3/Yt96JxzL4dR92LrOK21WG8icnRLUYEFzSinagBoR5B9lvrfXQwHS
         18H/SmPbeCADrYR/qhd/h77q2qsPwaVFSnlWTfzaWvLPmC3eH1ZwbhpGIhI2Qn89mrfX
         HhwIIVl6IMI/7d08m0XtAqaq+peyqBqzOAtZ55JXxJDnLX4jXuIkEuYOZjWxjcPxE8Ij
         MXVA==
X-Forwarded-Encrypted: i=1; AL+hErFLklHywbjMA0NEG35cY+H/mAy4v423j9VlQpYWKjFNMqtHrYE7WKabx2XD5xTZGDJdGdV85S27ULjiHSAX@vger.kernel.org
X-Gm-Message-State: AB4q+uHIg8G8MDBoJj4dB4jl4eyfcEKrRCbXZPDR0JVUxMQRhxixwa/9
	U0bMgmTbX5lhx92+PhPF4Tf6FRrrSxemcuUSjXs/arUK7f25R/4oXstn
X-Gm-Gg: AZFdTZfITxu7Ff5NDflUD4igWL9RyOw4eUIX/ByG8bPgcnlhtSjr9qAnmYpj0k0Ca9k
	d+BzJN0y5qCtWO7kaVaRMJA9/UcKVZj91+oLcuksm85qXWLw+/eZ1Tjz6iIfBoVwm8Jh8E+QF3S
	f5959XHuSJ+TxQSOcwvU9CrNmdeq05IVatBb5B8e7NBZRE2WBg7JrZ7nOGKcJl7tGQSyUQ6DSz3
	Vb0FpgD+cvD9QVn0yzPhuDU+VQu1HP71s09SZx3C90CtN9QqW7xTiCStsGIGXIEBvf6Ho+MwG36
	/B6e2o3uoOYDAiBzohDi5rqvSQI6PB0ztgAr9EV9klKpmfGuC30GVrW6ReqH4vmX34DOFnYHqSM
	/3gowB5kiYlU/0AJp7JvnVdb+P++YYMlxcwnIM+ksFc0iLEKawGkJpGd2fhzLg+Hjzn5xAKtXHK
	tS8pTLB5GntSFuSun15hT13SylsErMqf/hhSy65BBnzjyWAKh/uuptfSHBSjYCESD7MFIuRYJi6
	m+xSmwyETKJgrbTP73b3FO7F5l08l0gNNtTHsFpTo0LD572RqB9q9aAxFry9hx/5/pjq65nZLNe
	hdvP1wR4VHd9CI63QGqXIYJ+W7lGuHCyPm77B5pBr9mFKOSn8Xoj+B26NaKlXyN3NS7nfd1Fenn
	JrxxMZzkFrgOqpXq7T9OiBYyrRA==
X-Received: by 2002:a05:620a:31a2:b0:955:7112:6f6 with SMTP id af79cd13be357-9562c0009e5mr1273884985a.81.1798066294446;
        Wed, 23 Dec 2026 14:51:34 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924842dca1dsm97576986d6.29.2026.12.23.14.51.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:34 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 04/10] nilfs2: reject directory growth beyond max file size
Date: Thu, 24 Dec 2026 01:51:15 +0300
Message-ID: <20261223225121.304-5-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

nilfs_add_link() appends a new chunk at dir_end without checking
s_maxbytes.  With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-bit
kernels dir_pages() returns ULONG_MAX, so the "for (n = 0; n <= npages;
n++)" loop can reach the page at EOF (n == npages) and append a chunk
there.  That extends i_size past the limit; on the next call dir_pages()
wraps to 0, so the grown directory is treated as empty.

Refuse to append a chunk when it would make the directory exceed
s_maxbytes and return -ENOSPC.

Fixes: 2ba466d74ed7 ("nilfs2: directory entry operations")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/nilfs2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 30e2ffc13a33..cfb51aeed3e4 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -509,6 +509,10 @@ int nilfs_add_link(struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > dir->i_sb->s_maxbytes - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

