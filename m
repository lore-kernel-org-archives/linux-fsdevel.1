Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911405;
	b=2/7x01tuDlpXVQkJwoBiKvHF58tuBIrf4LzcrXr/tszcUo27IuVlVLFaYjfAqTcWOwxl
	 VcN3sORH+Hhbdcimlcm10LwjHuc85RhFnLp3wc+z3di13Lf03X1RzK9O0Dr7Apx75V0FM
	 75WL4iUB3q5O6UV9lM7YpFglPbTA8s7m4BTOdVJxzcYyP5W2g9VzBC4fuepCBQPQ85Ftl
	 8KQz0wK/C7co0NpFmzqd/hzxc/VzForQAiq3g4gWuNdxK7kuTh5tHr5b6rlD2uBLh82Ot
	 wINO0jIxBiKigkpT1j4iLV3C67yhW2g7x/iE6bEeWjwfaginH9b/NBGH7SKCehxyUmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911405;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zuJUSKXmh1swPjLDR+pv1Gmz90f1UUDwyyh1IJWkVHM=;
	b=myp7pIUpMB2v3MwiYMuPpr44PV6He97Hcaix4tsrLH3d9oWr+Pg+/uaJdNopuYvp1rbA
	 GyOvjHUg/Mn27gBjKt1c6j+DPUwF3yLw+oz1TutU5uXmt8FOm4gIt/ea8vKnixp/Ngxte
	 hH6HmTaxQWx0saKf1R6WZMOfvV4tUDbAXm3o606i4jtaywOLRHHrLGbBsPFJlmLWg+9RJ
	 kxwM3kaTqgvwMm0+D1wWKRlA5Cu2bY7h/hHyHc4nyyGIU52HKgy2r6jeKFEPRnbA4YgS/
	 h3TnH2hKTFd1ZMqX+4u+3CC5ZyEXLp6GWJhELJU7YraDv827ZtB8rdYjw0zrPb0YIyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gt9tPK5V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11886606A330
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gt9tPK5V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 860F51F00A12;
	Thu, 10 Dec 2026 14:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911404;
	bh=zuJUSKXmh1swPjLDR+pv1Gmz90f1UUDwyyh1IJWkVHM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gt9tPK5V7LDawFc5H/cRcUxwv+q2IVAV270hqj0WXpT+lXrRQC3Itum9vac3Knpv3
	 3LUD7JDlTzDplAll5R0gTByqyQqn2dQ3RSCMZ/hBoTinmQDkv2z3WjrwMfrGp4ukRB
	 IeYchLIQ1iQcqrNOu3gP7FIRh0Ypl54QLQSZjdbYrX4NrNBDoTc4nWbW+4/MfqoGIQ
	 lwwtPu0QCi4rEMLlJGeTSrMvEgTULzq5zt5oxDPV6VWihjHjzDFlNM806sSR57xjvJ
	 5ObW6+TvDCz09j/UWJ1G8WwBrFIeK5v1NX4a6qaJqwLkaAlNscw0nURYwYAEfd0CLJ
	 sxeoJGLOmBxdw==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:33 +0100
Subject: [PATCH 19/32] fs: add dir_pos_is_32bit()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-19-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1341; i=brauner@kernel.org;
 h=from:subject:message-id; bh=z8AvvI4K0TuIthJR14lKfCn/U0gQqyhRXF1byY+FqVQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDuszSvQ/neYc2bx+UtR6Ep9MP0e6queW3Ro
 2TgKiAZBmSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw7gAKCRCOsFbVPuyx
 Lf16D/99W+Qv2cPWz2Vpk+60rNhuS05QT4mQZ3tvKy3FdFxzIilEke2YCLfxzCCov4mK9Efrse8
 CWnQ0MmgQwCLlRt4/rkyRpZUOMruMENJ8OoJjjqBlkyYFzCQa19LiG0NwvAwakB0C4iGWw4g50a
 C6eR7YICKwbZZjr5TNOB6Z05y6QhiHVR7JEOHIdUnr1+yjrCoEk+6tBNgtSGCBPsvV7ItGK+czl
 xcBxIM3CDRLS7YDczXrkMdT0E6I+EPkq57itnzK6pgXcZQB/k7I/NFDfN8a9OH2yxy4DQ2TGWOE
 uEc6f1BggGKIkocjs3uwPKCaq+8gdnO8YSudWOpGgQI2mzFoXxlr63VUtqQd9PgBYGKkw7tyxNT
 /IwPbNg5InjBSw+YVTadJL+P2wUXQya2n6T293ivbJDKimjqw2y8eD2zzbpCOmJNtFpKa8uvLhZ
 wAtQ4qnUC1IZzSh7KF6DU+crew+56MiW/AFYo5pngAHdA2YkCjWWGYX/zhs0nEYsX07L8SFNceU
 Lt1RHxc4d9V2I56Fg1BHxKSpNYlSq3um0vRhoqHI+I1361m+ItaR6vJKjK6st8hh7+b27QAvueL
 lTzigr2FiLide5r37XWsknOycNXxlnTKG97BqYFlBIO8NW/vWtljl/b/NJnS5IoufekdxByKNwj
 RPMEfMLluhdjpQQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

ext4 and nfs decide the same way whether a directory has to hand out
32-bit positions. Both carry their own copy of is_32bit_api() for that.

Add a helper they can share and that the VFS can use for the end of a
directory. It goes into compat.h, which has in_compat_syscall() and
includes fs.h already.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/compat.h | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/include/linux/compat.h b/include/linux/compat.h
index ad37ca617e65..f31cba5df64f 100644
--- a/include/linux/compat.h
+++ b/include/linux/compat.h
@@ -953,6 +953,20 @@ static inline bool in_compat_syscall(void) { return false; }
 
 #endif /* CONFIG_COMPAT */
 
+/*
+ * Whether a directory hands out 32-bit positions. nfsd decides with
+ * FMODE_32BITHASH and FMODE_64BITHASH, everybody else by the width of
+ * the syscall.
+ */
+static inline bool dir_pos_is_32bit(const struct file *file)
+{
+	if (file->f_mode & FMODE_32BITHASH)
+		return true;
+	if (file->f_mode & FMODE_64BITHASH)
+		return false;
+	return in_compat_syscall() || BITS_PER_LONG == 32;
+}
+
 #define BITS_PER_COMPAT_LONG    (8*sizeof(compat_long_t))
 
 #define BITS_TO_COMPAT_LONGS(bits) DIV_ROUND_UP(bits, BITS_PER_COMPAT_LONG)

-- 
2.53.0

