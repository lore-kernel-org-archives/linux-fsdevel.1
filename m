Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951207;
	b=bgRF4Y7dUTqPHChz6AkGyIIVeG2UE4BS8galf3Hpxz6wkNSvbzb6RmXwW0CI3PkDJZn5
	 ptml3KhsFP+Qhx5XdDdp4b6Nn/QRbTAE51D1JvK+q3mTYGtxlyS5W2BOYL0a90iZsj1ju
	 /Rs2LSWIWond86OeJqVAvTf1PfxFpJ3rmApZBFCnzDVJ20U2gyabgslBu9/4/tbkEnBm8
	 Eupm8BUTCuwMuP5L53iytpAS2enoo0UWEV5HS1WrnYz0JMymTKwm716/cOskNEJglfTLK
	 URGUGi5/M/hfC8WPACrx3Jnx9K642F3wsonbrQTm8gJ4N9KcahBf5tTQVxxOBRvNruQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6pA+XWSzDk7V8ybBzf+vRu1QtsAqthOh+kM79MyHMMc=;
	b=uDkbeuEub5Xr45BYtu/JhBHHaEuTL7j0zxA32v1Mn1oLAId70ID9urHbKM4EFmgaOhCF
	 TY5+p/zYhr3DJ4b7Ausu1aBq6WSwL2PPAdAKrAg1ywGcicoXL04B9M+SSePKchFxVI90n
	 Hfa1udXx59mVMdddJ+Whb5h08J5QFuW3emiEgyE6cdm4MThfF6Yka1C9jnyhncJca8NZ9
	 qsS4POtcTSTEM4BP3LZl5rT9sxk8jEht+d4ljb1JlbMLQjBx9NlGsb9PgzS30yAL/EogD
	 ModEENS1yff/HQXVnr3KbgquDJFFBlKPvu8BiK3fBd0WcBWVoJ4dNp4icGzER7NoJfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WX3EvMdz;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D737606A33E
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 01:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D737606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WX3EvMdz
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4e18369c8so2634557b3.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 17:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951206; x=1797556006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6pA+XWSzDk7V8ybBzf+vRu1QtsAqthOh+kM79MyHMMc=;
        b=WX3EvMdz6C0cuStaTeb/REL9kT1fofMgJconxxqZC1OyTR8z6Wa+shY7icPMALwO70
         wRsQzaQRKkqTmv3J/DCvWNt2lqibO+IcYpJidufzg2B/BrEFJrhWEdhQsk5gABiKwoZq
         uO/YR1TabaPMBO+vHE6UvfwquMFPzudeOSIGSngLqGP1cjRLbYQzuDCFSw66JwlpgIz8
         sHhUAYT1zC+xMu+fpb7iEikViiWUDSoluUNYKgRGrGMqY0GzMRu43aeLcOMQZ6WAvKc7
         Gqi3BPLYy8IGqlhL4qT2YqbanTai4b0bVKEMUe4GYlTqN/bgP0vHcXslOlTwMNzS4qeN
         gcfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951206; x=1797556006;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6pA+XWSzDk7V8ybBzf+vRu1QtsAqthOh+kM79MyHMMc=;
        b=noeLvXQ8BDXzwQUuCUf+L4ELYEchrppscEp6KOXoGze+KYYuDhSqf7iAgjaUZJG+eP
         inbsgLyKA5xYGFf+ZAL3D/G2cXK9Q+YJwXq1KNT44fvaWTDzdS64dEuWsIohCokCBhDJ
         NWYvFgNhFo6Az7StO4/rSziwZuqwmmkH+VEbZrPg1C3LuYAQI9GNvYivLLaz2jdphoHN
         Cegb1SeFwLQjHTZpdSNN5z/lfE7iH6ohn0I/Ua8ppPZMmSHtrtA0m12HVTs5s2WutTgH
         wMLg9zB0IBJ9QomOakeKEai88kO1nCQjAoqSOuke98MVD5ECN9Gd/M4MrWKlwPAm2ktS
         I96A==
X-Gm-Message-State: APuU4Z8uTMPcgaJPJZOIvPVfO2srC77VgOFXQDN2Rp6zQRfTJUjdE44k
	9257NB2LxAryGgvaJgv6cA+K3Z491wF0JevVca/KW/O5etBHzDzecuEw+5iCn+bAV3A=
X-Gm-Gg: AZFdTZfdYypxdha+cYUmvvoO+78YlKrg7C8+ny4fGDS6NJ3Wgtf6goZX7tJi7aYPc/8
	VS8QnJ9DWOGFAwHIDhIKPC723upv1UkIWrniz/XZ+4vepH1tiHlzavl9HX6Mcjx7fBVWzeEDLVB
	0JwIDIXxTnyyoxt37Xk1NgpTaCf/bhUuEypoXIYtDpOFYlPEaX85aJ7TUXP3/2MhN7yzooW/NSE
	VWZ6IrYJJU7+9KB9BOqveSAujtxzfknxftxm1JwvoCcas1sW1ER81hj9UuQ3ndtsqhOCh/iUpG1
	2+BG0rqoliZFqCeiH3b/mmQPLXO1Tq4jdXxyHtkv/Ju7mKEl9BbjFjLt8QpaT/SjydaP1Fzxl6i
	9uCU33+h0s+T39i6LzIwhHZWCLeHXhFNfv+Jsr/JJHJIqW6qF7RlByyZ4i3S0OEYII00ljHETYa
	NkuK5ko3HrZgsc2uGm6TozYlUBxEeiaJ8VA68deJZC0I06N0T3NVEHQlu7ZwddvjEd5H19SUjZN
	mk62MedQqjBH6ZL/5E6qpkQ7UpWHxupA5v+SCHRfxEmpEF1JtVBv8JxwZ7MIA1T6eUsN3HthTWb
	8/krkIbzy+HSEJQCk7iTnqcXBBSnackxzck6KCEsSzXLuyQUI6nCQ0PjLYwG1kgdIf0aYZRet/6
	tJb6O1lz6j118dPXM6J+QSZPMD3SYCNMlm4uJEx6DtafZjSh4TxuEFhL4CAG4h6MDT4ILBHcPqJ
	l//2tmZtfUaWNWg8ZX
X-Received: by 2002:a05:690c:e21a:10b0:8b1:8aba:b011 with SMTP id 00721157ae682-8b75eb02f90mr3101747b3.48.1796951206371;
        Thu, 10 Dec 2026 17:06:46 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:45 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	"Darrick J. Wong" <djwong@kernel.org>
Subject: [PATCH v6 01/11] iomap: add iomap_dio_end_io() helper
Date: Thu, 10 Dec 2026 17:06:23 -0800
Message-ID: <20261211010633.502503-2-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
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

Several file systems implement an almost identical ->end_io callback
for direct writes: if the write succeeded and went beyond the current
end-of-file, update i_size and mark the inode dirty (for example,
ext2_dio_write_end_io()). Add a generic iomap_dio_end_io()
helper for this case, so that file systems don't need to open-code it.

The helper updates i_size without any locking of its own, so it can be
used only by file systems that issue all direct writes extending i_size
under inode_lock() and wait for them in the submitting context, for
example with IOMAP_DIO_FORCE_WAIT. In this case iomap_dio_rw() runs
->end_io in the caller's context, which still holds i_rwsem, so assert
that with lockdep_assert_held_write() before i_size is updated.

The helper is exported from fs/iomap/direct-io.c rather than defined
as a static inline in the header, since it is used through a function
pointer in struct iomap_dio_ops.

The first user will be HFS+.

cc: Christian Brauner <brauner@kernel.org>
cc: Christoph Hellwig <hch@lst.de>
cc: Darrick J. Wong <djwong@kernel.org>
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-xfs@vger.kernel.org
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/iomap/direct-io.c  | 28 ++++++++++++++++++++++++++++
 include/linux/iomap.h |  2 ++
 2 files changed, 30 insertions(+)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index ad041ac3252a..6b8497b47879 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -111,6 +111,34 @@ static inline bool should_report_dio_fserror(int error)
 	}
 }
 
+/*
+ * If the direct write succeeded and ended beyond i_size, set i_size to
+ * the end of the write and mark the inode dirty.
+ *
+ * i_size is updated without any locking of its own, so a file system may
+ * use this as its ->end_io only if every direct write that extends i_size
+ * is issued under inode_lock() and waited for in the submitting context,
+ * for example with IOMAP_DIO_FORCE_WAIT.  The completion then runs with
+ * i_rwsem still held, which is asserted when i_size is updated.
+ */
+int iomap_dio_end_io(struct kiocb *iocb, ssize_t size, int error,
+		     unsigned int flags)
+{
+	struct inode *inode = file_inode(iocb->ki_filp);
+
+	if (error)
+		return error;
+
+	if (size && i_size_read(inode) < iocb->ki_pos + size) {
+		lockdep_assert_held_write(&inode->i_rwsem);
+		i_size_write(inode, iocb->ki_pos + size);
+		mark_inode_dirty(inode);
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(iomap_dio_end_io);
+
 ssize_t iomap_dio_complete(struct iomap_dio *dio)
 {
 	const struct iomap_dio_ops *dops = dio->dops;
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 5254430844b2..fd34caf59270 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -717,6 +717,8 @@ struct iomap_dio *__iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 		const struct iomap_ops *ops, const struct iomap_dio_ops *dops,
 		unsigned int dio_flags, void *private, size_t done_before);
 ssize_t iomap_dio_complete(struct iomap_dio *dio);
+int iomap_dio_end_io(struct kiocb *iocb, ssize_t size, int error,
+		     unsigned int flags);
 void iomap_dio_bio_end_io(struct bio *bio);
 
 /*
-- 
2.53.0

