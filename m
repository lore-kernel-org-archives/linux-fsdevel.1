Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851083;
	b=P0DglLxUELvUL1Ds1xOAmoGbfea2DwQvy9TARZSTJv3r+0xSWbgCu491OCg1cCJCpJHF
	 oWd+HBM46UyMrWcFekH8S/FX3fa1b0e2LEy1lgGGAlsaysiRyuvOMYV0QxGHY5PwgvSIO
	 an3FLcP2gRXh0sTOSFHffrhkOBIzOrZ2a5F57XFIdiKwtEWuu27o4hj8nrCRs7GoyNA+r
	 qXA7YPn+L6TsLK7Z6mSb7jlBKwhDFOLzI8V6TTZ7HakAaoSpcjuPHog9TUpsG+IydhPl1
	 6l7tmaSgCwLwsZlL8au+E1CiukN0uZ0mMYaXxFNAuLYYAJHenXmFXJzRV9aa5G61h/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851083;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=83kujKmMLYsNS5q9Vvpy16Xs8k1NjJ6hFdq9ozlDZMY=;
	b=V/3qaUjfJ71D+Cq4N2lM50FCA4SmoOfXFMfNGCGSjLij7oPnArOQVG0Z5HTiFJcxZxLa
	 pqQOGbmwf+z6Ql/FRMmGxLGtV3LAa61uRGVN2pDcaM7bmf87JHrqP5yEdlU60byPMfl+N
	 Di+1sgxllPTHCpTy80DK/OM+ESjKHm3f3d6fNgAMNVvnAK9JP56NHD4NXHGBpryWxMqWL
	 iMdgIT45Wjq/otjRVA3YkOVTP4lCegzSUebGF14GjkeULPFi363QPbJHSb60doM6RNWWN
	 h0T5Sruh/Ic5FOIDgk2qUuv47mZHt2tNgahRI8MUiiI5wWZyusgLFnWRol1M8yFpyGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fv2GzwVO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3B4606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 11:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fv2GzwVO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797851083;
	b=3ms2N8AigO3MKg/ujiVHxllSNjinc/wZIKxHw0KLPXlcwNszM3OBNfWe/fw3KbcsbS2Q
	 KxP8LO84dW0L7loF2YIN+bsi5VVGqrKIP5IRI8Psc+/AniPIzlUOCgxnTB4GN9RxoxAr/
	 nRjHTG+thdeuPLnsaG/Z9B2PCAKY9Q2pVzetw/r3S5p4FMIArJbh51L5J7ZywlEwvHDot
	 OWUSLaMfcoVszNQuQi3Tbb/yAtziljFyi2WU3lPNGkOskCGa1HBhTJnf0ZseN/9k9Shyb
	 wCicn4r3+Alto4XZXCsVMcnABnr8pBiaoWbGerSjGhWipf3GWy8wKie5XTXMTQSjPbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797851083;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=83kujKmMLYsNS5q9Vvpy16Xs8k1NjJ6hFdq9ozlDZMY=;
	b=wrthpVDNHTptz+ghZ0S8tYdREzbEQwRj+LDqzk3tM6vVHPXzgp+1bZyU0ebrs+kzMRTN
	 kimXGRAX/jZchNv6SM5kuk0L0PfOR+PUbJa67tUyNb5z34m/ZPXjFh5o/piyHZY7ivbof
	 uAvz0WaF4JbVYvog6DnqNvhiRS6m0dtUEjzP0X3/lY3vg7xAGNGbCDk8/m/1x8047+s9o
	 U5OHQW+yspC6phr+3yLrJtJReToDugNrVsxA/VI1d19GFHF4I70UcAVGlLXZu/wooC/7n
	 ZcbabRVt/Dik4DtK+wKdRO6I59tvvNjd0PnNDriWVQ4rRvKC5PAo1JfZCwlJz9fiD+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ABBA81F000D9;
	Mon, 21 Dec 2026 11:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851083;
	bh=83kujKmMLYsNS5q9Vvpy16Xs8k1NjJ6hFdq9ozlDZMY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fv2GzwVOock5i/DNrPjTEvuvNlri6lMb9Vs6CSNhA3cKQgVHfbmIgRBZERlYUiDn8
	 KmxanG05j7pHJkqGgcASrpmTzY0OSCW6HwgknhYiDxkLnovf9OAtKbjN6ECLlpL8bT
	 WPRS+yfvhJV1lphl6lmzqnpSy7osXWfMssi8Mg40RN9ZhkzYcQy5qxSPcF+eZT+nhC
	 AR6WQ/VkOm875ryzId+HvRhzCy3+oJe0PXTWfkcFxw7fAxNoj/zgH/Qlq6y3Ty5AV+
	 /Z8AdYu7iMECQTSvRpchcxcKr0c1NNo9LjwxXIJOSxOf+/TJjU00yu6BUQoRlx0vSC
	 lBpcTzWv5rLtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3CFAE561CB;
	Mon, 21 Dec 2026 11:04:42 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 12:04:33 +0100
Subject: [PATCH] fs/select: iterate over set bits in do_select()
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-submit-select-set-bits-v1-1-429c69969763@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMAHKWsC/yWM2wrCMBBEf6Xss4smVC3+ivQhl41dMbFkYxFK/
 72JPg1nmDMrCGUmgVu3QqaFhd+pgjp04CaTHoTsK4M+6YvSWqF8bOSCQi9yLQpaLoI+eHMden0
 eyEOV50yBv7/j+/jnaj6r097awhohtNkkN7Wq4XEJgjHiTDnAtu1puwR3nQAAAA==
X-Change-ID: 20261221-submit-select-set-bits-dfda784258ed
To: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797851081; l=2893;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=R3+OOcV1Zw7egUMzxYDPZ3JwG+cOgLUHKh9s5abP5AQ=;
 b=/D5vY2jhZGNy//GJKRL++RM9h0Cm4qQx95xt3wVsmBlH8uAK7BeArNGrrG2j0nLc+HKYn2rVs
 vgypgkVU9lKCaMe9s4M/3gVkprFHwd3+3Uj0tVCd4Ojqlm0kS+1jBmu
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

do_select() skips empty words, but scans a nonempty word one bit at
a time. With only fd 63 set on a 64-bit machine, it tests 63 unused
bits before polling the file.

Use __ffs() to find the next descriptor in the union of the three
input masks and clear the lowest set bit on each iteration. This
keeps the polling order and leaves the individual masks intact for
counting events. Keep the nfds check since the last word can have
bits set beyond the requested range.

I measured select() in a single-vCPU x86-64 KVM guest pinned to a
Ryzen 7 9800X3D, using GCC 16.2.1. These are median times in ns per
operation across 24 pairs of boots, alternating the boot order.

                                      Before     After
  16 pipes, one ready                    558       358
  Pipe round trip                       2971      2789
  1021 ready descriptors               12735     12610

The pipes use fds 63, 127, ..., 1023, one at the end of each word.
The first test uses a zero timeout. The round trip includes sending
a byte to a child, waiting in select() on the same set of pipes and
reading the reply. The dense test uses a zero timeout and fds 3
through 1023 duplicated from one readable eventfd.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 fs/select.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/fs/select.c b/fs/select.c
index 95d76531015aa7..89b80b22289fc6 100644
--- a/fs/select.c
+++ b/fs/select.c
@@ -516,24 +516,24 @@ static noinline_for_stack int do_select(int n, fd_set_bits *fds, struct timespec
 		inp = fds->in; outp = fds->out; exp = fds->ex;
 		rinp = fds->res_in; routp = fds->res_out; rexp = fds->res_ex;
 
-		for (i = 0; i < n; ++rinp, ++routp, ++rexp) {
-			unsigned long in, out, ex, all_bits, bit = 1, j;
+		for (i = 0; i < n; i += BITS_PER_LONG, ++rinp, ++routp, ++rexp) {
+			unsigned long in, out, ex, all_bits;
 			unsigned long res_in = 0, res_out = 0, res_ex = 0;
 			__poll_t mask;
 
 			in = *inp++; out = *outp++; ex = *exp++;
 			all_bits = in | out | ex;
-			if (all_bits == 0) {
-				i += BITS_PER_LONG;
+			if (!all_bits)
 				continue;
-			}
 
-			for (j = 0; j < BITS_PER_LONG; ++j, ++i, bit <<= 1) {
-				if (i >= n)
+			while (all_bits) {
+				unsigned int fd = i + __ffs(all_bits);
+				unsigned long bit = all_bits & -all_bits;
+
+				if (fd >= n)
 					break;
-				if (!(bit & all_bits))
-					continue;
-				mask = select_poll_one(i, wait, in, out, bit,
+				all_bits &= all_bits - 1;
+				mask = select_poll_one(fd, wait, in, out, bit,
 						       busy_flag);
 				if ((mask & POLLIN_SET) && (in & bit)) {
 					res_in |= bit;

---
base-commit: a7074f67f842e58e67310f62c9c6cf7f575798ec
change-id: 20261221-submit-select-set-bits-dfda784258ed

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


