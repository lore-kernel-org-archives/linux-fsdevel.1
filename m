Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263836;
	b=RZWaGaaGtwZHSJmib59hfe5lliH9a/VrRzHGoGydHwDcxYcIsXO0uqJTR+JNuf30a0Jk
	 V9qJ4vYnMuTqLSgm2DivhVOQh0v+YhXUmr4WraT8TwvxZoagDcOWqaXMZ+RW0illfLdVO
	 RyGeCN6s9AdcakyzvPDSeItHZSCeNjzTa+QfCkccgeo5UQU5zlyORC9nSWkPra6cEENRJ
	 peMFeA78t0K0DqOqkXUXuB7l/v+4d7ksRHf+HiLddCSwlUTYa28pdGzMMgjhTeopONTMy
	 aQZJSV+RLvAUe0qoTbFSf3eM6QtZvE8xibmNqv3wxwJ8pWu/XPrM6g+sHHKh6Tz2U4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WdiygjzAqkYDopX+X4H6rx5OeZB5JuyX4pqxkofqRi0=;
	b=yIi7XqK/6j54V+BxT0+MjnK7BwiYVr8mfVrq1kPcKcXLqcikPxOz/QEz91QL0zhY7C5l
	 D6z5fZ7iYK0dhiT8aAB8sSApBEg+EJVybiIFHARRyeC4Apq8KbxQS+pYgBrs+gIUmVHHh
	 5ABd6GI6D4k7RG21FVYju+kj37++C1NZKHkGRWj+CFoYTEaVMOjb9IGLZLyouKqfx7TLr
	 pl5uGN36LImCYmRgI5P6oyei5Ci37W4noDLgFutfOtHsNi/WXdeyVgzCz9JCWi0XUPdV9
	 ovgctzq76rPmFkTq2TXCMm4LfPlDZOleT/aG5PeVxAG9KrbhI89J4gn9HiJ0yagJoZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kv0Z5Zq1;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522EF606A327
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 05:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 522EF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kv0Z5Zq1
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38d03109f4cso2256517eec.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 21:43:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798263835; x=1798868635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WdiygjzAqkYDopX+X4H6rx5OeZB5JuyX4pqxkofqRi0=;
        b=Kv0Z5Zq1GPCK2pXmhZkGoBGg/aVK90lLyM+mPd3+9qrYH46e+CNag186rAvecvdhns
         qfIRGZhhroTz/FW/s1f1KWSQYQCKmZd2ViYvcMp6WoeXSyqWgNUmmDPbZIz4vLaSjI4O
         uUJMtrCtMZ06waevFqG+g+eUxuJpeLlELetPQLypX0kSXiWrQAx0AOcJDYiOnNfLij2G
         U8QF47AdAN/G0BbYJriuR+DFNaV3DPPVA5BN/cWNxXUDPWb35IntUefqWMFV29s2416j
         KjT6fUc+d1Kng6ZLUBXjJUBHzJjZKEBRSudfLFHWuyU4+Yjel6O2g/yjs1qy8vKPPg7+
         QEWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798263835; x=1798868635;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdiygjzAqkYDopX+X4H6rx5OeZB5JuyX4pqxkofqRi0=;
        b=lyusBDLB6JC6O7NlpuGySubU0w6AWSmJ8BPEgO+Zx1hixT5YWjukaEIzTy8PkZyrbG
         sJOHiTsIzXJuzw3RXY5XFV4p/MpWlBdOuh2B2Wsaq+RLnpVG24+70e9HfKXr620btzo2
         tY8faJtk96F9xLpZCuLNL0aZQ/wqxzcYPTnmtVBfCnRS5Hnx9EoBhusvvDZEUFoBl1k9
         vgfawNcFzwQKyurV5rCFLlz0PFWN3HpwNyclg3wx+AbuogQ3ZlR97abR/U8NfE7/FCCL
         Dh6T692JfVqSW0B0zUYQ8cDPV0zP9Y2QFn+8i02NxXCj5QQl4hUaE+nth0BEYJL7i+wp
         daxw==
X-Gm-Message-State: AB4q+uGD06YGyrDSQaX8mBzYEnUjoqJ+FNwzvVf48+RnMkEcAKc2KAH+
	Ac4NLE39XDpFRXfi8WO/dEi58MULFdHbIPK+d78KYykzSjM6WTpVgPSFmAm6EFdFrJj/yg==
X-Gm-Gg: AZFdTZdf5FyDcoHHUU0+yQmSojHZ64j8cchgteYkvovADu6akoEXCvrRXNBjS/vNCIK
	wyMpgaF8pGFYt6QJxLcTw0Wde09lPbgyBZ40Tp8Uc1KAtzQZg/rER2SkuTimlxZKiWejYzRw/LA
	Fe7qvd7XzXuNnF6vdT2Ego3ZbHLliwPVto6a6O5XjpOiMoaK2Zh5RwkD7bKiqG4Bc8RFvxDYz/8
	dhPtUDFqX8rl/NJxBkeb5tueacLianFgX1FiwOkEejfp6vPHU30Ff4j8zQu1PO+CGRFHx9u7fPh
	ygGsHgVfvWiEev9btqL5MIwcyCNiemojRb/DEjEMlXvdpNzDGPoYZGefAeJXW6Zq2ykRccgwTLJ
	bwla3ZiKW6clGsWZ0C+8MMk6mjc165LBbfI+uJp/UOM84Rbq+Yo6FlXnieszPoPmXOqMT4cUXzV
	5BS1ycGoaCDgvHwB3etiSDdEpsteY0pWtaCzjaVSMMtlxck02k1Qn0/L5UxCwjuNN3QU9U/TK7e
	8AxJWHwzEf3282psY14zB2WYXXdRxzZ3B1WCNXJTqkQBhwQImSiSl78HWN6SCwbLc48tvN0fyf4
	bBxbADYiLmgcVoLYV4GXmJ1w/9IFC20kZMXwOebse7kO1bHVTdAdXHw2mAzG5oXxAf3wHh72Baw
	WTzbmDgkgQpU=
X-Received: by 2002:a05:7300:2d06:b0:35d:4185:5395 with SMTP id 5a478bee46e88-38b182a1962mr21792422eec.16.1798263835240;
        Fri, 25 Dec 2026 21:43:55 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm18234179eec.22.2026.12.25.21.43.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:43:54 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: jkoolstra@xs4all.nl
Cc: linux-fsdevel@vger.kernel.org,
	brauner@kernel.org
Subject: [PATCH] vboxsf: allow concurrent directory iteration
Date: Sat, 26 Dec 2026 05:43:51 +0000
Message-ID: <20261226054351.331796-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

vboxsf_dir_open() reads the directory into buffers private to each
open file and closes the host handle. vboxsf_dir_iterate() only reads
those buffers and advances ctx->pos. It neither updates shared inode
state nor populates the dcache. The VFS already serializes accesses
to the file position for readers sharing a file description.

Use vboxsf_dir_iterate() directly as ->iterate_shared() so that
independent opens of the same directory can iterate in parallel
without dropping the shared inode lock and retaking it exclusively.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Built fs/vboxsf/ with W=1 on x86-64 and i386.

Tested both kernels under QEMU with four vCPUs and lockdep, using a
local test mount and synthetic host replies, not a VirtualBox host.
With the first iterator waiting briefly for a second one, only the
patched kernel let both enter vboxsf_dir_iterate() concurrently on
separate opens of the same directory.

Two readers using small getdents64() buffers saw all 257 entries once
each on independent opens and once in total with dup(). Rewinding
and rereading also worked. Ran 32 rounds per case with UTF-8 names
and with conversion to ISO-8859-1.

 fs/vboxsf/dir.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/vboxsf/dir.c b/fs/vboxsf/dir.c
index b9c46c769..4212ef5db 100644
--- a/fs/vboxsf/dir.c
+++ b/fs/vboxsf/dir.c
@@ -179,10 +179,9 @@ static int vboxsf_dir_iterate(struct file *dir, struct dir_context *ctx)
 	return 0;
 }
 
-WRAP_DIR_ITER(vboxsf_dir_iterate) // FIXME!
 const struct file_operations vboxsf_dir_fops = {
 	.open = vboxsf_dir_open,
-	.iterate_shared = shared_vboxsf_dir_iterate,
+	.iterate_shared = vboxsf_dir_iterate,
 	.release = vboxsf_dir_release,
 	.read = generic_read_dir,
 	.llseek = generic_file_llseek,
-- 
2.47.3

