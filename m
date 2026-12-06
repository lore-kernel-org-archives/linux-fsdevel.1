Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590612;
	b=s0RXGmmo/YSKg2pkne6AShu8tEssrlU6kVzIZJc7SqtkZeYW46Kfn9jWScccC8uG+o6S
	 Dpxvmdt2iXhphIPmrogdbH3LW92b5C4zbYcRYAYmvs4Y0XIgIqn2bcKiS9mSg1BpyFXY/
	 9x6osMr4WY6wxa2Z/4QzE5KJU0fvEyZN8AX0Zo5I4bY6gkZ+G6wPPDWHeqqJzG+XO77ZV
	 MOqTYuc4ykmNCorCCsLZv2uGaOW1ZO3jb2lii2RJ4gtR6CQeFWU91bbFh5yd1Z3nuUOSj
	 MC0wyHGRG1wPWFcvYUUsMn599ipzxkaQ43HIj02Jc4MhsI5Quck9bcQN0OBvMkZr/Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KeuxKrNv9oxqB4H/U+AthR4Wl1A9U2wYNferE1y4j8Q=;
	b=U/aOd5mIhjkklisgOaQ8ra5C2Inr5WgMrTMuzXszY+S62i1wyFWMTZ1U9QGVf6LRrIRx
	 rv6UNSt4NNaDb66BuWwD4ih4qNoA15N4A7nY5M6duM9FlYAA6jKvXfgxE7XFukTaOc80/
	 x29eylTMZDLrUDIkfM/gk/75YSx/wtKwzgsxgmqRRCUI+YboqZ7kpN+LKPOydEhv3W+C6
	 dsl+23sNNrczcmAok3zLz+XbYg8xuovC6BSTfLhO3VXSIm/9Ov3MeWnKMty73SjS0ohIR
	 Mt/jmVPoulnETeTndr6qnaDuB4AoW2QIYzU5udscG+MNZmReh38ySpX0HaLNnNsSg8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9n9+BDh;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D172B606A322
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 20:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D172B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9n9+BDh
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5df1f13so3217998c88.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 12:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590611; x=1797195411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KeuxKrNv9oxqB4H/U+AthR4Wl1A9U2wYNferE1y4j8Q=;
        b=T9n9+BDhX5cGVJZOAGtp/EiO8MwZSu6EG66Ek3zD+4kKiLOSO3L4EudMsd6jc7aqN8
         Z5mE1ruo7e3mGauStiPeHuHj5ruHx6RE2X+svhdxKpNG0nubKhrrEHwDdcsBuOKTjVHD
         JyzveuF0NTRY+tIgUbc+1bAfHOZu+y9ZimEZRlH+fUd1YakAuKiCDPZkF57hDwvTVLRS
         BBmgmzftx+APurJ1s9vqrVx+mu0rMh1hPTl0w3VYXpVguuV/WZZIwd6yVzM3DwcNazBa
         3UnvU8QPyzlVJYKhXzNmgLqrXwZE5NlBHWyWvnWVkE1SOZujKBS2Uwd3MpHAPKzm0E15
         077Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590611; x=1797195411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KeuxKrNv9oxqB4H/U+AthR4Wl1A9U2wYNferE1y4j8Q=;
        b=ysNjOy+EmB92bNVWOQe+XtipvQ24bIsbuTnPcmLmn9mwjbl6gZuU6xBCJimV/rN77s
         4d5OxV6BVi1raQyo+c2jm5EsUt7JcDaKR46tqUc0zaW0z2jmikGTnRm1mqdLtSV8MpPW
         Zykv4/8qitI/n2qi11iVsinaen27E53zxsXtKtUZKbUYcz1VDOfLNI+S+2IPzDdADn05
         EwaEveqI6mtkqyWRwye05xteLzp8BBQlZO7MvpcZDwFAIH9Jf1/b1KJ43eP9EjRqbAUr
         vSBxUR2SDoxH+LM4HjSo6Mw8hjg7C3owei2uqhLGSNiHs9hk1nPv0kaRKjfVQah5s2fD
         8WDQ==
X-Forwarded-Encrypted: i=1; AL+hErHKWTWgnB4NMTMace7ab4E8ZkieSeLhq74lN9yvCe8W6raR/H43gvsuaVtiOfwCO83UG6jAaTJ/nI/oeg3Q@vger.kernel.org
X-Gm-Message-State: APuU4Z909kKQZd2go9G8BlcoUWtIhrowCgXqkOj2/yw1h+dSZmyj7xkj
	qJ0HatGCNSf9SqMboP/Oa8KjNyRjQniLryJ8f16l1JGm/JyXqalpBkoA
X-Gm-Gg: AZFdTZcdMfCHFwbCmAoJK4BGx8ttsfiCcP/OtwCav1Hw3wD5D3/O5GLzw3McuNkXUcg
	EJIVCWBy93vJAB3WDWMXovymecq7HMMDbkX/Ofvr5TqXGFiy/pYQ0B1I9Hunj8CvE0GP/B4ilj6
	/xPj96rxwlxGut2LAVvOO7m32vcexpVfg0Q6HSk6TuO+W71pCwuoXrtaRheOVarlF9KaxtuTfDH
	cKAaokO/gAz95Pv49bgB5RMQVwbKj1fRwbn74gmw71Gj38GZ1yVVtzglgT0hrLWUuyCxzJrcV+A
	D94ZqWfuCXYVzME8+xq492/r7TPwX86NlIRFAXXgqrMY/icmFCvGLZ+qQJKC21HTovKYS8bvXTw
	VC84+SnghY6921MDNZ5ctT1lUbFoHVVk6Yepn3QjSe1f5OhxCkuzisXwPigxpJCzJbqx7w10UZ4
	Z5ZDNa7y7nDj3tR2ICpWQarvSXLxswbxf5yTP/On9TmZCyvaYXaLefsHFYU9JaTKOdTWhdngG/l
	vygdFPnRqZ+WWnpSqEHIrLUM0bIMF/7Ewy6Im0Gt+1qxDA3pbOlk5n/LPI704wilyvckNnzo9Uh
	TO7PkXhhdPGPHr6NzE5mnV0QQo0dB0ajhSmFO7gdYlEosOUTPIeZEe4kWwRB45PT0YQ8DnaITP+
	a
X-Received: by 2002:a05:701b:4591:10b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1b5d7127a23mr7749613c88.22.1796590610643;
        Sun, 06 Dec 2026 12:56:50 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm27368509c88.15.2026.12.06.12.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:56:50 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-fsdevel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 2/5] orangefs: reject downcalls whose type does not match the upcall
Date: Mon,  7 Dec 2026 04:56:39 +0800
Message-ID: <20261206205642.1575700-3-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261206205642.1575700-1-zong.carry@gmail.com>
References: <20261206205642.1575700-1-zong.carry@gmail.com>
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

orangefs_devreq_write_iter() locates the waiting operation by tag and
copies struct orangefs_downcall_s from userspace, but every subsequent
gate (trailer presence rules and vzalloc() gating for
ORANGEFS_VFS_OP_READDIR) reads op->downcall.type without verifying that
it matches op->upcall.type.

If a malformed or compromised client-core daemon answers a pending
READDIR upcall with a non-READDIR downcall type and trailer_size == 0,
the READDIR trailer allocation is skipped and dir.c consumers read,
modify, emit, and vfree() a NULL/uninitialized trailer pointer.
Reproduced on v6.19 with KASAN (READDIR upcall answered with
ORANGEFS_VFS_OP_STATFS causes a supervisor read page fault in
orangefs_dir_more()).

Verify op->downcall.type == op->upcall.type right after checking
op->downcall.status (so synchronous error downcalls from stock
pvfs2-client-core that leave downcall.type zeroed when status != 0 are
still accepted), and harden orangefs_normalize_to_errno() to use unsigned
magnitude arithmetic and map index 0 (PINT_errno_mapping[0] == 0) to
-EINVAL so no non-zero op->downcall.status (including
-ORANGEFS_ERROR_BIT or INT_MIN) can normalize to 0 or trigger signed
overflow.  Compile-tested against v7.4-rc5-gd14d00a5fea1.

An AI assistant was used to help draft this patch and changelog.

Fixes: 382f4581e67f ("orangefs: rewrite readdir to fix several bugs")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/orangefs/devorangefs-req.c |  6 ++++++
 fs/orangefs/orangefs-utils.c  | 16 +++++++++-------
 2 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/fs/orangefs/devorangefs-req.c b/fs/orangefs/devorangefs-req.c
index b66a1e49bdd1..b001928a593a 100644
--- a/fs/orangefs/devorangefs-req.c
+++ b/fs/orangefs/devorangefs-req.c
@@ -431,6 +431,12 @@ static ssize_t orangefs_devreq_write_iter(struct kiocb *iocb,
 	if (op->downcall.status)
 		goto wakeup;
 
+	if (op->downcall.type != op->upcall.type) {
+		gossip_err("%s: mismatched downcall type (%x != %x)\n",
+			   __func__, op->downcall.type, op->upcall.type);
+		goto Efault;
+	}
+
 	/*
 	 * We've successfully peeled off the head and the downcall.
 	 * Something has gone awry if total doesn't equal the
diff --git a/fs/orangefs/orangefs-utils.c b/fs/orangefs/orangefs-utils.c
index 9ab1119ebd28..3018ce03b49c 100644
--- a/fs/orangefs/orangefs-utils.c
+++ b/fs/orangefs/orangefs-utils.c
@@ -473,7 +473,7 @@ static int PINT_errno_mapping[] = {
 
 int orangefs_normalize_to_errno(__s32 error_code)
 {
-	__u32 i;
+	__u32 i, mag;
 
 	/* Success */
 	if (error_code == 0) {
@@ -485,7 +485,9 @@ int orangefs_normalize_to_errno(__s32 error_code)
 	} else if (error_code > 0) {
 		gossip_err("orangefs: error status received.\n");
 		gossip_err("orangefs: assuming error code is inverted.\n");
-		error_code = -error_code;
+		mag = (__u32)error_code;
+	} else {
+		mag = -(__u32)error_code;
 	}
 
 	/*
@@ -497,8 +499,8 @@ int orangefs_normalize_to_errno(__s32 error_code)
 	 * Convert ORANGEFS error values into errno values suitable for return
 	 * from the kernel.
 	 */
-	if ((-error_code) & ORANGEFS_NON_ERRNO_ERROR_BIT) {
-		if (((-error_code) &
+	if (mag & ORANGEFS_NON_ERRNO_ERROR_BIT) {
+		if ((mag &
 		    (ORANGEFS_ERROR_NUMBER_BITS|ORANGEFS_NON_ERRNO_ERROR_BIT|
 		    ORANGEFS_ERROR_BIT)) == ORANGEFS_ECANCEL) {
 			/*
@@ -515,9 +517,9 @@ int orangefs_normalize_to_errno(__s32 error_code)
 		}
 
 	/* Convert ORANGEFS encoded errno values into regular errno values. */
-	} else if ((-error_code) & ORANGEFS_ERROR_BIT) {
-		i = (-error_code) & ~(ORANGEFS_ERROR_BIT|ORANGEFS_ERROR_CLASS_BITS);
-		if (i < ARRAY_SIZE(PINT_errno_mapping))
+	} else if (mag & ORANGEFS_ERROR_BIT) {
+		i = mag & ~(ORANGEFS_ERROR_BIT|ORANGEFS_ERROR_CLASS_BITS);
+		if (i > 0 && i < ARRAY_SIZE(PINT_errno_mapping))
 			error_code = -PINT_errno_mapping[i];
 		else
 			error_code = -EINVAL;
-- 
2.49.0

