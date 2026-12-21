Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867641;
	b=O5gDhR5LK78+n1YuOfU5WQVLsAV5elORhtMlS9ofOO2w+E9bOfU+kq+84tDk6tmZsZB3
	 M050UrwpwAJ6O3eKQJvk+B24mSdZm0FSkAngOWh+JKvXsG1KRcCNa6pen0WKn7TYp8u4R
	 nJZGfqmXDlzcHCJ/spwd+SJjvWrxT2PyaKmnv1qhc7UdjNpPwZ2y9UpbbPxPokxKbnTW1
	 Rp323dng4ZflivRH1yRdsQOn0EqENOsc8ErSTuHymICVHiNXrjlB9EMyXXezsfVIAH5O7
	 M1ZsY1emDulbOYhXo6n9wKXL2y080ytboKxt88kJjPl3IVbCNL1WQO6c+MeVerVKuNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vsO6+q87nYVtrFkH//+3PC7WGATFPdxtuLnug+SeQZs=;
	b=3On5BNlqZW2erA9Srw3pfpof5Pq52OrBJwI8WRqjaNoHhwmc361mTsO3d/LNUI2Vj9GH
	 dzJyBTNgCqFix+dL5TEi/t9y+dVSKj0GFJtE7fKli0Kc6VCMO+2F5xm40hFAujeudFoH4
	 UjGoAmkWPetE/9rLSuHRG9hcQwV3zldShGzs6FD3ETTrrY8622S05KgjooM9bQcs5OeJw
	 /SpjH/uxgwx1HmEUvYC3taAAt5nkhTVPUTLpI6Gevm/2/xBVLkdQB7JCQ7nZAVs8y48BL
	 7lt4oemN3iPX/qQYbErdC0GMoUnE0nyhYcmfhAHgbElNjE3BHJetpHmrzF2jCd0sW8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWCr44vd;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CF4606A689
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 15:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CF4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWCr44vd
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3be89e2dd94so15493711fa.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 07:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797867636; x=1798472436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vsO6+q87nYVtrFkH//+3PC7WGATFPdxtuLnug+SeQZs=;
        b=IWCr44vdqcJRF0c/CI+EKvvqlXNkLp11PX356BNMiFomTivWVKDxZ7cjGFL/1B4DYq
         zjH9A7PXaNeP+3ZHcPGxYCOKt5A7kHBgPEjcur0Jw1xVYMAQVSK3spvOGq8aHv+TkaCr
         DAsQZgZnWNB2skrQQQgEP5BXSHcizQf8apAiUjm98J3zRjSR9f1NREees97IlM6izAuH
         0CkyyRdLy99XpWmn9i5xI0XbpqpXvFcGT2KmM39DmqaJqRzA3kaC+d35OUq6PF9r0ooI
         rwg91MPdTue1k41XTbfMBUNttyPUNcxZa+OSvc/H4vcu/UslWpx0Wf5F9HHlVznS3qMN
         PhAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867636; x=1798472436;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vsO6+q87nYVtrFkH//+3PC7WGATFPdxtuLnug+SeQZs=;
        b=SkG1bjuB5MqEnBfnDqQV6cAdSDJBDPCP1xWrGfEpkQpa+Ic23dZLJxh00aZeKrk19r
         3TkI6IMoaS96UuhM8i2xiQtEhdfKQhFONUVZuXgwLjlpnoTVvErmjLZpdtR2rNKPFtr4
         qY95zWFTyFJq00ue7zBg8/fSZgleulbVwcdGwgwLVk3frXdJtZfq2XMiKZjyBZg1ejH+
         +29qM49301gdEhg2nL2cHJKkg9vmK9CZn5muqb3L+27jfslGxSXUA9gIxPR6Y9Rvcdmy
         xNPJM6E/8Nk89iAYVmPS4wbo0btElcPjYuyfwkMS96iOH6+w75guZIkUgnDyy/kt9xcE
         4Ymg==
X-Forwarded-Encrypted: i=1; AL+hErGlAnni4VxJVrNQgGCRQDKIrxblks29YbBz4qwjza4uSGGzg4mkBqgUqWLFKDnLKEMNZIIqSUUKq1c3N0y8@vger.kernel.org
X-Gm-Message-State: AB4q+uFDRWt9MXL38+2/IezxySPMb5ZIzeDSPMwnKeMV/8/ZMJoazmp/
	ThJwCILv7GsU1cyRR6DCddJJNB+7jAL4bebvLiLlUMhHTN6MZWuwhx1/LyLq8s+b
X-Gm-Gg: AZFdTZeEfclauF1hcLjNoZLP88T1wq1niKX3ua+WAgnjOZV5okNsck+Z9Or5WPXbU5B
	/fgXVW5jEU6jwX9Ktz4Awf0ecXebjUcVgBTvSqH3UtNG+fXAVbHmVcfMjql057QeSYFN2qSaAKq
	ZGcgz883EKellMV95pwA/rmZ/Xr2zrSj6+O/qEO30zthlg3b2dUF7nORI61QHFdEyk7+dnkBkG6
	G84FehThI8JIYFa7tpGGKU/GDILvMqMW0wekMll863afy1lidP12gbaRrevJ5D2ZSqHmiO+w94g
	kxzzfGK2jPjjvgDV1PVMICXBUx+P6+9lKmwlcUFuhteiAQ6o4pvmBw0M0KhammKFsC/tw0Pyx9L
	tqbBOaXj/CyuotsLgWUkJ/ANuZYsU7lCVqRL7Ka6M/DPu/ufeXoeDEPtIjriXQodOn/ns4UWmBo
	PlYaSCfY8a4ePlGdaU46EzS/l/kduwLFZJs7gvhNdlJDdSeuXfnv081TDEIr/1+KXg9sMxFTfqb
	NFHrEFsCqcdB56ZwMPRXxaLerJ184aFFNztkzBnAX9k7HCw01TjxH2ChzACFeo76vW8m4qSgexc
	M7WSgcYYxJ8qq1I+xDEHhscRctocAZbbwz4LQsbQJafPZPXMZw/nNnFAeODIMER/A5Lx5qZ6FfS
	NI31LAfJnPLHLF325GNZy0iipInACklO/TnPHXhLUuJFn3jZ1PsCV4U+HsB7vZW+xuEiqaJWfMb
	eQkJsAEl38+gu0o+WS8YgF5LVlQY76QMaUpgpGeIMI9wEnTLUIs7N5Gz6W4BIKAfLLjECL8/s=
X-Received: by 2002:ac2:4e05:0:b0:5c3:a802:4056 with SMTP id 2adb3069b0e04-5c580a38a0cmr1569419e87.35.1797867635339;
        Mon, 21 Dec 2026 07:40:35 -0800 (PST)
Received: from localhost.localdomain ([181.116.91.254])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a85bsm1489110e87.72.2026.12.21.07.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:40:34 -0800 (PST)
From: Taras Yanchuk <fotofiles@gmail.com>
To: dhowells@redhat.com,
	pc@manguebit.org
Cc: netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH] netfs: Retry a buffered write if the source page was unmapped
Date: Mon, 21 Dec 2026 12:39:47 -0300
Message-ID: <20261221153947.57381-1-fotofiles@gmail.com>
X-Mailer: git-send-email 2.45.2.windows.1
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

netfs_perform_write() faults in the source buffer, then gets and locks the
target folio, possibly waiting for writeback, and only then copies the data
with copy_folio_from_iter_atomic().  Page faults are disabled during the
copy, so if the source page was unmapped in the meantime (by reclaim, page
migration or automatic NUMA balancing), nothing is copied and the write
fails with -EFAULT although the user address is valid.

generic_perform_write() handles the same case by faulting the page in again
and retrying.

This was hit by QEMU using disk images on a CIFS mount with cache=writeback
on a 7.0.14 based distribution kernel.  Under heavy page cache load, a
pwritev() from guest memory returned -EFAULT out of netfs_perform_write(),
with no SMB error, and the guest was paused with an I/O error.

Unlock the folio and go round the loop again instead.  The fault-in at the
top of the loop still returns -EFAULT if the address is really bad, and the
signal check in the loop keeps the write interruptible.

Automatic NUMA balancing alone is enough to trigger this on mainline with
plain anonymous memory.  With the patch the error is gone, file contents
are correct, a write from an unmapped address still fails with -EFAULT, and
one from a half valid buffer is still a short write.

The cause was found, and the patch, its description and the tests were
written and run, with an AI coding assistant (Claude Opus 5.5), starting
from the QEMU failures above.

Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
Cc: stable@vger.kernel.org
Signed-off-by: Taras Yanchuk <fotofiles@gmail.com>
---
Test programs: repro.c drops the page table entries of a valid MAP_SHARED
buffer with MADV_DONTNEED while writing from it; numa.c uses plain anonymous
memory and threads that hop between CPUs; verify.c compares the file with a
model in memory and checks bad addresses. I can post them on request.

Mainline 64d0b2eb8742 with PROVE_LOCKING, CIFS mount of a local Samba share,
VM with 8 CPUs and 2 NUMA nodes:

                                          writes    EFAULT
 repro.c, 10 s, unpatched                 646692     52711
 repro.c, 30 s, patched                  2088491         0
 numa.c, 60 s, unpatched, balancing on   8903460         6
 numa.c, 60 s, unpatched, balancing off  9978744         0
 numa.c, 60 s, patched, balancing on     8650522         0

The NUMA scan period was shortened to 100-200 ms through debugfs.

 fs/netfs/buffered_write.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
index 42ca521..f3a6bab 100644
--- a/fs/netfs/buffered_write.c
+++ b/fs/netfs/buffered_write.c
@@ -358,6 +358,14 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
 		written += copied;
 
 		folio_mark_dirty(folio);
+
+		/* If nothing could be copied, the source page got unmapped
+		 * after we faulted it in (e.g. by reclaim, migration or NUMA
+		 * balancing).  Drop the folio and go round again: the fault-in
+		 * at the top of the loop returns -EFAULT if the address is
+		 * really bad.
+		 */
+	copy_failed:
 		folio_unlock(folio);
 	retry:
 		folio_put(folio);
@@ -384,8 +392,6 @@ out:
 	_leave(" = %zd [%zd]", written, ret);
 	return written ? written : ret;
 
-copy_failed:
-	ret = -EFAULT;
 error_folio_unlock:
 	folio_unlock(folio);
 	folio_put(folio);
